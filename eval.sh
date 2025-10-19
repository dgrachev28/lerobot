rm -rf /Users/dgrachev/.cache/huggingface/lerobot/dgra-skl/eval_red-cube
python -m lerobot.record  \
    --robot.type=so101_follower \
    --robot.port=/dev/tty.usbmodem5AB90651711 \
    --robot.id=den_arm \
    --robot.cameras="{ front: {type: opencv, index_or_path: 0, width: 1920, height: 1080, fps: 30}}" \
    --display_data=false \
    --dataset.repo_id=dgra-skl/eval_red-cube \
    --dataset.single_task="Pick red cube" \
    --policy.path=dgra-skl/act_red_cube
