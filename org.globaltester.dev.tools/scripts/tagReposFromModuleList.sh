#!/bin/bash
# must be called from root directory for all repos
set -e
. org.globaltester.dev/org.globaltester.dev.tools/scripts/helper.sh

echo "Tag repositories"

MODULE_LIST="$1"
SUFFIX="$2"
[ -n "$SUFFIX" ] && SUFFIX="_$SUFFIX"


if [ -z "$MODULE_LIST" ]
then
	echo "Give the path to the modules.list files as first parameter"
	exit 1
fi

cat "$MODULE_LIST" | while read CURRENT_LINE
do
	REPO=`echo "$CURRENT_LINE" | cut -d ' ' -f 1`
	HASH=`echo "$CURRENT_LINE" | cut -d ' ' -f 2`
	VERSION=`echo "$CURRENT_LINE" | cut -d ' ' -f 3`
	TEXT_VERSION="Released as version"
	TEXT_DATE="Built on"
	TYPE="release"
	[ -n "$SUFFIX" ] && TEXT_VERSION="Tested as version" && TYPE="rc"
	DATE=`echo "$CURRENT_LINE" | cut -d ' ' -f 4`

	TAG_MESSAGE="Version bump to $REPO_VERSION"
	TAG_NAME="version/$REPO_VERSION"

	if [ -d "$REPO" ]
	then
		cd "$REPO"
			echo Tagging repo $REPO with \"version/$VERSION$SUFFIX\" \(hash: $HASH\)
			git tag -a -m "$TEXT_VERSION $VERSION" "version/$VERSION$SUFFIX" "$HASH"
			echo Tagging repo $REPO with \"$TYPE/$DATE$SUFFIX\" \(version: $VERSION$SUFFIX / hash: $HASH\)
			git tag -a -m "$TEXT_DATE $DATE as version $VERSION$SUFFIX" "$TYPE/$DATE$SUFFIX" "$HASH"
		cd ..
	fi
done
