# Policy

Custom check used by the Trivy job in GitHub Actions.

## Files

| File | Purpose |
| --- | --- |
| `render_disk.rego` | Rego policy `user.renderdisk` (RND-001). Each service in `render.yaml` must set a region, a plan, a disk name, and a disk mount path |

The scan fails the workflow when this check, or a high or critical finding, does not pass.
