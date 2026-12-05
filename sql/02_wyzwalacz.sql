-- 1. Funkcja, która wykona się przy każdej zmianie salda
CREATE OR REPLACE FUNCTION zapisz_historie()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO historia (kto, stare_saldo, nowe_saldo)
    VALUES (OLD.wlasciciel, OLD.saldo, NEW.saldo);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 2. Podpięcie funkcji pod tabelę 'konta'
CREATE TRIGGER trg_historia_salda
AFTER UPDATE ON konta
FOR EACH ROW
EXECUTE FUNCTION zapisz_historie();
