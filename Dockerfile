FROM ros:humble

# Install SBG driver and CycloneDDS middleware
RUN apt-get update && apt-get install -y \
    ros-${ROS_DISTRO}-sbg-driver \
    ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
    ros-${ROS_DISTRO}-robot-localization \
    ros-${ROS_DISTRO}-rviz-satellite \
    && rm -rf /var/lib/apt/lists/*

RUN echo 'source "/opt/ros/$ROS_DISTRO/setup.bash"' >> ~/.bashrc
SHELL ["/bin/bash", "-c"]

COPY config/ /opt/ros/humble/share/sbg_driver/config/
