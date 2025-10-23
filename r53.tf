# module "records" {
#   source  = "terraform-aws-modules/route53/aws//modules/records"
#   version = ">= 1.5.7"
#   for_each = local.ips
#   zone_name = var.zone_name

#   records = [
#     {
#       name    = "${each.key}"
#       type    = "A"
#       ttl     = 1
#       records = [
#         each.key == "Web" ? each.value.public_ip : each.value.private_ip
#       ]
#     }
#   ]
# }


# resource "aws_route53_record" "record" {
#   for_each = var.instances
#   zone_id = var.zone_id
#   name    = "${each.key}.${var.zone_name}"
#   type    = "A"
#   ttl     = 1
#   records = [ each.key == "Web" ? each.value.public_ip : each.value.private_ip]
# }

resource "aws_route53_record" "records" {
  for_each = local.ips

  zone_id = var.zone_id  # or use var.zone_id if available
  name    = "${each.key}.${var.zone_name}"
  type    = "A"
  ttl     = 1
  records = [
    each.key == "Web" ? each.value.public_ip : each.value.private_ip
  ]
}
