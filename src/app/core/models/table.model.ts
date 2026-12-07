export type TableStatus = 'available' | 'occupied' | 'reserved';

export interface DiningTable {
  id: string;
  tenant_id: string;
  outlet_id: string;
  table_number: string;
  capacity: number;
  status: TableStatus;
  qr_code_token: string;
}
