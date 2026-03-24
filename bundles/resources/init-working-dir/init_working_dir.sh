#!/bin/bash
set -o nounset
set -o errexit

#
# Initializes the working directory.
#
# INPUTS:
# $1 : path to working dir.
#

if [ $# -ne 1 ]; then
	echo '[ERROR]: This script requires one argument (the path to the working dir)'
	exit 1
fi

sslash () {
  echo ${1} | tr -s '/'
}

wd=$(sslash "$1/")

if [[ -d "${samples}" ]] && [[ -d "${genes}" ]] && [[ -d "${config}" ]] && [[ -d "${genome}" ]]
then
	echo '[WARNING]: Selected working-dir already exist'
	echo '           Please select another location or remove the existing one'
	exit 1
fi

cp "/resources/init-working-dir/compi.params" "${wd}/compi.params"
cp "/resources/init-working-dir/run.sh" "${wd}"
cp "/resources/init-working-dir/README.txt" "${wd}"
cp "/resources/init-working-dir/pipeline.png" "${wd}"
