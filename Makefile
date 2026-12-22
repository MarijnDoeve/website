.PHONY: serve
serve:
	SSL_NO_CRLFETCH=1 bundle exec jekyll serve -l

.PHONY: install
install:
	bundle install

.PHONY: clean
clean:
	bundle exec jekyll clean

# needs TeX Live
.PHONY: cv
cv:
	bundle exec ruby cv/build.rb
	cd cv/build && latexmk -pdf -interaction=nonstopmode -halt-on-error *.tex

.PHONY: cv-private
cv-private:
	bundle exec ruby cv/build.rb --private
	cd cv/build && latexmk -pdf -interaction=nonstopmode -halt-on-error *-private.tex
