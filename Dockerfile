FROM python:3.15.3-slim@sha256:0a41d7ddcf80fe0a01c788863258a6694f6dfe0d642560c6600931e5770dc600

COPY requirements.txt /requirements.txt

RUN pip3 install --no-cache-dir --requirement /requirements.txt

ENTRYPOINT ["cfn-lint"]
CMD ["--help"]
