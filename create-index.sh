#!/bin/bash

baseName=${1##*/}
indexFileName="$baseName.md"
indexFile="$1/$indexFileName"

fileIcon='![file](https://drive.google.com/uc?export=download&id=0B8kBbwC3rwHNY1ZZQzF6eGdIWTQ)'
folderIcon='![folder](https://drive.google.com/uc?export=download&id=0B8kBbwC3rwHNQV9SQXk1bHNnYkU)'
binaryIcon='![binary](https://drive.google.com/uc?export=download&id=0B8kBbwC3rwHNbVVZWjFmRjBBbk0)'

echo -n "" > $indexFile

for f in $1/*
do
    ext=${f##*.}
    stripPath=${f##*/}

    wikiLink=${stripPath%.md}

    finalIcon=''
    finalTitle=''
    finalLink=''

    if [ $ext = 'md' ]
    then
        finalTitle=$(echo $wikiLink | tr - " ")
        finalIcon=$fileIcon
        finalLink=$wikiLink
    else
        finalTitle=$stripPath
        finalLink=$f
        finalIcon=$binaryIcon
    fi

    if [ -d $f ]
    then
        finalTitle="\\[$stripPath\\]"
        finalIcon=$folderIcon
        finalLink=$wikiLink
    fi

    echo "- [$finalIcon $finalTitle]($finalLink)" >> $indexFile

done
