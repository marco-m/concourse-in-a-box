#! /bin/sh

set -e

# GOPATH=$PWD/go
# go version
whoami
env
pwd
ls -1

# repo.tags might be present or not, while repo.commits is always present.
# So we look for repo.commits ONLY if repo.tags is not present.
if [ -d repo.tags ]; then
	echo "This is a tag build"
	echo "Ref"
	cat repo.tags/.git/short_ref
	echo
	echo "Tag that triggered the build"
	cat repo.tags/.git/tag
	echo
elif [ -d repo.commits ]; then
	echo "This is a commit build"
	echo "Ref"
	cat repo.commits/.git/short_ref
	echo
	echo "Tags that might be associated with this commit"
	cat repo.commits/.git/tags
	echo
fi
