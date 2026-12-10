CREATE PROCEDURE dbo.ValidateConfiguration
    @CPUId INT,
    @GPUId INT,
    @PCUId INT,
    @SSDId INT,
    @RAMId INT,
    @MoboId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Validate CPU
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @CPUId AND type = 'CPU'
    )
        THROW 50001, 'Invalid CPU.', 1;

    -- Validate GPU
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @GPUId AND type = 'GPU'
    )
        THROW 50002, 'Invalid GPU.', 1;

    -- Validate PCU
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @PCUId AND type = 'PCU'
    )
        THROW 50003, 'Invalid PCU.', 1;

    -- Validate SSD
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @SSDId AND type = 'SSD'
    )
        THROW 50004, 'Invalid SSD.', 1;

    -- Validate RAM
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @RAMId AND type = 'RAM'
    )
        THROW 50005, 'Invalid RAM.', 1;

    -- Validate Motherboard
    IF NOT EXISTS (
        SELECT 1 FROM dbo.bases
        WHERE id = @MoboId AND type = 'MOBO'
    )
        THROW 50006, 'Invalid motherboard.', 1;

    PRINT 'Configuration is valid.';
END;
GO
