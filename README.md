# Box Web Application - Docker Setup

This project provides a complete Docker environment for hosting a web application with Apache 2.4.41, PHP 8.1.0-dev, and MySQL 8.0.

## 🚀 Quick Start

### Prerequisites
- Docker
- Docker Compose

### Running the Application

1. **Clone or navigate to the project directory**
   ```bash
   cd /path/to/your/box/project
   ```

2. **Build and start the containers**
   ```bash
   docker-compose up -d
   ```

3. **Access the application**
   - Web Application: http://localhost:8080
   - phpMyAdmin: http://localhost:8081
   - MySQL Database: localhost:3306

## 📁 Project Structure

```
box/
├── Dockerfile              # Apache + PHP 8.1.0-dev configuration
├── docker-compose.yml      # Multi-container setup
├── .dockerignore          # Docker build exclusions
├── config/
│   └── database.php       # Database connection configuration
├── api/
│   └── status.php         # Sample API endpoint
├── logs/                  # Apache logs (created automatically)
├── mysql/
│   └── init/              # MySQL initialization scripts
└── [your existing web files]
    ├── index.html
    ├── css/
    ├── js/
    ├── images/
    └── ...
```

## 🔧 Configuration

### Environment Variables

The application uses the following environment variables (configured in `docker-compose.yml`):

- `MYSQL_HOST`: Database host (default: db)
- `MYSQL_DATABASE`: Database name (default: box_db)
- `MYSQL_USER`: Database user (default: box_user)
- `MYSQL_PASSWORD`: Database password (default: box_password)
- `PHP_VERSION`: PHP version (default: 8.1.0-dev)
- `APACHE_VERSION`: Apache version (default: 2.4.41)

**Note**: The configuration targets PHP 8.1.0-dev and Apache 2.4.41. Ubuntu 20.04 provides Apache 2.4.41 and PHP 8.1.x, which are much closer to the target versions than Ubuntu 22.04.

### Custom PHP Configuration

You can customize PHP settings by editing `config/php.ini`. This file is automatically mounted into the container and will override default settings.

### Customizing Configuration

1. **Modify PHP settings**: Edit the PHP configuration in the Dockerfile
2. **Change ports**: Update the port mappings in `docker-compose.yml`
3. **Add environment variables**: Extend the environment section in `docker-compose.yml`

### Production Deployment

For production deployment, use the production configuration:

```bash
# Start with production settings
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d

# Or create a .env file with production values
cp env.example .env
# Edit .env with your production values
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

The production configuration includes:
- Resource limits and reservations
- Log rotation
- Environment-specific settings
- Enhanced security configurations

## 🗄️ Database

### Default Credentials
- **Host**: localhost:3306
- **Database**: box_db
- **Username**: box_user
- **Password**: box_password
- **Root Password**: root_password

### Accessing the Database

1. **Via phpMyAdmin**: http://localhost:8081
2. **Via command line**:
   ```bash
   docker-compose exec db mysql -u box_user -p box_db
   ```

### Database Initialization

Place SQL scripts in the `mysql/init/` directory to automatically initialize the database when the container starts.

## 🔍 API Endpoints

### Status Check
- **URL**: http://localhost:8080/api/status.php
- **Method**: GET
- **Response**: JSON with server status and database connection info

Example response:
```json
{
  "status": "success",
  "message": "Application is running successfully",
  "timestamp": "2024-01-15 10:30:00",
  "server": {
    "php_version": "8.1.0",
    "apache_version": "Apache/2.4.41",
    "mysql_version": "8.0.35"
  },
  "environment": {
    "mysql_host": "db",
    "mysql_database": "box_db"
  }
}
```

## 🛠️ Development

### Adding PHP Files

1. Create PHP files in the project root or subdirectories
2. Access them via http://localhost:8080/your-file.php

### Database Connection

Use the provided `Database` class in `config/database.php`:

```php
require_once 'config/database.php';

$db = new Database();
$pdo = $db->getConnection();

// Your database operations here
$stmt = $pdo->query("SELECT * FROM your_table");
$results = $stmt->fetchAll();
```

### Logs

Apache logs are available in the `logs/` directory:
- Access logs: `logs/apache/access.log`
- Error logs: `logs/apache/error.log`

## 🐳 Docker Commands

### Useful Commands

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f web
docker-compose logs -f db

# Rebuild containers
docker-compose up -d --build

# Access container shell
docker-compose exec web bash
docker-compose exec db bash

# Remove all containers and volumes
docker-compose down -v
```

### Troubleshooting

1. **Port conflicts**: Change port mappings in `docker-compose.yml`
2. **Permission issues**: Ensure proper file permissions on the host
3. **Database connection**: Wait for MySQL to fully start (may take 30-60 seconds)

## 🔒 Security Notes

- Change default passwords in production
- Use environment files for sensitive data
- Consider using Docker secrets for production deployments
- Enable SSL/TLS for production use

## 📝 License

This Docker setup is provided as-is for development and production use.

## 🤝 Contributing

Feel free to submit issues and enhancement requests! 