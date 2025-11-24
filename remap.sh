#!/bin/bash
#
# Script to remap EdgeTX switches
#
# Usage: remap.sh input.etx AB DA
#
#   Enter the input file name and any number of switches to be
#   remapped followed by their new value, above A->D and B->A
#
#   7-Zip is required
#

ZIP=7z
WD=workdir

if ! command -v $ZIP 2>&1 >/dev/null; then
    echo "E: $ZIP not found!"
    exit 0
fi

remap () {
    sed -i "s/S$10/S$20/g" $file
    sed -i "s/S$11/S$21/g" $file
    sed -i "s/S$12/S$22/g" $file
    sed -i "s/  S$1:/  S$2:/g" $file
    sed -i "s/: S$1/: S$2/g" $file
}


if [[ -n $3 ]] && [[ -n $2 ]] && [[ -f $1 ]] && [[ ${#2} -eq ${#3} ]]; then
  echo "I: start..."
  mkdir $WD
  cp $1 $WD
  cd $WD
  echo "I: extracting models..."
  $ZIP x $1 MODELS/model*.yml
  for file in MODELS/*.yml; do
    echo "I: edit  $file..."
    for ((i=1;i<=${#2};i++))
    do
      new=$(printf "\x$(printf %x $(($(printf "%d" "'${2:$i-1:1}") + 20)))")
      echo "   remap ${2:$i-1:1} to $new..."
      remap ${2:$i-1:1} $new
    done
    for ((i=1;i<=${#2};i++))
    do
      new=$(printf "\x$(printf %x $(($(printf "%d" "'${2:$i-1:1}") + 20)))")
      echo "   remap $new to ${3:$i-1:1}..."
      remap $new ${3:$i-1:1}
    done
  done
  echo "I: compressing models..."
  $ZIP a $1 MODELS/model*.yml
  mv $1 ../$(basename $1 ".etx")_remap.etx
  cd ..
  rm -r $WD
  echo "I: finished"
else
  echo "Usage: remap.sh input.etx AB DA"
  echo "  Enter the input file name and any number of switches to be"
  echo "  remapped followed by their new value, above A->D and B->A"
  echo "  7-Zip is required"
fi

