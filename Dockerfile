FROM ubuntu:24.04

# System Update
RUN apt-get update && \
    apt-get install -y \
    sudo \
    vim \
    neovim \
    wget && \
    apt-get autoremove -y

# User settings
ARG USERNAME=taku_ubu
ARG OLD_USERNAME=ubuntu
ARG HOST_USER_ID=1000
ARG HOST_GROUP_ID=$HOST_USER_ID

RUN usermod -l $USERNAME -d /home/$USERNAME -m $OLD_USERNAME && \
    groupmod -n $USERNAME $OLD_USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME && \
    chmod 0440 /etc/sudoers.d/$USERNAME && \
    chown $HOST_USER_ID:$HOST_GROUP_ID /home/${USERNAME}

# Oh My Zsh Setup
USER $USERNAME
RUN sh -c "$(wget -O- https://github.com/deluan/zsh-in-docker/releases/download/v1.1.1/zsh-in-docker.sh)" -- \
    -t eastwood \
    -p git \
    -p https://github.com/zsh-users/zsh-autosuggestions \
    -p https://github.com/zsh-users/zsh-syntax-highlighting

ENTRYPOINT [ "/bin/zsh" ]
CMD ["-l"]
