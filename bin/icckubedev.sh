export KUBE_STAGE=dev
kubectl config set-credentials oneapi-dev --token=`kubectl-oidc_login get-token --oidc-issuer-url=https://dex.dev.oneapi-project.net --oidc-client-id=kubernetes --oidc-client-secret=oidc-login --oidc-extra-scope=email --oidc-extra-scope=groups | jq -r ".status.token"`
kubectl config delete-cluster oneapi-$KUBE_STAGE
kubectl config set-cluster oneapi-$KUBE_STAGE --server=https://kubernetes.$KUBE_STAGE.oneapi-project.net
kubectl config set-context oneapi-$KUBE_STAGE --cluster=oneapi-$KUBE_STAGE --user=oneapi-$KUBE_STAGE
kubectl config use-context oneapi-$KUBE_STAGE
