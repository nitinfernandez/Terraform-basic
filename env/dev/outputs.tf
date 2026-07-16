
output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "website_url" {
  value = "https://fudoshin.com"
}

output "asg_name" {
  value = module.asg.asg_name
}

output "vpc_id" {
  value = module.vpc.vpc_id
}