
FROM zeek/zeek:latest

USER root

RUN mkdir -p /captures /logs

WORKDIR /logs

ENTRYPOINT []

CMD ["sleep", "infinity"]
