-- 13_order_item_modifiers.sql
CREATE TABLE order_item_modifiers (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    order_item_id UUID NOT NULL,
    modifier_option_id UUID NOT NULL,
    extra_price NUMERIC(10, 2) DEFAULT 0,
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    FOREIGN KEY (tenant_id, order_item_id) REFERENCES order_items(tenant_id, id) ON DELETE CASCADE,
    FOREIGN KEY (tenant_id, modifier_option_id) REFERENCES menu_modifier_options(tenant_id, id) ON DELETE RESTRICT
);

-- RLS: order_item_modifiers
ALTER TABLE order_item_modifiers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "order_item_modifiers_all_tenant" ON order_item_modifiers
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
