namespace QuoteSys.Business;

public class Associate {
    public int Id { get; set; } = 0;
    public string Name { get; set; } = "";
    public string Password { get; set; } = "";
    public string Address { get; set; } = "";
    public double Commission { get; set; } = 0.0;

    public Associate() {}
    public Associate(int id = 0, string name = "", string password = "", string address = "", double commission = 0.0) {
        Id = id;
        Name = name;
        Password = password;
        Address = address;
        Commission = commission;
    }
}
