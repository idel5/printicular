using System;
using System.Collections.Generic;

namespace Printacular.Data.DbSource;

public partial class AddOn
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public string? Description { get; set; }

    public decimal Price { get; set; }

    public bool? Active { get; set; }

    public virtual ICollection<OrderAddOn> OrderAddOns { get; set; } = new List<OrderAddOn>();
}
