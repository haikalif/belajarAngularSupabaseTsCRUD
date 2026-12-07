-- 09_inventory_items.sql
CREATE TABLE inventory_items (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    outlet_id UUID NOT NULL,
    name VARCHAR(100) NOT NULL,
    unit VARCHAR(15) NOT NULL,
    current_stock NUMERIC(12, 3) DEFAULT 0 CHECK (current_stock >= 0),
    minimum_stock NUMERIC(12, 3) DEFAULT 5,
    cost_per_unit NUMERIC(12, 2) DEFAULT 0,
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    FOREIGN KEY (tenant_id, outlet_id) REFERENCES outlets(tenant_id, id) ON DELETE CASCADE
);

-- RLS: inventory_items
ALTER TABLE inventory_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "inventory_items_all_tenant" ON inventory_items
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
