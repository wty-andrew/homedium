ui           = true
api_addr     = "https://openbao.app.home.arpa"
cluster_addr = "http://openbao:8201"

storage "raft" {
  path    = "/openbao/file"
  node_id = "openbao" # changing it orphans the existing data
}

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = "true" # caddy terminates TLS

  x_forwarded_for_authorized_addrs   = "172.16.0.0/12"
  x_forwarded_for_reject_not_present = "false"
}

seal "static" {
  # bump the id whenever the key changes; move the old pair to previous_key*
  current_key_id = "openbao-unseal-1"
  current_key    = "env://OPENBAO_UNSEAL_KEY"
}
