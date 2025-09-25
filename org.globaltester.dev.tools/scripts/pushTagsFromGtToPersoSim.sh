HELP="Needs 4 parameters: DESTINATION VERSION_PS VERSION_GT DATE
DESTINATION: PersoSim dev environment /repos folder (e.g. ~/dev/env/persosim_github/repos)
VERSION_PS:  PersoSim version Tag to push (e.g. 1.2.0)
VERSION_GT:  GlobalTester version tag to push (e.g. 4.1.0)
DATE:        Release date tag to push (e.g. 20250909)
"

[ -z "$4" ] && echo "$HELP" && exit 1


DEST="$1"
VERSION_PS="$2"
VERSION_GT="$3"
DATE="$4"


for c in $(ls)
do
	[ ! -d "$DEST/$c" ] && continue
	cd $c
	git push "$DEST/$c/" "version/$(echo $c|grep -q de.persosim && echo $VERSION_PS || echo $VERSION_GT)" release/$DATE
	cd ..
done
