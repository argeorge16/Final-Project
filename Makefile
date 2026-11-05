Final_Project.html: Final_Project.Rmd code/make_table_one.R code/make_boxplot.R code/render_report.R
	Rscript code/make_table_one.R
	Rscript code/make_boxplot.R
	Rscript code/render_report.R
