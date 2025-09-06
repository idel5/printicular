using System;
using System.Collections.Generic;

namespace Printacular.Data.DbSource;

public partial class Order
{
    public int Id { get; set; }

    public int UserId { get; set; }

    public string? Status { get; set; }

    public decimal? TotalPrice { get; set; }

    public string? PaymentStatus { get; set; }

    public string? DeliveryMethod { get; set; }

    public string? DeliveryAddress { get; set; }

    public DateTime? CreatedAt { get; set; }

    public virtual ICollection<OrderAddOn> OrderAddOns { get; set; } = new List<OrderAddOn>();

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual ICollection<Payment> Payments { get; set; } = new List<Payment>();

    public virtual User User { get; set; } = null!;
}
