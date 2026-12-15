# Argo CD with Helm

Kubernetes apps that Argo CD keeps in sync with a GitOps repo. CI in the
app repo builds and pushes an image. The GitOps repo holds the Argo CD
Applications and the Helm values for each environment. A deploy is a
merged change to those values. Nobody runs `kubectl apply` or
`helm upgrade` by hand.

## Status

The Argo CD Application is Synced and Healthy, and its workloads have
all replicas available. A pod that keeps restarting is down, even if
Argo CD says Healthy. OutOfSync with no pending change means someone
changed the cluster by hand. Stop and find out who.

## Current version

The image tag in the running workload. It must match the tag in the
values file at the revision Argo CD has synced. Write down that
revision too. It is the rollback point.

## Deploy

1. Check that CI built and pushed the image tag you will deploy. No
   image means no deploy. Stop.
2. Change the tag or values in the GitOps repo for this environment
   only, and merge it to the branch the Application tracks.
3. If the Application syncs by hand, sync it. Otherwise refresh it, so
   you do not wait for the poll interval.
4. Wait until it is Synced and Healthy, and Current version shows the
   new tag. Sync hooks and waves run in order. A failed hook stops the
   sync. Stop there too.

## Logs

Container logs from the workload since the sync started. If pods never
start, read the pod events, which show image pull and probe failures.
If the sync fails, read the Application's conditions and the events of
its degraded resources.

## Rollback

Revert the values change in the GitOps repo and merge it. Argo CD syncs
the old tag. Do not use Argo CD's own rollback when auto-sync is on.
Auto-sync undoes it on the next poll. Confirm Current version shows the
old tag, and Status is up.
