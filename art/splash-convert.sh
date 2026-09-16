#!/usr/bin/sh
# run this from inside art folder to convert splash jpegs into header files 
if [ ! -f "splash1.jpg" ] ; then
    print Converter tool $converter is not found
    exit 1
fi
converter=../tools/imgtoh/imgtoh_windows.exe
if [ ! -x "$converter" ] ; then
    print Converter tool $converter is not found
    exit 1
fi
for i in splash*.jp* ; do 
    $converter  "$i" "../$(basename ${i%.*}).h" "$(basename ${i%.*})"   
done

