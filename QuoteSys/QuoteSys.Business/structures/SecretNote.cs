namespace QuoteSys.Business;

public class SecretNote {
    public int Id { get; set; } = 0;
    public string Description { get; set; } = String.Empty;
    
    public SecretNote() {}
    public SecretNote(int id = 0, string description = "") {
        Id = id;
        Description = description;
    }
}

