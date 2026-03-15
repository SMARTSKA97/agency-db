-- Create the Clients Table (CRM Schema)
CREATE TABLE crm.clients (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    business_name VARCHAR(255) NOT NULL,
    contact_person VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    website VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Attach the updated_at trigger we created in V1
CREATE TRIGGER update_crm_clients_modtime
    BEFORE UPDATE ON crm.clients
    FOR EACH ROW EXECUTE PROCEDURE update_modified_column();