-- Database initialization script for {{project-name}}
-- This script is automatically executed when the PostgreSQL container starts

-- Create additional databases if needed
-- CREATE DATABASE {{project_name}}_test;

-- Create custom extensions (if needed)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create initial database user for the application (optional)
-- CREATE USER {{project_name}}_user WITH PASSWORD '{{project_name}}_user_password';
-- GRANT ALL PRIVILEGES ON DATABASE {{project_name}}_dev TO {{project_name}}_user;

-- Insert initial data (optional)
-- This will be executed after Serverpod creates the tables

-- Example: Insert default admin user
-- INSERT INTO users (email, username, created_at) 
-- VALUES ('admin@{{project-name-kebab}}.com', 'admin', NOW());

-- Example: Insert default user preferences
-- INSERT INTO user_preferences (theme, language, notifications, email_updates, push_notifications)
-- VALUES ('light', 'en', true, true, false);

-- Create custom functions or triggers (if needed)
-- Example: Function to update 'updated_at' timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Example: Create a trigger for the user_profile table
-- (This trigger will be useful when the table is created by Serverpod)
-- CREATE TRIGGER update_user_profile_updated_at 
--     BEFORE UPDATE ON user_profile 
--     FOR EACH ROW 
--     EXECUTE PROCEDURE update_updated_at_column();

COMMIT;