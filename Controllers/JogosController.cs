using CopaApi.Models;
using CopaHAS.Data;
using CopaHAS.DTOs;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

[ApiController]
[Route("[controller]")]

public class JogosController : ControllerBase
{
    
    private readonly DataContext _context;

    public JogosController(DataContext context)
    {
        _context = context;
    }

    [HttpGet("{id}")]

    public async Task<IActionResult> GetSingle(int id)
    {
        try
        {
                Jogo jogo = await _context.TB_JOGOS
                    .FirstOrDefaultAsync(eBusca => eBusca.Id == id);

                return Ok(jogo);
        }
        catch (SystemException ex)
        {
            return BadRequest(ex.Message + " - " + ex.InnerException);
        }
    }

    [HttpPost]
    public async Task<IActionResult> Add(Jogo jogo)
    {
        try
        {
            await _context. TB_JOGOS.AddAsync(jogo);
            await _context.SaveChangesAsync();
            return Ok(jogo);
        }
        catch (System.Exception ex)
        {
            return BadRequest(ex.Message + " - " + ex.InnerException);
        }
    }

    [HttpGet("ObterTabela")]
    public async Task<IActionResult> Get()
    {
        try
        {
            var sql = @"--Query aqui
            ";

            var resultado = await _context.Database.SqlQueryRaw<JogoDTO>(sql)
                .ToListAsync();
            
            return Ok(resultado);
        }
        catch(System.Exception ex)
        {
            return BadRequest(ex.Message + " - " + ex.InnerException);
        }
    }


}