#!/user/bin/bash

cd /home/tavaneshkade/workspace/linux_training/data/

for item in `ls`;
do 
    if [ -d "$item"]
    then
        old_name="$item"
        extension="${old_name##*.}"
        new_name=vacation.${extension}
        mv $item $new_name
        echo file renamed
    fi
done