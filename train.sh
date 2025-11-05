#!/bin/bash

dataset_name=waymo
seq=scene-0383
input_path=input_data/${seq}
output_path=output/${dataset_name}_${seq}

mkdir -p ${output_path}

export CUDA_VISIBLE_DEVICES=0
pixi run python -u train_ground.py --data_cfg ./configs/${dataset_name}.yaml \
        --source_path ${input_path} --model_path ${output_path}

pixi run python -u train.py --data_cfg ./configs/${dataset_name}.yaml \
        --source_path ${input_path} --model_path ${output_path}

# Scene Export
 pixi run python eval_render/export_scene.py --model_path ${output_path} \
        --output_path ${output_path}/exported --iteration 30000