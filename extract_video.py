import cv2
import os
import argparse

def parse_opt():
    parser = argparse.ArgumentParser()
    parser.add_argument("--video_path", type=str, default="", help="path to hyperparameter configs")
    # parser.add_argument("--output_folder", type=str, default="", help="root folder for all pretrained weights")
    opt = parser.parse_args()
    return opt



def extract_frames(video_path, output_folder):
    if not os.path.exists(output_folder):
        os.makedirs(output_folder)
    cap = cv2.VideoCapture(video_path)
    if not cap.isOpened():
        print(f"Error: Could not open video {video_path}")
        return

    frame_count = 0
    while cap.isOpened():
        ret, frame = cap.read()
        if not ret:
            break
        frame_filename = os.path.join(output_folder, f"frame_{frame_count:04d}.jpg")
        cv2.imwrite(frame_filename, frame)
        frame_count += 1
    cap.release()
    print(f"Extracted {frame_count} frames to {output_folder}")

if __name__ == "__main__":
    opt = parse_opt()
    output_folder = os.path.splitext(opt.video_path)[0] + "_frames"  # 提取视频路径的目录部分并添加 "_frames" 作为输出文件夹
    extract_frames(opt.video_path, output_folder)

    
# 示例使用
# video_path = "/home/wuzixiang/BJUT_CL/hoi-prediction-gaze-transformer_CL/project/vidhoi_f0_PP_CL0_8/epoch35/1001/3340340268.mp4/3340340268_result.mp4"
# video_path = "/home/wuzixiang/BJUT_CL/hoi-prediction-gaze-transformer_CL/project/vidhoi_f0_PP_CL0_8/epoch35/1006/6018490041.mp4/6018490041_result.mp4"
# video_path = "/home/wuzixiang/BJUT_CL/hoi-prediction-gaze-transformer_CL/project/vidhoi_f0_PP_CL0_8/epoch35/1015/4698622422.mp4/4698622422_result.mp4"
# output_folder = os.path.splitext(video_path)[0] + "_frames"  # 提取视频路径的目录部分并添加 "_frames" 作为输出文件夹
# extract_frames(video_path, output_folder)