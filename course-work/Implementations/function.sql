CREATE FUNCTION dbo.CalculateConfigurationPrice
(
    @CPUId INT,
    @GPUId INT,
    @PCUId INT,
    @SSDId INT,
    @RAMId INT,
    @MoboId INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @TotalPrice DECIMAL(18,2);

    SELECT @TotalPrice =
        ISNULL(cpu.price, 0) +
        ISNULL(gpu.price, 0) +
        ISNULL(pcu.price, 0) +
        ISNULL(ssd.price, 0) +
        ISNULL(ram.price, 0) +
        ISNULL(mobo.price, 0)

    FROM dbo.bases AS cpu
    CROSS JOIN dbo.bases AS gpu
    CROSS JOIN dbo.bases AS pcu
    CROSS JOIN dbo.bases AS ssd
    CROSS JOIN dbo.bases AS ram
    CROSS JOIN dbo.bases AS mobo

    WHERE cpu.id = @CPUId
      AND gpu.id = @GPUId
      AND pcu.id = @PCUId
      AND ssd.id = @SSDId
      AND ram.id = @RAMId
      AND mobo.id = @MoboId;

    RETURN ISNULL(@TotalPrice, 0);
END;
GO
