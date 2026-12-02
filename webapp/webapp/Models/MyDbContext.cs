using Microsoft.EntityFrameworkCore;

namespace webapp.Models
{
    public class MyDbContext : DbContext
    {
        public MyDbContext() { }

        public MyDbContext(DbContextOptions<MyDbContext> options) : base(options) { }

        public DbSet<Alumno> Alumnos { get; set; }
        public DbSet<Materias> Materias { get; set; }
        public DbSet<Docente> Docentes { get; set; }
        public DbSet<Periodo> Periodos { get; set; }
        public DbSet<Matricula> Matriculas { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);
            modelBuilder.Entity<Alumno>().HasKey(a => a.idAlumno);
            modelBuilder.Entity<Materias>().HasKey(m => m.IdMateria);
            modelBuilder.Entity<Docente>().HasKey(d => d.idDocente);
            modelBuilder.Entity<Periodo>().HasKey(p => p.idPeriodo);
            modelBuilder.Entity<Matricula>().HasKey(m => m.idMatricula);

            modelBuilder.Entity<Matricula>()
                .HasOne(m => m.Alumno)
                .WithMany(a => a.Matriculas)
                .HasForeignKey(m => m.idAlumno)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<Matricula>()
                .HasOne(m => m.Periodo)
                .WithMany(p => p.Matriculas)
                .HasForeignKey(m => m.idPeriodo)
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
