resource "helm_release" "argocd" {
	name = "argocd"
  chart = "${path.module}/argo-cd-10.20.12.tgz"
	namespace = "argocd"
	create_namespace = true
  depends_on = [minikube_cluster.minikube_docker]

	
	values = [
   <<EOF
   server:
     service:
       type: ClusterIP
   EOF
	]
}
