using System.ComponentModel.DataAnnotations;
using System.Text.Json.Serialization;

namespace webapp.Models
{
    public class Periodo
    {
        [Key]
        public int idPeriodo { get; set; }

        public DateTime fecha { get; set; }
        public string periodo { get; set; } = string.Empty;

        [JsonIgnore]
        public ICollection<Matricula>? Matriculas { get; set; }
    }
}
