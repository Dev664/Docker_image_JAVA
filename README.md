# Java Docker demo

A minimal Java console application that prints a greeting and its Java version.

## Build the image

```powershell
docker build -t java-docker-demo .
```

## Run it

```powershell
docker run --rm java-docker-demo
```

Pass a custom name as an argument:

```powershell
docker run --rm java-docker-demo "Debdip"
```

Expected output includes:

```text
Hello, Debdip! Java application is running inside a container.
Java version: 21...
```
