# Human-Object Interaction Prediction

## Install
```
conda create -n VHOI python=3.9 -c conda-forge 
conda activate VHOI  
canda install pytorch==1.10.0 torchvision==0.11.0 torchaudio==0.10.0 torchtext==0.11.0 cudatoolkit=11.3 black Cython easydict gdown imageio ipywidgets matplotlib notebook numpy pandas Pillow PyYAML requests scikit-learn scipy seaborn tqdm tensorboard wandb -c pytorch -c conda-forge
pip install opencv-python
```


# Evaluation
### 使用已训练好的模型 
`python eval_metrics_BJUTHOI.py --result  project/BJUTHOI/eval/all_results.json`
`python eval_metrics_vidhoi.py --result  project/VIDHOI/eval/all_results.json`

# 推理任意视频
1. `python run_CL.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print` $path_video填写视频路径 $video_name填写视频名称 $epoch_file填写权重的路径 $epoch_model是使用的模型参数名称一般为last.pt 

这个脚本将创建一个人物交互输出视频保存在输出文件夹中，并以1 FPS的速度打印。


# 训练以及评估模型
参照 [instruction](train.md)

