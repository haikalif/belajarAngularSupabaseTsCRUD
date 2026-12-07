export type PaymentMethod = 'cash' | 'qris' | 'debit' | 'credit' | 'transfer';

export interface Payment {
  id: string;
  tenant_id: string;
  order_id: string;
  payment_method: PaymentMethod;
  amount_paid: number;
  change_due: number;
  payment_gateway_ref: string | null;
  paid_at: string;
  cashier_user_id: string | null;
}
