Final.html: Final.Rmd code/03_render_report.R output
	Rscript code/03_render_report.R

.PHONY: install setup output clean report report-windows
install:
	Rscript -e 'renv::restore()'
setup:
	Rscript code/01_setup.R
output: setup
	Rscript code/02_make_output.R
clean:
	rm -f output/*.rds data/*.rds report/Final.html
report:
	mkdir -p report
	docker run --rm -v "$$(pwd)/report":/home/rstudio/project/report odoba/final
report-windows:
	mkdir -p report
	docker run --rm -v "/$$(pwd)/report":/home/rstudio/project/report odoba/final