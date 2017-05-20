#!/bin/bash

for f in *
do
    if [ -d $f ]
    then
        
    fi

    wikiLink=${f%.md}
    echo $wikiLink
done
