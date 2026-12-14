terraform {
  required_providers {
    helm = {
      source = "hashicorp/helm"
    }
  }
}

# ArgoCD lui-même.
resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.version_chart
  namespace        = "argocd"
  create_namespace = true
  timeout          = 600
}

# L'application racine (app of apps) : elle surveille deploy/argocd/ dans git
# et crée toutes les Applications qu'elle y trouve.
resource "helm_release" "racine" {
  name       = "racine"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argocd-apps"
  version    = "2.0.6"
  namespace  = "argocd"
  depends_on = [helm_release.argocd]

  values = [yamlencode({
    applications = {
      racine = {
        namespace = "argocd"
        project   = "default"
        source = {
          repoURL        = var.depot
          targetRevision = "main"
          path           = "deploy/argocd"
        }
        destination = {
          server    = "https://kubernetes.default.svc"
          namespace = "argocd"
        }
        syncPolicy = {
          automated = {
            prune    = true
            selfHeal = true
          }
        }
      }
    }
  })]
}
