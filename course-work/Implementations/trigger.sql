CREATE TRIGGER trg_base_price_update
ON bases
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Check whether price was updated
    UPDATE o
    SET o.revenue = i.price
    FROM orders AS o
    INNER JOIN inserted AS i
        ON o.base_id = i.id
    INNER JOIN deleted AS d
        ON d.id = i.id
    WHERE
        i.price <> d.price
        OR (i.price IS NULL AND d.price IS NOT NULL)
        OR (i.price IS NOT NULL AND d.price IS NULL);

END;
GO
