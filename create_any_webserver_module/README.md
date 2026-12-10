The "Generic Web Server" (Basic Input/Output)
The module can spin up any web server (Nginx, Apache, or a custom app) by just changing variables.

The Module logic: Create a module that takes container_name, image_name, and port as variables.

The Practice: In your root main.tf, call this module 3 times to create:
A "Blog" server (Nginx) on port 8080.
A "Shop" server (Apache) on port 8081.
A "Dev" server (Your own custom image) on port 8082.

What you learn: How to use Variables and Outputs to make a module flexible.