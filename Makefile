Final_Project.html: Final_Project.Rmd code/make_table_one.R code/make_boxplot.R code/render_report.R
	Rscript code/make_table_one.R
	Rscript code/make_boxplot.R
	Rscript code/render_report.R

clean:
	rm -f output/table_one.rds output/boxplot.png 
	rm -rf report/
	
install:
	Rscript -e "renv::restore()"
	

IMAGE_NAME = argeorge16/finalproject:latest

.PHONY: report

report:
	mkdir -p report
	docker run --rm -v "/$$(pwd)/output:/project/output" -v "/$$(pwd)/report:/project/report" $(IMAGE_NAME)