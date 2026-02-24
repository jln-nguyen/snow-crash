#!/bin/bash
echo "test" > /tmp/test
echo "a" > /tmp/a

while true
do
	ln -sf ~/token /tmp/test
	ln -sf /tmp/a /tmp/test
done