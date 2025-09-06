using System;
using System.Collections.Generic;

namespace Printacular.Data.DbSource;

public partial class Payment
{
    public int Id { get; set; }

    public int OrderId { get; set; }

    public string? Provider { get; set; }

    public string? Status { get; set; }

    public decimal Amount { get; set; }

    public string? TransactionId { get; set; }

    public DateTime? PaidAt { get; set; }

    public virtual Order Order { get; set; } = null!;
}
