-- 07_menu_modifiers.sql
CREATE TABLE menu_modifiers (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL,
    is_required BOOLEAN DEFAULT false,
    min_selection INT DEFAULT 0,
    max_selection INT DEFAULT 1,
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id)
);

-- RLS: menu_modifiers
ALTER TABLE menu_modifiers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "menu_modifiers_all_tenant" ON menu_modifiers
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
