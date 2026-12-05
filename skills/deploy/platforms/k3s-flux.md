# k3s with Flux

A k3s cluster that Flux keeps in sync with git. CI builds an image per
merge. Flux image automation commits the new tag to the app repo, then
applies it. Nobody runs `kubectl apply` by hand.

## Status

The Flux Kustomization for the app is Ready, and its Deployment has all
replicas available. A pod that keeps restarting is down, even if the
Kustomization says Ready.

## Current version

The image tag in the running Deployment. It must match the tag in the
app repo's manifest on the watched branch. If they differ, Flux has not
caught up yet, or a person changed the cluster by hand. Stop and find
out which.

## Deploy

1. Merge to the branch Flux watches. Wait for CI to build and push the
   image. A failed build means no deploy. Stop.
2. Ask Flux to reconcile now, instead of waiting for its interval: the
   image repository, then the image update, then the Kustomization.
3. Wait until Current version shows the new tag and Status is up.
4. The image update adds a commit to the watched branch. Pull before you
   make the next change.

## Logs

Container logs from the Deployment, since the deploy started. If the pod
never starts, read the pod events instead. They show image pull and
probe failures.

## Rollback

Revert the bad merge on the watched branch and push. CI builds the
reverted code as a new, higher tag, and Flux deploys it. Do not set an
old tag by hand. Image automation replaces it with the newest build.
Confirm Current version shows the new tag and the old behavior is back.
