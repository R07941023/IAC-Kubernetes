@REM Argo CD pinned to the version running in the cluster (installed 2026-08-03).
@REM --server-side is required: the applicationsets CRD (~374KB) exceeds the 256KB annotation
@REM limit of client-side apply, which is why that CRD was missing before 2026-12-22.
@REM To upgrade, change v3.4.6 below and run kubectl diff with the same flags first.
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.6/manifests/install.yaml
pause