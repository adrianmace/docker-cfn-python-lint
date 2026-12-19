FROM python:3.15.3-slim@sha256:edf7a1601bb0a16398470e692a3461bd80d83507b1ca2b7a2715382d867478b4

COPY requirements.txt /requirements.txt

RUN pip3 install --no-cache-dir --requirement /requirements.txt

ENTRYPOINT ["cfn-lint"]
CMD ["--help"]
