FROM zhiqiangwang/proxy:ssh
RUN rm -f /etc/apt/sources.list.d/ubuntu.sources && \
    echo "deb http://mirrors.cloud.tencent.com/ubuntu/ questing main restricted universe multiverse" > /etc/apt/sources.list && \
    echo "deb http://mirrors.cloud.tencent.com/ubuntu/ questing-updates main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.cloud.tencent.com/ubuntu/ questing-backports main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb http://mirrors.cloud.tencent.com/ubuntu/ questing-security main restricted universe multiverse" >> /etc/apt/sources.list && \
    apt-get update
RUN git config --global user.name "vibedou"
RUN git config --global user.email "208893581+vibedou@users.noreply.github.com"
ENV SSH_USER=root
