final.html: Final.Rmd code/03_render_report.R output
	Rscript code/03_render_report.R

.PHONY: install setup output clean report report-windows
install:
	Rscript -e 'renv::restore()'
setup:
	Rscript code/01_setup.R
output: setup
	Rscript code/02_make_output.R
clean:
	rm -f output/*.rds data/*.rds final.html
report:
	mkdir -p report
	docker run -v "$$(pwd)/report":/home/rstudio/project/final_report odoba/final:latest
report-windows:
	mkdir -p report
	docker run -v "/$$(pwd)/report":/home/rstudio/project/final_report odoba/final:latest