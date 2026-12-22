# marijndoeve.nl

My personal résumé site, built with Jekyll and hosted on GitHub Pages. Dutch at `/`, English at `/en/`.

```
make install
make serve
```

## CV

The PDF CV is generated from the same data as the site and published with it. To build it locally (needs TeX Live):

```
make cv
```

For a version with address, phone number and date of birth, copy `cv/private.example.yml` to `cv/private.yml`, fill it in and run `make cv-private`.

## Credits

The theme is [modern-resume-theme](https://github.com/sproogen/modern-resume-theme) by James Grant, used under the MIT license (see [LICENSE-theme](LICENSE-theme)).
