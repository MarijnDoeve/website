# Writes cv/build/*.tex from the site's data files.
# Usage: ruby cv/build.rb [--private]   (--private adds cv/private.yml, never use it in CI)
require 'yaml'
require 'erb'
require 'fileutils'
require 'kramdown'

ROOT = File.expand_path('..', __dir__)
BABEL = { 'nl' => 'dutch', 'en' => 'british' }.freeze

def tex(markdown)
  Kramdown::Document.new(markdown.to_s.strip).to_latex.strip
end

# "augustus 2022 - heden" -> "aug 2022 -- heden", so it fits the date column
def period(text)
  months = /\b(januari|februari|maart|april|juni|juli|augustus|september|oktober|november|december|january|february|march|june|july|august|october)\b/i
  tex(text.to_s.gsub(months) { |m| m.casecmp?('maart') ? 'mrt' : m[0, 3] }).sub(' - ', ' -- ')
end

def links(item)
  urls = []
  urls << "https://#{item['link']}" if item['link']
  urls << "https://github.com/#{item['gh-repo']}" if item['gh-repo']
  urls.map { |u| "\\href{#{u}}{#{tex(u.delete_prefix('https://'))}}" }.join(' \\quad ')
end

# moderncv arguments may not contain blank lines
def paragraphs(*parts)
  parts.reject(&:empty?).join("\n\n").gsub(/\n\s*\n/) { "\\endgraf\\smallskip{}\n" }
end

def body(item)
  paragraphs(tex(item['cv_description'] || item['description']), links(item))
end

def entry(item)
  if item['layout'] == 'top-middle' # education: sub_title holds the dates
    study, school = item['caption'] ? [item['caption'], item['title']] : item['title'].split(' - ', 2)
    "\\cventry{#{period(item['sub_title'])}}{#{tex(study)}}{#{tex(school)}}{}{}{}"
  elsif item['caption'] # job
    "\\cventry{#{period(item['caption'])}}{#{tex(item['sub_title'])}}{#{tex(item['title'])}}" \
      "{#{tex(item['location'])}}{}{#{body(item)}}"
  else # project
    "\\cvitem{#{tex(item['title'])}}{#{body(item)}}"
  end
end

config = YAML.safe_load_file(File.join(ROOT, '_config.yml'))
with_private = ARGV.include?('--private')
private_data = with_private ? YAML.safe_load_file(File.join(ROOT, 'cv/private.yml')) : {}
template = ERB.new(File.read(File.join(ROOT, 'cv/template.tex.erb')), trim_mode: '-')
FileUtils.mkdir_p(File.join(ROOT, 'cv/build'))

BABEL.each do |lang, babel|
  data = YAML.safe_load_file(File.join(ROOT, "_data/#{lang}.yml"))
  name = "marijn-doeve-cv-#{lang}#{'-private' if with_private}.tex"
  File.write(File.join(ROOT, 'cv/build', name), template.result(binding))
end
