-- 01_tenants.sql
CREATE TABLE tenants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(50) UNIQUE NOT NULL,
    subscription_plan VARCHAR(20) DEFAULT 'pro' CHECK (subscription_plan IN ('basic', 'pro', 'enterprise')),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);

-- RLS: tenants
ALTER TABLE tenants ENABLE ROW LEVEL SECURITY;

CREATE POLICY "tenants_select_own" ON tenants
FOR SELECT TO authenticated
USING (id = auth_tenant_id());

CREATE POLICY "tenants_update_own" ON tenants
FOR UPDATE TO authenticated
USING (id = auth_tenant_id())
WITH CHECK (id = auth_tenant_id());
