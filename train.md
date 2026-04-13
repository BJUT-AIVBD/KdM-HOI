# 数据集下载
数据集文件结构如下：
```
    .  
    ├── VidOR  
    │   ├── video                       # can be deleted  
    │   ├── labels  
    │   ├── images  
    │   ├── VidHOI_annotation  
    │   ├── VidHOI_detection  
    │   ├── VidHOI_gaze  
    │   ├── yolov5_train_manually.txt   # only if you train the YOLOv5 detector
    │   └── yolov5_val_manually.txt     # only if you train the YOLOv5 detector
    └── action_genome  
        ├── videos                      # can be deleted  
        ├── frames  
        ├── annotations  
        └── action_genome_gaze  
```
原始仓库: https://github.com/coldmanck/VidHOI  
1. 下载VidOR的Training集Validation集： https://xdshang.github.io/docs/vidor.html, then unzip the videos to `somewhere/VidOR/video/`.
2. 下载注释文件 `train_frame_annots.json` from https://drive.google.com/drive/folders/0B94KbEj1tO9nfi05YmlvS1ctdWRxVVhISVQ5b2FQN293MTRhMzFNY1p4QWY0TzhQVkR4ekk?resourcekey=0-TwBoRuVnDeRZCpgzACYPsA. 如果直接使用目标检测结果去往https://github.com/coldmanck/VidHOI/blob/master/slowfast/datasets/vidor-github/下载 `det_val_frame_annots.json`, `val_frame_annots.json`, `obj_categories.json`, `pred_categories.json`， 放进`somewhere/VidOR/VidHOI_annotation/`.  
3. 拷贝 `vidhoi_related/pred_split_categories.json` 添加到 `somewhere/VidOR/VidHOI_annotation/`.  
4. 拷贝 `vidhoi_related/extract_vidor_frames.sh` 添加到`somewhere/VidOR/`, 并使用它提取视频帧图像得到 `somewhere/images/`[需要安装ffmeg]

# 目标检测和人眼特征
1. 下载YOLOv5权重 `vidor_yolov5l.pt` ：(https://tumde-my.sharepoint.com/:f:/g/personal/zhifan_ni_tum_de/Ev6sVnE0y2VBnmJ4RD65W7EB7PVDuGQ68Ybkaj31dGCUow?e=t29y5C), 放到指定路径 `weights/yolov5/`
2. 使用 `misc_scripts/vidhoi_yolov5_deepsort_gaze_extraction.ipynb` 和 `misc_scripts/vidhoi_gt_gaze_extraction.ipynb` 去提取数据集中的人眼特征。【注意修改文件中的数据集的对应路径】
3. 使用 `ProUnionInit.ipynb` 去提取原型特征。【注意修改文件中的数据集的对应路径】
4. 其中的权重会自动下载


## Dependencies
1. Follow the environment setup in [UPT](https://github.com/fredzzhang/upt).

2. Our code is built upon [CLIP](https://github.com/openai/CLIP). Install the local package of CLIP:
```
cd CLIP && python setup.py develop && cd ..
```

3. Download the CLIP weights to `checkpoints/pretrained_clip`.
```
|- CgM-HOI
|   |- weights
|   |   |- pretrained_clip
|   |       |- ViT-B-16.pt
|   |       |- ViT-L-14-336px.pt
:   :      
```


# 训练
文件结构示例： `project` set to `../VIDHOI` for VidHOI and `../BJUTHOI for BJUTHOI`, `$name` set to `vidhoi_[weight..]` and `bjut_[weight..]`.
```
    .
    ├── hoi-prediction-gaze-transformer  # This repo
    └── project
        ├── VIDHOI
        │   └── vidhoi_[weight..]
        │       ├── eval
        │       │   ├── all_results.json
        │       │   ├── all_metrics.csv
        │       │   ├── human_centric_metrics.csv
        │       │   └── more log files
        │       ├── wandb
        │       ├── weights
        │       │   └── last.pt
        │       └── more log files
        └── BJUTHOI
            └── bjut_[weight..]
                └── similar to vidhoi
``` 
# VidHOI
## 训练以及参数设置:  
`python train_vidhoi.py --epochs 30 --warmup 3 --cfg configs/final/train_hyp_f0.yaml --data $datapath --gaze cross --global-token --project $project --name vidhoi_f0_final --save-period 1`  
# BJUTHOI
## 训练以及参数设置:  
`python train_bjuthoi.py --epochs 40 --warmup 3 --cfg configs/final/train_hyp_f0.yaml --data $datapath --gaze cross --global-token --project $project --name vidhoi_f0_final --save-period 1`  

# Evaluation
### 使用已训练好的模型 
`python eval_metrics_BJUTHOI.py --result  project/BJUTHOI/eval/all_results.json`
`python eval_metrics_vidhoi.py --result  project/VIDHOI/eval/all_results.json`
## On VidHOI
### 生成预测结果
`python eval_inference_vidhoi.py $project/$name/weights/last.pt --data $datapath --cfg configs/final/eval_hyp_f0.yaml --project $project --name $name --gaze cross --global-token`  
### 计算指标结果
`python eval_metrics_vidhoi.py $project/$name/eval/all_results.json --data $datapath`
## On BJUT-HOI
### 生成预测结果
`python eval_inference_BJUTHOI.py $project/$name/weights/last.pt --data $datapath --cfg configs/final/eval_hyp_f0.yaml --project $project --name $name --gaze cross --global-token`  
### 计算指标结果
`python eval_metrics_BJUTHOI.py $project/$name/eval/all_results.json --data $datapath`
