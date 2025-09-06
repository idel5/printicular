using System;
using System.Collections.Generic;

namespace Printacular.Data.DbSource;

public partial class OrderAddOn
{
    public int Id { get; set; }

    public int OrderId { get; set; }

    public int AddOnId { get; set; }

    public virtual AddOn AddOn { get; set; } = null!;

    public virtual Order Order { get; set; } = null!;
}
