-- 10_recipes.sql
CREATE TABLE recipes (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    menu_item_id UUID NOT NULL,
    inventory_item_id UUID NOT NULL,
    quantity_required NUMERIC(10, 3) NOT NULL CHECK (quantity_required > 0),
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    UNIQUE (tenant_id, menu_item_id, inventory_item_id),
    FOREIGN KEY (tenant_id, menu_item_id) REFERENCES menu_items(tenant_id, id) ON DELETE CASCADE,
    FOREIGN KEY (tenant_id, inventory_item_id) REFERENCES inventory_items(tenant_id, id) ON DELETE CASCADE
);

-- RLS: recipes
ALTER TABLE recipes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "recipes_all_tenant" ON recipes
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
