FROM ubuntu:22.04

RUN apt update && apt install -y git build-essential curl

# تحميل MTProto
RUN git clone https://github.com/TelegramMessenger/MTProxy.git
WORKDIR /MTProxy
RUN make

# تشغيل البروكسي باستخدام PORT من Railway
CMD ./objs/bin/mtproto-proxy -u nobody -p 8888 -H ${PORT:-8080} -S ${SECRET} --aes-pwd proxy-secret proxy-multi.conf -M 1
