# syntax=docker/dockerfile:1
FROM rocker/tidyverse:4.4.1

ARG DEBIAN_FRONTEND=noninteractive

# System deps + Quarto CLI (amd64 only)
RUN apt-get update && apt-get install -y --no-install-recommends \
      curl ca-certificates \
    && curl -fsSL -o /tmp/quarto.deb \
         https://github.com/quarto-dev/quarto-cli/releases/download/v1.7.33/quarto-1.7.33-linux-amd64.deb \
    && dpkg -i /tmp/quarto.deb || apt-get -y -f install \
    && rm -f /tmp/quarto.deb \
    && rm -rf /var/lib/apt/lists/*

RUN R -q -e "install.packages('quarto', repos='https://cloud.r-project.org')"

WORKDIR /work
EXPOSE 5046

COPY _quarto.yml report.qmd /work/

# Default to interactive R so you can run the repro steps
CMD ["R", "-q"]
