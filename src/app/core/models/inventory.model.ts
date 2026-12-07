export interface InventoryItem {
  id: string;
  tenant_id: string;
  outlet_id: string;
  name: string;
  unit: string;
  current_stock: number;
  minimum_stock: number;
  cost_per_unit: number;
}

export interface Recipe {
  id: string;
  tenant_id: string;
  menu_item_id: string;
  inventory_item_id: string;
  quantity_required: number;
}
