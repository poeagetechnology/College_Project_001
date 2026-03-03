#!/usr/bin/env python
"""
Script to create a default admin superuser for Django CRM
Default credentials:
    Username: admin
    Password: admin123
    Email: admin@example.com
"""

import os
import django

# Setup Django environment
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'dcrm.settings')
django.setup()

from django.contrib.auth.models import User

def create_admin():
    """Create admin superuser with default credentials"""
    
    username = 'admin'
    email = 'admin@example.com'
    password = 'admin123'
    
    # Check if admin user already exists
    if User.objects.filter(username=username).exists():
        print(f"Admin user '{username}' already exists. Skipping creation.")
        user = User.objects.get(username=username)
        print(f"Existing user: {user.username} ({user.email})")
        return
    
    # Create superuser
    try:
        user = User.objects.create_superuser(
            username=username,
            email=email,
            password=password
        )
        print(f"Superuser created successfully!")
        print(f"  Username: {username}")
        print(f"  Email: {email}")
        print(f"  Password: {password}")
        print("\nIMPORTANT: Please change this password after first login!")
        
    except Exception as e:
        print(f"Error creating superuser: {e}")
        exit(1)

if __name__ == '__main__':
    create_admin()
