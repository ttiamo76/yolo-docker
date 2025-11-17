# 베이스 이미지 선택
FROM ubuntu:20.04


# 작업 디렉토리 설정
WORKDIR /app


# 실행 스크립트를 복사
COPY run.sh .


# apt-get 업데이트
RUN apt-get update


# 기본 도구 설치
RUN DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    software-properties-common \
    dos2unix


# Universe 저장소 추가 (OpenCV를 위함)
RUN add-apt-repository universe
RUN apt-get update


# Darknet 빌드에 필요한 도구 설치
RUN DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    git \
    make \
    gcc \
    g++ \
    build-essential \
    wget \
    ca-certificates


# OpenCV 라이브러리 별도 설치
RUN DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    libopencv-dev


# 설치 캐시 삭제
RUN rm -rf /var/lib/apt/lists/*


# 스크립트 포맷 변환 및 실행 권한 부여
RUN dos2unix run.sh
RUN chmod +x run.sh


# Darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet.git


# Darknet 폴더로 이동 후 컴파일
WORKDIR /app/darknet
RUN make


# YOLOv3 가중치 파일 다운로드
RUN wget https://pjreddie.com/media/files/yolov3.weights


# 이 이미지를 실행할 때 기본으로 실행될 명령어
ENTRYPOINT ["/app/run.sh"]