-- 15_triggers.sql
-- Trigger pemotongan stok bahan otomatis saat status pesanan dapur berubah jadi 'cooking'
CREATE OR REPLACE FUNCTION trigger_deduct_inventory()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
DECLARE
    rec RECORD;
BEGIN
    IF (NEW.kitchen_status = 'cooking' AND (OLD.kitchen_status IS NULL OR OLD.kitchen_status = 'queued')) THEN
        FOR rec IN
            SELECT r.inventory_item_id, (r.quantity_required * NEW.quantity) AS total_needed
            FROM recipes r
            WHERE r.tenant_id = NEW.tenant_id AND r.menu_item_id = NEW.menu_item_id
        LOOP
            UPDATE inventory_items
            SET current_stock = GREATEST(0, current_stock - rec.total_needed)
            WHERE tenant_id = NEW.tenant_id AND id = rec.inventory_item_id;
        END LOOP;
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_auto_deduct_stock ON order_items;

CREATE TRIGGER trg_auto_deduct_stock
AFTER UPDATE OF kitchen_status ON order_items
FOR EACH ROW EXECUTE FUNCTION trigger_deduct_inventory();
