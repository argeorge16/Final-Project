FROM rocker/r-ver:4.6.1 AS base

RUN apt-get update && apt-get install -y \
    cmake libcurl4-openssl-dev libicu-dev libnode-dev \
    libssl-dev libuv1-dev libxml2-dev pandoc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /project

RUN R -e "install.packages('renv', repos = 'https://cloud.r-project.org')"

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/ renv/

RUN R -e "renv::restore(prompt = FALSE)"

COPY . .

RUN mkdir -p report

CMD ["bash", "-c", "Rscript code/make_table_one.R && Rscript code/make_boxplot.R && Rscript code/render_report.R"]