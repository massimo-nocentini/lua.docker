

FROM --platform=$BUILDPLATFORM alpine:latest

WORKDIR /home/

RUN apk add wget clang build-essential readline-dev

RUN wget --no-verbose https://www.lua.org/ftp/lua-5.5.0.tar.gz && tar xf lua-5.5.0.tar.gz && cd lua-5.5.0 \
	&& make CC="clang" MYCFLAGS="-fPIC" \
	&& sudo make CC="clang" MYCFLAGS="-fPIC" install \
	&& cd .. && rm -rf lua-5.5.0*

ENTRYPOINT [ "lua" ]