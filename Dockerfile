FROM ubuntu:24.04

# System Update
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    sudo \
    vim \
    neovim \
    dbus-x11

# User settings
ARG USERNAME=taku_ubu
ARG OLD_USERNAME=ubuntu
ARG HOST_USER_ID=1000
ARG HOST_GROUP_ID=$HOST_USER_ID

RUN usermod -l $USERNAME -d /home/$USERNAME -m $OLD_USERNAME && \
    groupmod -n $USERNAME $OLD_USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME && \
    chown $HOST_USER_ID:$HOST_GROUP_ID /home/${USERNAME}

WORKDIR /home/$USERNAME

# Manage priviledge
RUN echo "$USERNAME ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/$USERNAME

# Environment setup

# zsh setup
RUN apt-get install --no-install-recommends \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting

USER $USERNAME

CMD ["/bin/zsh"]
