FROM golang:1.22-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY main.go main_test.go ./
RUN CGO_ENABLED=0 GOOS=linux go build -o /hello-world .

FROM scratch
COPY --from=build /hello-world /hello-world
ENTRYPOINT ["/hello-world"]
