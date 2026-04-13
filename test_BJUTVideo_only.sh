epoch_file='vidhoi_f0_Transfer'
epoch_model='epoch_35.pt'
epoch_name='epoch35'
# python eval_metrics_BJUTHOI.py --result  project/$epoch_file/$epoch_name/eval/all_results.json



epoch_file='PART3'
epoch_name='epoch23'
python eval_metrics_BJUTHOI.py --result  project/$epoch_file/$epoch_name/eval/all_results.json
