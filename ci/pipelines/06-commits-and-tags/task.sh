#! /bin/sh

set -e

# GOPATH=$PWD/go
# go version
whoami
env
pwd
ls -1

# source.tags might be present or not, while source.commits is always present.
# So we look for source.commits ONLY if source.tags is not present.
if [ -d source.tags ]; then
	echo "This is a tag build"
	echo "Ref"
	cat source.tags/.git/short_ref
	echo
	echo "Tag that triggered the build"
	cat source.tags/.git/tag
	echo
elif [ -d source.commits ]; then
	echo "This is a commit build"
	echo "Ref"
	cat source.commits/.git/short_ref
	echo
	echo "Tags that might be associated with this commit"
	cat source.commits/.git/tags
	echo
fi
