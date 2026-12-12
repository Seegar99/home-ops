# Talos Patches

Strategic-merge patches applied by [topf](https://github.com/postfinance/topf) on top of the
generated Talos machine config. Files apply in lexicographic order within each directory, and
directories apply in this order:

- `all/`: every node
- `control-plane/` / `worker/`: nodes with that role
- `node/<host>/`: a single node, by `host` in `../topf.yaml`

`.yaml.tpl` files are Go templates (`{{ .Node.Host }}`, `{{ .KubernetesVersion }}`, `{{ .Data.x }}`).
JSON6902 patches are not supported. Use `$patch: delete` to remove a field or a whole document.

## Talos 1.14 config format

Talos 1.14 split most settings out of the `v1alpha1` document into dedicated documents
(`KubeNetworkConfig`, `KubeAPIServerConfig`, `ResolverConfig`, ...). A `v1alpha1` field and its
replacement document are mutually exclusive, so patch the document, not the old field.
Exceptions kept in `v1alpha1` on purpose:

- `.machine.kubelet`: `extraMounts` has no new-format equivalent yet, so `KubeletConfig` is deleted
- `.cluster.etcd`, `.machine.certSANs`: still `v1alpha1` in 1.14
- `.machine.files`, `.machine.sysctls`, `.machine.kernel`, `.machine.time`, `.machine.network.interfaces`: deprecated but supported

Always check with `mise run talos:apply --dry-run` before applying.
<https://docs.siderolabs.com/talos/v1.14/reference/configuration/document-map>
