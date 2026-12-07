-- 05_menu_categories.sql
CREATE TABLE menu_categories (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL,
    sort_order INT DEFAULT 0,
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id)
);

-- RLS: menu_categories
ALTER TABLE menu_categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "menu_categories_all_tenant" ON menu_categories
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
