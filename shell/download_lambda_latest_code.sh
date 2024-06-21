#!/bin/sh

###################################################
# Lambda関数の最新コードをダウンロードする
#  入力: 関数名
#  出力: tmp/YYYYMMDD_HHMMSS/lambda_function.zip
###################################################

function get_code_url() {
  local function_name=$1
  local query="Code.Location"

  aws lambda get-function --function-name ${function_name} --query ${query} --output text
}

function download() {
  local dowload_dir="tmp/`date +%Y%m%d_%H%M%S`"
  local download_file="lambda_function.zip"

  if [ ! -d ${dowload_dir} ]; then
    mkdir -p ${dowload_dir}
  fi
  curl -o ${dowload_dir}/${download_file} ${location_url}
  unzip ${dowload_dir}/${download_file} -d ${dowload_dir}
}

if [ $# -ne 1 ]; then
  echo "Usage: $0 function_name"
  exit 1
fi

function_name=$1

location_url=`get_code_url ${function_name}`
download ${location_url}
