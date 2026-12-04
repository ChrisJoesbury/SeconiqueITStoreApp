# METADATA
# title: Render service declares a persistent disk
# description: Each service in render.yaml must set a region, plan, disk name, and mount path.
# custom:
#   id: RND-001
#   avd_id: AVD-RND-0001
#   severity: HIGH
#   short_code: missing-render-disk
#   input:
#     selector:
#       - type: yaml
package user.renderdisk
deny[res] {
  service := input.services[_]
  not service_ok(service)
  res := result.new(
    "Render service must set region, plan, and a persistent disk name and mount path",
    service
  )
}
service_ok(service) {
  service.region != ""
  service.plan != ""
  service.disk.name != ""
  service.disk.mountPath != ""
}
