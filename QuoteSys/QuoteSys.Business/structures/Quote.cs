namespace QuoteSys.Business;

public class Quote {
    public int QuoteId { get; set; } = 0;
    public int AssociateId { get; set; } = 0;
    public int CustomerId { get; set; } = 0;
    public int LineItemId { get; set; } = 0;
    public int SecretNoteId { get; set; } = 0;
    public bool IsDiscount { get; set; } = false;
    public double Discount { get; set; } = 0.0;
    public string Status { get; set; } = "";
    public TimeSpan Date { get; set; } = TimeSpan.Zero;
    
    public Quote() { }
    public Quote(int quoteId = 0, int associateId = 0, int customerId = 0, int lineItemId = 0,
        int secretNoteId = 0, bool isDiscount = false, double discount = 0.0, string status = "",
        TimeSpan date = default(TimeSpan)) {
        QuoteId = quoteId;
        AssociateId = associateId;
        CustomerId = customerId;
        LineItemId = lineItemId;
        SecretNoteId = secretNoteId;
        IsDiscount = isDiscount;
        Discount = discount;
        Status = status;
        Date = date;
    }
    
}