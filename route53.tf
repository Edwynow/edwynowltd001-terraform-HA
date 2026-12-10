resource "aws_route53_record" "edwynowltd_route53_record" {
  zone_id = "Z02201682E1QMXIJA6FKE"
  name    = "edwynowltd-app.edwynowltd.com"
  type    = "A"
  alias {
    name                   = aws_lb.edwynowltd_app_lb.dns_name
    zone_id                = aws_lb.edwynowltd_app_lb.zone_id
    evaluate_target_health = true
  }

}