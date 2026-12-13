# Week 9: Network or host? My troubleshooting card

## The four failures I saw
```
curl: (6) Could not resolve host: no-such-site.invalid
curl: (7) Failed to connect to localhost port 9999 after 0 ms: Connection refused
curl: (28) Connection timed out after 5000 milliseconds
HTTP/1.0 404 File not found

```

## What each one means
Could not resolve host is a network issue because DNS failed. Connection refused is a host issue because nothing is listening on the port. Connection timed out is a network issue because there was no response. A 404 is a host issue because the requested file is missing.

## How it works
127.0.0.1 only accepts localhost connections, while 0.0.0.0 accepts connections on all interfaces.
