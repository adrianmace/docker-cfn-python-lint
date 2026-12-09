FROM python:3.15.3-slim@sha256:3d798c82cc312c95993cb79b1b22b02c838fc5fa6f43beb5cffe75d067cadc4e

COPY requirements.txt /requirements.txt

RUN pip3 install --no-cache-dir --requirement /requirements.txt

ENTRYPOINT ["cfn-lint"]
CMD ["--help"]
