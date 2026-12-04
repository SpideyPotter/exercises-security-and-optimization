FROM docker:latest
WORKDIR /src/usr/app/
COPY builder.sh .
RUN chmod +x builder.sh
ENTRYPOINT ["./builder.sh"]
