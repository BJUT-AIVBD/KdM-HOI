from thop import profile
from torchstat import stat
import os
import torch
import torch.utils.data as data
# import options
# from dataset.BJUT.load_tensors import *
# from model_S import S_Model
from modules.sthoip_transformer.sttran_gaze_Pro_ClsHead import STTranGazeCrossAttention
# from modules.sthoip_transformer.sttran_gaze import STTranGazeCrossAttention
import time

# 计算模型的参数数量
def count_parameters(model):
    return sum(p.numel() for p in model.parameters() if p.requires_grad)


def main():
    device = torch.device("cuda:0" if torch.cuda.is_available() else "cpu")

    """--------------------------------------------------------------------------------------------------------------"""


    """--------------------------------------------------------------------------------------------------------------"""
    print('==> Building model..')
    a = 50
    object_classes = ["person", "car", "guitar", "chair", "handbag", "toy", "baby_seat", "cat", "bottle", "backpack", "motorcycle", "ball/sports_ball", "laptop", "table", "surfboard", "camera", "sofa", "screen/monitor", "bicycle", "vegetables", "dog", "fruits", "cake", "cellphone", "cup", "bench", "snowboard", "skateboard", "bread", "bus/truck", "ski", "suitcase", "stool", "bat", "elephant", "fish", "baby_walker", "dish", "watercraft", "scooter", "pig", "refrigerator", "horse", "crab", "bird", "piano", "cattle/cow", "lion", "chicken", "camel", "electric_fan", "toilet", "sheep/goat", "rabbit", "train", "penguin", "hamster/rat", "snake", "frisbee", "aircraft", "oven", "racket", "faucet", "antelope", "duck", "stop_sign", "sink", "kangaroo", "stingray", "turtle", "tiger", "crocodile", "bear", "microwave", "traffic_light", "panda", "leopard", "squirrel"]
    weights_path = 'weights'
    sttran_word_vector_dir = os.path.join(weights_path, "semantic")
    sttran_enc_layer_num = 1
    sttran_dec_layer_num = 3
    separate_head_num = [8 , -1]
    separate_head_name = ["spatial_head", "action_head"]
    model = STTranGazeCrossAttention(
            num_interaction_classes=a,
            obj_class_names=object_classes,
            # interaction_class_names=interaction_classes,
            spatial_layer_num=sttran_enc_layer_num,
            cross_layer_num=1,
            temporal_layer_num=sttran_dec_layer_num - 1,
            dim_transformer_ffn=2048,
            d_gaze=512,
            cross_sa=True,
            cross_ffn=False,
            global_token=True,
            mlp_projection=False,
            sinusoidal_encoding=True,
            dropout=0.1,
            word_vector_dir=sttran_word_vector_dir,
            sliding_window=6,
            separate_head=separate_head_num,
            separate_head_name=separate_head_name,
        )
    model = model.to(device)
    # model.load_state_dict(torch.load('/home/chenlin/Documents/part2/hoi-prediction-gaze-transformer_CL/project/vidhoi_f0_PP_CL0_8/weights/epoch_21.pt'))  # 检查是否是自己模型 可忽略
    
    import pickle
    with open('pair_pre.pkl', 'rb') as file:
        entry_batch = pickle.load(file)
    # input_data = torch.randn(1, 75, 768).cuda() if torch.cuda.is_available() else torch.randn(1, 75, 768)
    params = count_parameters(model)
    print(f'Model has {params:,} parameters')
    flops, params = profile(model, inputs=(entry_batch,), verbose=False)
    print(f'Model has {flops:,} FLOPs')
    input_data = entry_batch
    num_iterations = 100
    iteration_times = []
    start_time = time.time()
    with torch.no_grad():
        for _ in range(num_iterations):
            output = model(input_data)
            iteration_time = time.time() - start_time
            iteration_times.append(iteration_time)
            start_time = time.time()
    average_iteration_time = sum(iteration_times) / num_iterations  # 平均每次计算input_data的时间
    fps = num_iterations / average_iteration_time
    print(f'Average iteration time: {average_iteration_time:.6f} seconds')
    print(f'FPS: {fps:.2f}')


if __name__ == '__main__':
    # args = options.parse_args()
    main()


