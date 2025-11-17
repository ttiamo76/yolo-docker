IMAGE_URL=$1

# URL에서 이미지를 다운로드하여 'input.jpg' 이름으로 저장
wget "$IMAGE_URL" -O input.jpg



# 다운로드한 'input.jpg' 파일을 Darknet으로 분석
/app/darknet/darknet detector test /app/darknet/cfg/coco.data /app/darknet/cfg/yolov3.cfg /app/darknet/yolov3.weights input.jpg