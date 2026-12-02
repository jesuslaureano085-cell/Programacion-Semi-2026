using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using webapp.Models;

namespace webapp.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class MatriculasController : ControllerBase
    {
        private readonly MyDbContext _context;

        public MatriculasController(MyDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<object>>> GetMatricula()
        {
            return await _context.Matriculas
                .Include(m => m.Alumno)
                .Include(m => m.Periodo)
                .Select(m => new
                {
                    m.idMatricula,
                    m.idPeriodo,
                    m.idAlumno,
                    m.fecha,
                    alumno = new
                    {
                        m.Alumno!.idAlumno,
                        m.Alumno!.codigo,
                        m.Alumno!.nombre,
                        m.Alumno!.direccion,
                        m.Alumno!.telefono,
                        m.Alumno!.email
                    },
                    periodo = new
                    {
                        m.Periodo!.idPeriodo,
                        m.Periodo!.fecha,
                        m.Periodo!.periodo
                    }
                })
                .ToListAsync();
        }

        [HttpGet("buscar")]
        public async Task<ActionResult<IEnumerable<object>>> BuscarMatricula([FromQuery] MatriculaBusquedaParametros parametros)
        {
            var consulta = _context.Matriculas
                .Include(m => m.Alumno)
                .Include(m => m.Periodo)
                .Select(m => new
                {
                    m.idMatricula,
                    m.idPeriodo,
                    m.idAlumno,
                    m.fecha,
                    alumno = new
                    {
                        m.Alumno!.idAlumno,
                        m.Alumno!.codigo,
                        m.Alumno!.nombre,
                        m.Alumno!.direccion,
                        m.Alumno!.telefono,
                        m.Alumno!.email
                    },
                    periodo = new
                    {
                        m.Periodo!.idPeriodo,
                        m.Periodo!.fecha,
                        m.Periodo!.periodo
                    }
                })
                .AsQueryable();

            if (!string.IsNullOrEmpty(parametros.buscar))
            {
                consulta = consulta.Where(matricula =>
                    matricula.fecha.ToString().Contains(parametros.buscar) ||
                    matricula.alumno.nombre.Contains(parametros.buscar) ||
                    matricula.alumno.codigo.Contains(parametros.buscar) ||
                    matricula.periodo.periodo.Contains(parametros.buscar));
            }

            return await consulta.ToListAsync();
        }

        [HttpGet("{idmatricula}")]
        public async Task<ActionResult<Matricula>> GetMatricula(int idmatricula)
        {
            var matricula = await _context.Matriculas.FindAsync(idmatricula);

            if (matricula == null)
            {
                return NotFound();
            }

            return matricula;
        }

        [HttpPut("{idmatricula}")]
        public async Task<IActionResult> PutMatricula(int idmatricula, Matricula matricula)
        {
            if (idmatricula != matricula.idMatricula)
            {
                return BadRequest();
            }

            _context.Entry(matricula).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!MatriculaExists(idmatricula))
                {
                    return NotFound();
                }
                throw;
            }

            return NoContent();
        }

        [HttpPost]
        public async Task<ActionResult<Matricula>> PostMatricula(Matricula matricula)
        {
            _context.Matriculas.Add(matricula);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetMatricula), new { idmatricula = matricula.idMatricula }, matricula);
        }

        [HttpDelete("{idmatricula}")]
        public async Task<IActionResult> DeleteMatricula(int idmatricula)
        {
            var matricula = await _context.Matriculas.FindAsync(idmatricula);
            if (matricula == null)
            {
                return NotFound();
            }

            _context.Matriculas.Remove(matricula);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool MatriculaExists(int idmatricula)
        {
            return _context.Matriculas.Any(e => e.idMatricula == idmatricula);
        }
    }
}
