-- 04_dining_tables.sql
CREATE TABLE dining_tables (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    outlet_id UUID NOT NULL,
    table_number VARCHAR(20) NOT NULL,
    capacity INT DEFAULT 4 CHECK (capacity > 0),
    status VARCHAR(20) DEFAULT 'available' CHECK (status IN ('available', 'occupied', 'reserved')),
    qr_code_token VARCHAR(64) UNIQUE DEFAULT encode(gen_random_bytes(32), 'hex'),
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    UNIQUE (tenant_id, outlet_id, table_number),
    FOREIGN KEY (tenant_id, outlet_id) REFERENCES outlets(tenant_id, id) ON DELETE CASCADE
);

-- RLS: dining_tables
ALTER TABLE dining_tables ENABLE ROW LEVEL SECURITY;

CREATE POLICY "dining_tables_all_tenant" ON dining_tables
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
