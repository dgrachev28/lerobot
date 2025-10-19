# rm -rf /Users/dgrachev/.cache/huggingface/lerobot/dgra-skl/one-red-cube
python -m lerobot.record \
    --robot.type=so101_follower \
    --robot.port=/dev/tty.usbmodem5AB90651711 \
    --robot.id=den_arm \
    --robot.cameras="{ front: {type: opencv, index_or_path: 0, width: 1920, height: 1080, fps: 30, resize_with_padding: [224, 224], pad_value: 0}}" \
    --robot.disable_torque_on_disconnect=false \
    --teleop.type=so101_leader \
    --teleop.port=/dev/tty.usbmodem5AB90649611 \
    --teleop.id=den_leader_arm \
    --display_data=false \
    --dataset.repo_id=dgra-skl/one-red-cube \
    --dataset.num_episodes=8 \
    --dataset.single_task="Pick up cube" \
    --dataset.private=true \
    --resume=true