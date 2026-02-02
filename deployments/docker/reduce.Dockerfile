FROM alpine:latest
COPY release/reduce .
CMD ["./reduce"]