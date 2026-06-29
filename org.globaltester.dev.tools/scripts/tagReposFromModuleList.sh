#!/bin/bash
# must be called from root directory for all repos
set -e
. org.globaltester.dev/org.globaltester.dev.tools/scripts/helper.sh

echo "Tag repositories"

MODULE_LIST="$1"
[ -z "$MODULE_LIST" ] && echo 'This needs a module.list as the first parameter' && exit 1
case "$3" in
  snapshot|rc*|release) TYPE="$3" ;;
  *) echo "'This needs a type as third parameter, choose from "release" or "snapshot" or "rc<number>"'"; exit 1 ;;
esac
case "$2" in
  gt|ps) PRODUCT="$2" ;;
  *) echo 'This needs a product as second parameter, choose from "gt" or "ps"'; exit 1 ;;
esac

cat "$MODULE_LIST" | while read CURRENT_LINE
do
	REPO=`echo "$CURRENT_LINE" | cut -d ' ' -f 1`
	HASH=`echo "$CURRENT_LINE" | cut -d ' ' -f 2`
	VERSION=`echo "$CURRENT_LINE" | cut -d ' ' -f 3`
	DATE=`echo "$CURRENT_LINE" | cut -d ' ' -f 4`

	if [ -d "$REPO" ]
	then
		cd "$REPO"
			VERSION_TAG=$PRODUCT/$VERSION/$TYPE
			DATE_TAG=$PRODUCT/$DATE/$TYPE
			echo Tagging repo $REPO with \"$VERSION_TAG\" \(hash: $HASH\)
			git tag -a -m "Version $VERSION" "$VERSION_TAG" "$HASH"
			echo Tagging repo $REPO with \"$DATE_TAG\" \(version: $VERSION / hash: $HASH\)
			git tag -a -m "Build on $DATE as version $VERSION" "$DATE_TAG" "$HASH"
		cd ..
	fi
done
