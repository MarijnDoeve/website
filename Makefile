.PHONY: serve
serve:
	SSL_NO_CRLFETCH=1 bundle exec jekyll serve -l

.PHONY: install
install:
	bundle install

.PHONY: clean
clean:
	bundle exec jekyll clean
