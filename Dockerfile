FROM ubuntu:24.04

# System Update
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    vim \
    neovim \
    dbus-x11

# User settings
ARG USERNAME=taku_ros
ARG HOST_USER_ID=1000
ARG HOST_GROUP_ID=$HOST_USER_ID

RUN groupadd --gid $HOST_GROUP_ID $USERNAME && \
    useradd --uid $HOST_USER_ID --gid $HOST_GROUP_ID -m $USERNAME && \
    echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME && \
    chown $HOST_USER_ID:$HOST_GROUP_ID /home/${USERNAME}

WORKDIR /home/$USERNAME
RUN mkdir -p ros2_ws/src && \
    chown $HOST_USER_ID:$HOST_USER_ID ros2_ws


# Environment setup
RUN source /opt/ros2/humble/setup.bash

RUN apt-get install --no-install-recommends \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting && \
    touch /home/$USERNAME/.zshrc # Remove if home will be mounted

USER $USERNAME

CMD ["/bin/zsh"]
