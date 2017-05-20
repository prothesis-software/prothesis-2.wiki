#!/bin/bash

# Get index file name
baseName=${1##*/}
indexFileName="$baseName.md"
indexFile="$1/$indexFileName"

fileIcon='![img](https://drive.google.com/uc?export=download&id=0Bx-d6G8hYwBPYllXOTdBME9qSHc)'

echo -n "" > $indexFile

for f in $1/*
do
    ext=${f##*.}
    stripPath=${f##*/}

    wikiLink=${stripPath%.md}
    linkTitle=''

    if [ $ext = 'md' ]
    then
        pageTitle="$fileIcon $(echo $wikiLink | tr - " ")"
    else
        pageTitle=$wikiLink
        wikiLink=$f
    fi

    if [ -d $f ]
    then
        pageTitle="\\[$pageTitle\\]"
    fi

    echo "- [$pageTitle]($wikiLink)" >> $indexFile

done
