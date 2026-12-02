using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using webapp.Models;

namespace webapp.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class PeriodosController : ControllerBase
    {
        private readonly MyDbContext _context;

        public PeriodosController(MyDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Periodo>>> GetPeriodos()
        {
            return await _context.Periodos.ToListAsync();
        }

        [HttpGet("buscar")]
        public async Task<ActionResult<IEnumerable<Periodo>>> BuscarPeriodo([FromQuery] PeriodoBusquedaParametro parametros)
        {
            var consulta = _context.Periodos.AsQueryable();

            if (!string.IsNullOrEmpty(parametros.buscar))
            {
                consulta = consulta.Where(p => p.periodo.Contains(parametros.buscar));
            }

            return await consulta.ToListAsync();
        }

        [HttpGet("{idperiodo}")]
        public async Task<ActionResult<Periodo>> GetPeriodo(int idperiodo)
        {
            var periodo = await _context.Periodos.FindAsync(idperiodo);

            if (periodo == null)
            {
                return NotFound();
            }

            return periodo;
        }

        [HttpPost]
        public async Task<ActionResult<Periodo>> PostPeriodo(Periodo periodo)
        {
            _context.Periodos.Add(periodo);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetPeriodo), new { idperiodo = periodo.idPeriodo }, periodo);
        }

        [HttpPut("{idperiodo}")]
        public async Task<IActionResult> PutPeriodo(int idperiodo, Periodo periodo)
        {
            if (idperiodo != periodo.idPeriodo)
            {
                return BadRequest();
            }

            _context.Entry(periodo).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!PeriodoExists(idperiodo))
                {
                    return NotFound();
                }
                throw;
            }

            return NoContent();
        }

        [HttpDelete("{idperiodo}")]
        public async Task<IActionResult> DeletePeriodo(int idperiodo)
        {
            var periodo = await _context.Periodos.FindAsync(idperiodo);
            if (periodo == null)
            {
                return NotFound();
            }

            _context.Periodos.Remove(periodo);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool PeriodoExists(int idperiodo)
        {
            return _context.Periodos.Any(e => e.idPeriodo == idperiodo);
        }
    }
}
