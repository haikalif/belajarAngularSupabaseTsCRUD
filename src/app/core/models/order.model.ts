export type OrderType = 'dine_in' | 'takeaway' | 'delivery';

export type OrderStatus = 'open' | 'in_kitchen' | 'served' | 'completed' | 'cancelled';

export type PaymentStatus = 'unpaid' | 'paid' | 'refunded';

export type KitchenStatus = 'queued' | 'cooking' | 'ready' | 'served' | 'cancelled';

export interface Order {
  id: string;
  tenant_id: string;
  outlet_id: string;
  table_id: string | null;
  order_number: string;
  order_type: OrderType;
  status: OrderStatus;
  customer_name: string | null;
  subtotal: number;
  tax_amount: number;
  service_charge: number;
  total_amount: number;
  payment_status: PaymentStatus;
  created_at: string;
  updated_at: string;
}

export interface OrderItem {
  id: string;
  tenant_id: string;
  order_id: string;
  menu_item_id: string;
  quantity: number;
  unit_price: number;
  subtotal: number;
  notes: string | null;
  kitchen_status: KitchenStatus;
  created_at: string;
}

export interface OrderItemModifier {
  id: string;
  tenant_id: string;
  order_item_id: string;
  modifier_option_id: string;
  extra_price: number;
}
