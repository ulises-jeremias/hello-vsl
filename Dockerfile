FROM thevlang/vlang:latest

WORKDIR /workspace

RUN v install --git https://github.com/vlang-science/vsl

COPY . .

CMD ["v", "run", "main.v"]
