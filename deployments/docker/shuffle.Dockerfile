FROM alpine:3.23
COPY release/shuffle .
CMD ["./shuffle"]