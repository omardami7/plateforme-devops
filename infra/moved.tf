# Le code a été réorganisé en modules : les ressources ont changé d'adresse,
# pas de contenu. Ces blocs le disent à Terraform pour éviter de tout recréer.
moved {
  from = kind_cluster.this
  to   = module.cluster.kind_cluster.this
}

moved {
  from = helm_release.argocd
  to   = module.argocd.helm_release.argocd
}
