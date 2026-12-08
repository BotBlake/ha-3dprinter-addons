:{{ .ingress_port }} {
	bind {{ .addon_ip }}

	@supervisor remote_ip {{ .supervisor_ip }}
	handle @supervisor {
		{{ if .camera_url }}
		handle_path /camera* {
			reverse_proxy {{ .camera_url }} {
				flush_interval -1
			}
		}
		{{ end }}
		handle {
			reverse_proxy 127.0.0.1:80 {
				trusted_proxies {{ .supervisor_ip }}
				header_up X-Script-Name {http.request.header.X-Ingress-Path}
				header_up X-Scheme {http.request.header.X-Forwarded-Proto}
			}
		}
	}
	handle {
		respond "Forbidden" 403
	}
}
