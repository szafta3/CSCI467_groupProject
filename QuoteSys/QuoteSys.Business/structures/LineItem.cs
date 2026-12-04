namespace QuoteSys.Business;

public class LineItem {
    public int Id { get; set; } = 0;
    public string Description { get; set; } = "";
    public double Amount { get; set; } = 0.0;

    public LineItem() { }
    public LineItem(int id = 0, string description = "", double amount = 0.0) {
        Id = id;
        Description = description;
        Amount = amount;
    }
}