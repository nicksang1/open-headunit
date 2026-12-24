#!/bin/bash

# Change to the directory where .proto files are located
cd app/src/main/proto/

PROTOC="${PROTOC:-protoc}"

"$PROTOC" common.proto --java_out=../java/
"$PROTOC" control.proto --java_out=../java/
"$PROTOC" input.proto --java_out=../java/
"$PROTOC" media.proto --java_out=../java/
"$PROTOC" navigation.proto --java_out=../java/
"$PROTOC" playback.proto --java_out=../java/
"$PROTOC" sensors.proto --java_out=../java/
"$PROTOC" wireless.proto --java_out=../java/
"$PROTOC" bluetooth.proto --java_out=../java/

# Go back to the original directory
cd -