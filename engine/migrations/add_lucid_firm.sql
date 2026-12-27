
BEGIN;

ALTER TABLE prop_farm_accounts
    DROP CONSTRAINT IF EXISTS prop_farm_accounts_firm_check;

ALTER TABLE prop_farm_accounts
    ADD CONSTRAINT prop_farm_accounts_firm_check
    CHECK (firm IN ('apex', 'tradeify', 'mffu', 'bulenox', 'lucid'));

COMMIT;
