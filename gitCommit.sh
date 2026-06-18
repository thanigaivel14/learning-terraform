#!/bash/sh
var message=$1
git add.

if [-z "message" ]; then
  message="commiting updated version"
fi
git add .
git commit -m "message"
git push origin
