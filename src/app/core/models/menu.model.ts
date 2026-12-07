export interface MenuCategory {
  id: string;
  tenant_id: string;
  name: string;
  sort_order: number;
}

export interface MenuItem {
  id: string;
  tenant_id: string;
  category_id: string;
  sku: string | null;
  name: string;
  description: string | null;
  base_price: number;
  is_available: boolean;
  image_url: string | null;
  created_at: string;
}

export interface MenuModifier {
  id: string;
  tenant_id: string;
  name: string;
  is_required: boolean;
  min_selection: number;
  max_selection: number;
}

export interface MenuModifierOption {
  id: string;
  tenant_id: string;
  modifier_id: string;
  name: string;
  extra_price: number;
}
