
docker build -t jetson_image_ros2_humble_pic4speech .


docker run \
  --runtime nvidia \
  --env NVIDIA_DRIVER_CAPABILITIES=compute,utility,graphics \
  -it \
  --network host \
  --shm-size=8g \
  --volume /etc/enctune.conf:/etc/enctune.conf \
  --volume /etc/nv_tegra_release:/etc/nv_tegra_release \
  --volume /var/run/dbus:/var/run/dbus \
  --volume /var/run/avahi-daemon/socket:/var/run/avahi-daemon/socket \
  --volume /var/run/docker.sock:/var/run/docker.sock \
  --volume /home/orin_agx/workspace/francesco-la-carpia/pipeline_vocale/ROS2_CHEDDAR_jetson:/home/workspace/ \
  --device /dev/snd \
  --device /dev/bus/usb \
  --name jetson_container_ros2_humble_pic4speech jetson_image_ros2_humble_pic4speech bash