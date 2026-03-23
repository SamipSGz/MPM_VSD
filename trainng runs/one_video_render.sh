#!/bin/bash
# Stable 1-video render preset with lower-variance SPSA sampling
python ../train_sds_physics.py \
    --trained_model_path ../pretrained_models/output/tracking/a1_s1_460_200 \
    --model_path ../pretrained_models/model/a1_s1 \
    --dataset_dir ../data \
    --output_dir ../output \
    --actor 1 --sequence 1 \
    --train_frame_start_num 460 32 \
    --verts_start_idx 460 \
    --wan_ckpt_dir ../wan_5b_model \
    --sds_cfg ../bridge_sds/configs/sds_stable.yaml \
    --iterations 2000 \
    --save_name run_spsa_stable_2cam_avg4 \
    --num_cams 2 \
    --num_noise_samples 4 \
    --timestep_bias uniform \
    --seed 123 \
    --fixed_slice_start 0 \
    --deterministic_camera_sampling \
    --spsa_grad_clip 1.0 \
    --disable_random_init
