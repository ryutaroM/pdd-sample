FROM alpine:latest

RUN apk add --no-cache sqlite sqlite-dev

WORKDIR /database

VOLUME ["/database"]

CMD ["sqlite3"]