#!/bin/bash
# Copyright (c) 2026 HiSilicon (Shanghai) Technologies Co., Ltd.
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -e
OHOS_OUTDIR=$1
if [ -n "${OHOS_OUTDIR}" ] && [[ "${OHOS_OUTDIR}" != /* ]]; then
    OHOS_OUTDIR="$(pwd)/${OHOS_OUTDIR}"
fi

ENV_SIZE=0x40000
UBOOT_ENV_4GB_BIN=./bootloader/uboot_env_4GB.bin
UBOOT_ENV_4GB_TXT=./bootloader/uboot_env_4GB.txt

# 仅当 env 源文本更新（或 bin 缺失）时才重新生成，避免每次全量编译重写
if [ ! -f "${UBOOT_ENV_4GB_BIN}" ] || [ "${UBOOT_ENV_4GB_TXT}" -nt "${UBOOT_ENV_4GB_BIN}" ]; then
    mkenvimage -s ${ENV_SIZE} -o ${UBOOT_ENV_4GB_BIN} ${UBOOT_ENV_4GB_TXT}
fi

# 将启动镜像与烧写配置拷贝到 out 目录，产物路径与迁移前保持一致
cp -rf ./bootloader/* ${OHOS_OUTDIR}
