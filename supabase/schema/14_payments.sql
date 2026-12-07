-- 14_payments.sql
CREATE TABLE payments (
    id UUID DEFAULT gen_random_uuid(),
    tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
    order_id UUID NOT NULL,
    payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('cash', 'qris', 'debit', 'credit', 'transfer')),
    amount_paid NUMERIC(12, 2) NOT NULL CHECK (amount_paid > 0),
    change_due NUMERIC(12, 2) DEFAULT 0 CHECK (change_due >= 0),
    payment_gateway_ref VARCHAR(100),
    paid_at TIMESTAMPTZ DEFAULT now(),
    cashier_user_id UUID,
    PRIMARY KEY (tenant_id, id),
    UNIQUE (tenant_id, id),
    FOREIGN KEY (tenant_id, order_id) REFERENCES orders(tenant_id, id) ON DELETE RESTRICT
);

-- RLS: payments
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "payments_all_tenant" ON payments
FOR ALL TO authenticated
USING (tenant_id = auth_tenant_id())
WITH CHECK (tenant_id = auth_tenant_id());
