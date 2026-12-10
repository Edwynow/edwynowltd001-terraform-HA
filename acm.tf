resource "aws_acm_certificate" "edwynowltd_app_acm_cert" {
  domain_name               = "edwynowltd-app.edwynowltd.com"
  validation_method         = "DNS"
  
  lifecycle {
    create_before_destroy = true
  }

}


# create a record set in route 53 for domain validatation
resource "aws_route53_record" "route53_record" {
  for_each = {
    for dvo in aws_acm_certificate.edwynowltd_app_acm_cert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = "Z02201682E1QMXIJA6FKE"
}

#validate the certificate
resource "aws_acm_certificate_validation" "edwynowltd_app_cert_validation" {
  certificate_arn         = aws_acm_certificate.edwynowltd_app_acm_cert.arn
  validation_record_fqdns = [for record in aws_route53_record.route53_record : record.fqdn]
}