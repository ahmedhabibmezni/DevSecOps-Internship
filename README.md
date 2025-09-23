# DevSecOps Internship Project Configurations

This repository holds the configuration files for a DevSecOps internship project. The setup integrates Fluent Bit for log collection and processing, Loki for log storage and querying, and Grafana for visualization and dashboards. It uses Docker Compose for easy deployment, along with a simple test script to verify the setup.

## Project Overview
The project demonstrates a basic logging pipeline in a DevSecOps context:
- **Fluent Bit**: Acts as a lightweight log processor and forwarder.
- **Loki**: A Prometheus-inspired log aggregation system for storing and querying logs.
- **Grafana**: Provides dashboards to visualize logs and metrics from Loki.
- **Test Script**: A shell script for testing the logging flow.

This setup is ideal for monitoring containerized applications, emphasizing security and operational best practices in development workflows.

## Directory Structure
```
.
├── Fluent-bit/
│   ├── docker-compose.yml     # Docker Compose file for Fluent Bit
│   ├── fluent-bit.conf        # Main Fluent Bit configuration
│   ├── parsers.conf           # Custom parsers for log formats
│   └── plugins.conf           # Plugin configurations for inputs/outputs
├── Grafana/
│   ├── docker-compose.yml     # Docker Compose file for Grafana
│   └── grafana.ini            # Grafana server configuration
├── Loki/
│   ├── docker-compose.yml     # Docker Compose file for Loki
│   └── loki-config.yml        # Loki server configuration
└── Test/
    └── test.sh                # Shell script for testing the logging setup
```

## Prerequisites
- Docker and Docker Compose installed on your system.
- Basic knowledge of YAML configuration files.
- Access to a terminal or command line interface.

## Setup Instructions
1. **Clone the Repository**:
   ```
   git clone https://github.com/your-username/your-repo-name.git
   cd your-repo-name
   ```

2. **Deploy the Stack**:
   - Start Fluent Bit: Navigate to the `Fluent-bit` directory and run `docker-compose up -d`.
   - Start Loki: Navigate to the `Loki` directory and run `docker-compose up -d`.
   - Start Grafana: Navigate to the `Grafana` directory and run `docker-compose up -d`.

   Alternatively, to run the entire stack from the root directory, you can create a combined `docker-compose.yml` by merging the individual files (not provided in this repo).

3. **Configure Integrations**:
   - Ensure Fluent Bit's output in `fluent-bit.conf` points to Loki (e.g., via HTTP endpoint).
   - In Grafana, add Loki as a data source using the URL `http://loki:3100`.
   - Customize `parsers.conf` and `plugins.conf` as needed for your log sources.

4. **Test the Setup**:
   - Run the test script: `bash Test/test.sh`.
   - This script may generate sample logs; check Loki and Grafana to verify ingestion and visualization.

## Customization
- **Fluent Bit**: Modify `fluent-bit.conf` for input sources (e.g., tailing files) and outputs (e.g., to Loki).
- **Loki**: Adjust `loki-config.yml` for retention policies or storage options.
- **Grafana**: Edit `grafana.ini` for themes, security, or plugin settings.
- For production use, consider adding security features like authentication, encryption, and monitoring for vulnerabilities.

## Troubleshooting
- If containers fail to start, check Docker logs: `docker logs <container-name>`.
- Ensure ports are not conflicting (e.g., Loki on 3100, Grafana on 3000).
- Verify network connectivity between services if running in separate Compose files.

## Contributing
Feel free to fork this repository and submit pull requests for improvements, such as additional configurations or documentation updates.

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details (add one if not present).

For questions or issues, open a GitHub issue.
```
