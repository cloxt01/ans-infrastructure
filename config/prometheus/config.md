*config.prometheus.config*
---
```yml
# my global config
global:
  scrape_interval: 15s # Set the scrape interval to every 15 seconds. Default is every 1 minute.
  evaluation_interval: 15s # Evaluate rules every 15 seconds. The default is every 1 minute.
  # scrape_timeout is set to the global default (10s).

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets: ["localhost:9090"]
  - job_name: "node_exporter"
    static_configs:
      - targets: ["localhost:9100"]
  - job_name: 'mikrotik-snmp'
    scrape_interval: 1m
    scrape_timeout: 45s
    static_configs:
      - targets:
        - 22.0.0.1 #SERVER PULSA
        - 22.0.0.5 #ROUTER CCR2116
    metrics_path: /snmp
    params:
      module: [mikrotik]
      community: [public]
    relabel_configs:
      - source_labels: [__address__]
        target_label: __param_target
      - source_labels: [__param_target]
        target_label: instance
      - target_label: __address__
        replacement: 127.0.0.1:9116  # The SNMP exporter's real hostname:port.
```