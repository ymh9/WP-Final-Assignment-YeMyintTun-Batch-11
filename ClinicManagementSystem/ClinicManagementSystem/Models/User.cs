using System.ComponentModel.DataAnnotations;

namespace ClinicManagementSystem.Models
{
    public class User
    {
        public int ID { get; set; }

        [Required]
        public string UserCode { get; set; } = string.Empty;

        [Required]
        public string PersonNo { get; set; } = string.Empty;

        [Required]
        [DataType(DataType.Password)]
        public string Password { get; set; } = string.Empty;

        public DateTime RegisteredSince { get; set; } = DateTime.Now;
        public Person? Person { get; set; }
        public ICollection<UserRole>? UserRoles { get; set; }
    }
}