using System;
using System.Collections.Generic;

namespace Printacular.Data.DbSource;

public partial class Customization
{
    public int Id { get; set; }

    public int OrderItemId { get; set; }

    public string? UploadedFileUrl { get; set; }

    public string? CustomText { get; set; }

    public string? TextPosition { get; set; }

    public string? Notes { get; set; }

    public virtual OrderItem OrderItem { get; set; } = null!;
}
