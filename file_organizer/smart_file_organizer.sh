#!/usr/bin/bash

cd /home/tavaneshkade/workspace/linux_training/file_organizer/data/

if [ ! -d music ]
then
  mkdir music
  echo "music directory created"
fi

if [ ! -d picture ]
then
  mkdir picture
  echo "picture directory created"
fi

if [ ! -d document ]
then
  mkdir document
  echo "document directory created"
fi

if [ ! -d pdf ]
then
  mkdir pdf
  echo "pdf directory created"
fi

for file in `ls`;
do
  if [ ! -d "$file" ]
  then
    extension=`echo $file | awk -F . '{print $NF}'`
    if [ "$extension" = "jpeg" ]
    then
      mv $file picture/
      echo "pictures get in picture directory"
    fi
    if [ "$extension" = "jpg" ]
    then
      mv $file picture/
    fi
    if [ "$extension" = "txt" ]
    then
      mv $file document/
      echo "documents get in document directory"
    fi
    if [ "$extension" = "pdf" ]
    then
      mv $file pdf/
      echo "pdfs get in pdf directory"
    fi
    if [ "$extension" = "mp3" ]
    then
      mv $file music/
      echo " musics get in music directory"
    fi
  fi
done