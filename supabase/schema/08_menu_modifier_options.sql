-- 08_menu_modifier_options.sql
CREATE TABLE menu_modifier_options (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    modifier_id UUID NOT NULL,
    name VARCHAR(50) NOT NULL,
    extra_price NUMERIC(10, 2) DEFAULT 0 CHECK (extra_price >= 0),
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    FOREIGN KEY (tenant_id, modifier_id) REFERENCES menu_modifiers(tenant_id, id) ON DELETE CASCADE
);

-- RLS: menu_modifier_options
ALTER TABLE menu_modifier_options ENABLE ROW LEVEL SECURITY;

CREATE POLICY "menu_modifier_options_all_tenant" ON menu_modifier_options
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
