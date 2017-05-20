#!/bin/bash

# Get index file name
baseName=${1##*/}
indexFileName="$baseName.md"
indexFile="$1/$indexFileName"

echo -n "" > $indexFile

for f in $1/*
do
    ext=${f##*.}
    stripPath=${f##*/}

    wikiLink=${stripPath%.md}
    linkTitle=''

    if [ $ext = 'md' ]
    then
        pageTitle=$(echo $wikiLink | tr - " ")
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
