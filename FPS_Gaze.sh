epoch_file='vidhoi_f0_Transfer'
epoch_model='epoch_35.pt'
epoch_name='epoch35'
path_video='/media/chenlin/文档/0.DATASETS/VHOI/VidOR/video'

# 1008/4650556666.mp4
# 0029/10127533784.mp4
video_name='1008/5989446631.mp4'
python run_Gaze_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name   --future 0 --hoi-thres 0.3 --print
video_name='0057/2697214342.mp4'
python run_Gaze_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name   --future 0 --hoi-thres 0.3 --print
video_name='1008/5989446631.mp4'
python run_Gaze_FPS.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name   --future 0 --hoi-thres 0.3 --print

