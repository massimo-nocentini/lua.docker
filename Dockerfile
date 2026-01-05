

FROM --platform=$BUILDPLATFORM ubuntu:latest

WORKDIR /home/ubuntu

RUN apt-get update && apt-get upgrade -y && apt-get install -y wget clang make build-essential git sudo libreadline-dev

RUN wget --no-verbose https://www.lua.org/ftp/lua-5.5.0.tar.gz && tar xf lua-5.5.0.tar.gz && cd lua-5.5.0 \
	&& make CC="clang" MYCFLAGS="-fPIC" linux-readline \
	&& sudo make CC="clang" MYCFLAGS="-fPIC" linux-readline install \
	&& cd .. && rm -rf lua-5.5.0*

ENTRYPOINT [ "lua" ]