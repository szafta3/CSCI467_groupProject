namespace QuoteSys.Business;

public class Customer {
    public int Id { get; set; } = 0;
    public string Name { get; set; } = "";
    public string City { get; set; } = "";
    public string Street { get; set; } = "";
    public string Contact { get; set; } = "";

    public Customer() { }
    public Customer(int id = 0, string name = "", string city = "", string street = "", string contact = "") {
        Id = id;
        Name = name;
        City = city;
        Street = street;
        Contact = contact;
    }
}
