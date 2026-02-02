FROM alpine:3.23
COPY release/map .
CMD ["./map"]