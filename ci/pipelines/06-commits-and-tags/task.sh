#! /bin/sh

# set -e

whoami
env
pwd

TIMEFORMAT="==== elapsed=%Rs CPU=%P%%"

timeit() {
	echo
	echo "====> $*"
	time "$@"
}

echo "Short Ref"
cat .git/short_ref
echo

version="invalid"
if [ -e .git/tag ]; then
	version=$(cat .git/tag)
else
	version=$(cat .git/describe_ref)
fi

echo "version: $version"

timeit go -C ./demos/hello build -ldflags "-X 'main.Version=$version'"
./demos/hello/hello
