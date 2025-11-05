#!/bin/bash

dataset_name=waymo
seq=scene-0383
input_path=input_data/${seq}
output_path=output/${dataset_name}_${seq}

mkdir -p ${output_path}

export CUDA_VISIBLE_DEVICES=0
pixi run python eval_render/render.py --model_path ${output_path} \
        --skip_train \
        --iteration 30000
