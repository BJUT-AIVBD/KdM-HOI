
python train_vidhoi.py --epochs 40 --warmup 3 --cfg configs/final/train_hyp_f0.yaml --gaze cross --global-token --project project --name vidhoi_f0_Transfer --save-period 1
python PyEmail.py

# Oracle
python eval_inference_vidhoi.py --model project/vidhoi_f0_Transfer/weights/last.pt --name vidhoi_f0_Transfer --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/vidhoi_f0_Transfer/eval/all_results.json

epoch_file='vidhoi_f0_Transfer'

epoch_model='epoch_23.pt'
epoch_name='epoch23'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_25.pt'
epoch_name='epoch25'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_26.pt'
epoch_name='epoch25'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_27.pt'
epoch_name='epoch25'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json


epoch_model='epoch_28.pt'
epoch_name='epoch28'
# Oracle
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_30.pt'
epoch_name='epoch30'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_32.pt'
epoch_name='epoch32'
# Oracle
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json

epoch_model='epoch_35.pt'
epoch_name='epoch35'
python eval_inference_vidhoi.py --model project/$epoch_file/weights/$epoch_model --name $epoch_file/$epoch_name --cfg configs/final/eval_hyp_f0.yaml --project project --gaze cross --global-token
python eval_metrics_vidhoi.py --result project/$epoch_file/$epoch_name/eval/all_results.json








#python train_vidhoi.py --epochs 25 --warmup 3 --cfg configs/final/train_hyp_f1.yaml --gaze cross --global-token --project $project --name vidhoi_f1_final --save-period 1
#python eval_inference_vidhoi.py --model project/vidhoi_f1_final/weights/last.pt --cfg configs/final/eval_hyp_f1.yaml --project project --gaze cross --global-token
#python eval_metrics_vidhoi.py --result project/vidhoi_f1_final/eval/all_results.json

#python train_vidhoi.py --epochs 25 --warmup 3 --cfg configs/final/train_hyp_f3.yaml --gaze cross --global-token --project project --name vidhoi_f3_final --save-period 1
#python eval_inference_vidhoi.py --model project/vidhoi_f3_final/weights/last.pt --cfg configs/final/eval_hyp_f3.yaml --project project --gaze cross --global-token
#python eval_metrics_vidhoi.py --result project/vidhoi_f3_final/eval/all_results.json

#python eval_metrics_vidhoi.py --result project/exp/eval/all_results.json
##python eval_metrics_vidhoi.py --result project/vidhoi_f3_final/eval/all_results.json
#
#python train_vidhoi.py --epochs 25 --warmup 3 --cfg configs/final/train_hyp_f5.yaml --gaze cross --global-token --project project --name vidhoi_f5_final --save-period 1
#python eval_inference_vidhoi.py --model project/vidhoi_f5_final/weights/last.pt --cfg configs/final/eval_hyp_f5.yaml --project project --gaze cross --global-token
#python eval_metrics_vidhoi.py --result project/vidhoi_f5_final/eval/all_results.json
#python eval_metrics_vidhoi.py --result project/exp/eval/all_results.json
##python eval_metrics_vidhoi.py --result project/vidhoi_f5_final/eval/all_results.json


#
#python train_vidhoi.py --epochs 25 --warmup 3 --cfg configs/final/train_hyp_f7.yaml --gaze cross --global-token --project project --name vidhoi_f7_final --save-period 1
#python eval_inference_vidhoi.py --model project/vidhoi_f7_final/weights/last.pt --cfg configs/final/eval_hyp_f7.yaml --project project --gaze cross --global-token
#python eval_metrics_vidhoi.py --result project/vidhoi_f7_final/eval/all_results.json
#python eval_metrics_vidhoi.py --result project/exp/eval/all_results.json
##python eval_metrics_vidhoi.py --result project/vidhoi_f7_final/eval/all_results.json

#python train_vidhoi.py --epochs 25 --warmup 3 --cfg configs/final/train_hyp_f0_original.yaml --gaze cross --global-token --project project --name vidhoi_f0_original_final --save-period 1
#python eval_inference_vidhoi.py --model project/vidhoi_f0_original_final/weights/last.pt --cfg configs/final/eval_hyp_f0_original.yaml --project project --gaze cross --global-token
#python eval_metrics_vidhoi.py --result project/vidhoi_f0_original_final/eval/all_results.json
#python eval_metrics_vidhoi.py --result project/exp/eval/all_results.json
##python eval_metrics_vidhoi.py --result project/vidhoi_f0_original_final/eval/all_results.json




