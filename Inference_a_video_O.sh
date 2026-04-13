# Without Gaze - run_CL.py
epoch_file='vidhoi_f0_Transfer'
epoch_model='epoch_35.pt'
epoch_name='epoch35'

path_video='/media/chenlin/文档/0.DATASETS/VHOI/VidOR/video'

v_lst=['1008/5989446631','0046/4770216656','1009/5940941487','0095/3131380536','0041/2604394962','0056/5328616848','0057/2697214342',
\ '0017/2810112808','0018/2793602202','1006/6018490041','1006/2877270840','1006/2978295992','0044/11565498775','1014/6160414832','0052/2535384528',
\ '1000/4244817395','1000/6024684644','1000/2854886555','0067/3372023610','0067/4774302357','0067/2669452260','1015/4698622422','0013/6480018109','1001/3340340268',
\ '0016/4006608424','0063/6623763941','1106/4010069381','1026/8783897632','0024/5328004991','0050/6621511673','0010/3359075894','0011/2705374471','1021/6913478890','0012/5786394363',
\ '0012/2488592048','1022/3336607286','0060/11849091804','1023/3270490566','1007/7300403730','0070/3655906094']

video_name='1001/3340340268.mp4'
python run_CL.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
modified_video_name="${video_name#*/}"
python extract_video.py --video_path project/$epoch_file/$epoch_name/$video_name/$modified_video_name

#  For anticipation, set future to 1, 3, 5, or 7

video_name='1006/6018490041.mp4'
python run_CL.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
modified_video_name="${video_name#*/}"
python extract_video.py --video_path project/$epoch_file/$epoch_name/$video_name/$modified_video_name

video_name='1015/4698622422.mp4'
python run_CL.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
modified_video_name="${video_name#*/}"
python extract_video.py --video_path project/$epoch_file/$epoch_name/$video_name/$modified_video_name

video_name='0029/10127533784.mp4'
python run_CL.py --source $path_video/$video_name --out project/$epoch_file/$epoch_name/$video_name  --model_weight project/$epoch_file/weights/$epoch_model --future 0 --hoi-thres 0.3 --print
modified_video_name="${video_name#*/}"
python extract_video.py --video_path project/$epoch_file/$epoch_name/$video_name/$modified_video_name

python PyEmail.py

