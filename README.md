To reproduce start R in the container and run:

```
options(browser=function(u) cat(paste0('\nurl: ',u,'\n')))
quarto::quarto_preview('report.qmd', port=5046, host='0.0.0.0')
```

Expected output:

```
Watching files for changes
Browse at http://0.0.0.0:5046/report.html

→ Stop the preview with `quarto_preview_stop()`

url: http://0.0.0.0:5046/report.html
```

Real output:

```
Watching files for changes
Browse at http://0.0.0.0:5046/report.html

→ Stop the preview with `quarto_preview_stop()`

url: http://0.0.0.0:5046
```
