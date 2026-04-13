OUT_DATA_DIR="images"
if [[ ! -d "${OUT_DATA_DIR}" ]]; then
  echo "${OUT_DATA_DIR} doesn't exist. Creating it.";
  mkdir -p ${OUT_DATA_DIR}
fi

IN_DATA_DIR="video"
for folder in $(ls -A1 -U ${IN_DATA_DIR}/*)
do
  folder_name=${folder##*/}
  folder_name=${folder_name::-1}
  IN_DATA_DIR_INNER="video/${folder_name}"
  OUT_DATA_DIR="images/${folder_name}"
  for video in $(ls -A1 -U ${IN_DATA_DIR_INNER}/*)
  do
    video_name=${video##*/}
    video_name=${video_name::-4}
    out_video_dir=${OUT_DATA_DIR}/${video_name}/
    mkdir -p "${out_video_dir}"
    out_name="${out_video_dir}/${video_name}_%06d.jpg"

    ffmpeg -hide_banner -loglevel fatal -i "${video}" -q:v 1 "${out_name}"
  done
done