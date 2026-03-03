#!/bin/bash

# Django CRM Setup Script
# This script sets up the Django CRM application and creates a default admin user

echo "======================================"
echo "Django CRM - Setup Script"
echo "======================================"
echo ""

# Check if Python is installed
if ! command -v python &> /dev/null && ! command -v python3 &> /dev/null; then
    echo "Error: Python is not installed. Please install Python 3.8 or higher."
    exit 1
fi

# Use python3 if available, otherwise use python
PYTHON_CMD="python"
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
fi

echo "Using Python: $PYTHON_CMD"
$PYTHON_CMD --version
echo ""

# Install dependencies
echo "Installing dependencies from requirements.txt..."
$PYTHON_CMD -m pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "Error: Failed to install dependencies."
    exit 1
fi
echo "✓ Dependencies installed successfully"
echo ""

# Remove old database (optional - uncomment if you want to start fresh)
# if [ -f "db.sqlite3" ]; then
#     echo "Removing old database..."
#     rm db.sqlite3
#     echo "✓ Old database removed"
#     echo ""
# fi

# Remove old migrations (optional - uncomment if you want to start fresh)
# if [ -d "website/migrations" ]; then
#     echo "Removing old migrations..."
#     find website/migrations -name "*.py" ! -name "__init__.py" -delete
#     find website/migrations -name "*.pyc" -delete
#     echo "✓ Old migrations removed"
#     echo ""
# fi

# Create migrations
echo "Creating database migrations..."
$PYTHON_CMD manage.py makemigrations
if [ $? -ne 0 ]; then
    echo "Error: Failed to create migrations."
    exit 1
fi
echo "✓ Migrations created successfully"
echo ""

# Apply migrations
echo "Applying database migrations..."
$PYTHON_CMD manage.py migrate
if [ $? -ne 0 ]; then
    echo "Error: Failed to apply migrations."
    exit 1
fi
echo "✓ Migrations applied successfully"
echo ""

# Create superuser with default credentials
echo "Creating admin superuser..."
$PYTHON_CMD create_admin.py
if [ $? -ne 0 ]; then
    echo "Error: Failed to create admin user."
    exit 1
fi
echo "✓ Admin user created successfully"
echo ""

# Success message
echo "======================================"
echo "Setup completed successfully!"
echo "======================================"
echo ""
echo "Default Admin Credentials:"
echo "  Username: admin"
echo "  Password: admin123"
echo "  Email: admin@example.com"
echo ""
echo "IMPORTANT: Please change the default password after first login!"
echo ""
echo "To start the development server, run:"
echo "  $PYTHON_CMD manage.py runserver"
echo ""
echo "Then visit: http://127.0.0.1:8000/"
echo "Admin panel: http://127.0.0.1:8000/admin/"
echo ""
