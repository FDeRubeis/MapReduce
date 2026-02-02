FROM alpine:3.23
COPY release/coord .
CMD ["./coord"]