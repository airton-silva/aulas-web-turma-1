FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    gosu git bash && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
RUN npm install -g vite

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY nova-aula.sh /usr/local/bin/nova-aula.sh
RUN chmod +x /usr/local/bin/entrypoint.sh /usr/local/bin/nova-aula.sh

EXPOSE 5173-5177 3000-3001 8080
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]