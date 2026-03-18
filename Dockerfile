FROM golang:1.24.1

WORKDIR /path

COPY . . 

RUN go mod tidy

RUN CG0_ENABLED=0 GOOS=linux go build -o /main main.go

CMD [ "/main" ]