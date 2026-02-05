FROM ubuntu:latest
LABEL autor=swarg
RUN apt-get update
RUN apt-get install nginx -y
WORKDIR /var/www/html/
COPY files/index.html .
COPY var-env.sh .
RUN chmod +x ./var-env.sh
ENV OWNER=swarg
ENV TYPE=demo
EXPOSE 80
EXPOSE 443/tcp
CMD ["./var-env.sh"]
