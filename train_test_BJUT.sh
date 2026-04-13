epoch_file='vidhoi_f0_Transfer'
epoch_model='epoch_23.pt'
epoch_name='epoch23'
python train_bjuthoi.py --epochs 40  --name $epoch_file --warmup 3 --cfg configs/final/train_hyp_f0.yaml --gaze cross --global-token --project project --save-period 1
python eval_inference_BJUTHOI.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_BJUTHOI.py --result project/$epoch_file/$epoch_name/eval/all_results.json







# python FPS_para_Flops.py
# python run_CL_FPS.py
# 1008/4650556666.mp4
# 0029/10127533784.mp4
# epoch_file='vidhoi_f0_Transfer'
# epoch_model='epoch_35.pt'
# epoch_name='epoch35'
# path_video='/media/chenlin/文档/0.DATASETS/VHOI/VidOR/video'
# video_name='1008/5989446631.mp4'
# python run_CL_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
# video_name='0057/2697214342.mp4'
# python run_CL_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
# video_name='1008/5989446631.mp4'
# python run_CL_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print

