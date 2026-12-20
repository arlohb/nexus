#!/bin/sh

kubectl delete job --ignore-not-found=true renovate-tmp

kubectl create job --from=cronjob/renovate renovate-tmp -n default

