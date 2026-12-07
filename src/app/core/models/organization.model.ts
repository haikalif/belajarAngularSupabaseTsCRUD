export type SubscriptionPlan = 'basic' | 'pro' | 'enterprise';

export type StaffRole = 'owner' | 'manager' | 'cashier' | 'kitchen' | 'waiter';

export interface Tenant {
  id: string;
  name: string;
  slug: string;
  subscription_plan: SubscriptionPlan;
  is_active: boolean;
  created_at: string;
  updated_at: string;
}

export interface Outlet {
  id: string;
  tenant_id: string;
  name: string;
  address: string | null;
  phone: string | null;
  is_active: boolean;
  created_at: string;
}

export interface StaffProfile {
  id: string;
  tenant_id: string;
  user_id: string;
  outlet_id: string | null;
  full_name: string;
  role: StaffRole;
  is_active: boolean;
  created_at: string;
}
