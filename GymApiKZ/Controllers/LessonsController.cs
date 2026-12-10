using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using GymApiKZ.Models;
using GymApiKZ.Models.DTOs;
using Microsoft.EntityFrameworkCore;

namespace GymApiKZ.Controllers;

[Route("lessons")]
[ApiController]
public class LessonsController : ControllerBase
{
    private readonly GymdbContext _context;

    public LessonsController(GymdbContext context)
    {
        _context = context;
    }

    [HttpPost("newLesson")]
    public async Task<ActionResult> NewLesson(NewLessonDto dto)
    {
        try
        {
            var lesson = new Lesson
            {
                Id = Guid.NewGuid(),
                Name = dto.Name,
                Trainer = dto.Trainer,
                DurationMinutes = dto.DurationMinutes,
                Level = dto.Level,
                RegTime = DateTime.Now
            };

            await _context.Lessons.AddAsync(lesson);
            await _context.SaveChangesAsync();

            return StatusCode(201, new { message = "Felveve", result = lesson });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message, result = (object?)null });
        }
    }

    [HttpGet("allLesson")]
    public async Task<ActionResult> AllLesson()
    {
        try
        {
            var lessons = await _context.Lessons.ToListAsync();

            if (lessons.Count == 0)
            {
                return NotFound(new { message = "Nincsen ora", result = lessons });
            }

            return Ok(new { message = "Sikeres lekerkedetes", result = lessons });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message, result = (object?)null });
        }
    }

    [HttpGet("byId")]
    public async Task<ActionResult> ById(Guid id)
    {
        try
        {
            var lesson = await _context.Lessons.FirstOrDefaultAsync(lesson => lesson.Id == id);

            if (lesson == null)
            {
                return NotFound(new { message = "Nincs ilyen ora", result = lesson });
            }

            return Ok(new { message = "Sikeres lekerdezes.", result = lesson });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message, result = (object?)null });
        }
    }

    [HttpPut("update")]
    public async Task<ActionResult> Update(Guid id, UpdateLessonDto dto)
    {
        try
        {
            var lesson = await _context.Lessons.FirstOrDefaultAsync(lesson => lesson.Id == id);

            if (lesson == null)
            {
                return NotFound(new { message = "Nincs iylen  ora", result = lesson });
            }

            lesson.Name = dto.Name;
            lesson.Trainer = dto.Trainer;
            lesson.DurationMinutes = dto.DurationMinutes;
            lesson.Level = dto.Level;

            await _context.SaveChangesAsync();

            return Ok(new { message = "Sikeres modositas", result = lesson });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message, result = (object?)null });
        }
    }

    [HttpDelete("deleteLesson")]
    public async Task<ActionResult> DeleteLesson(Guid id)
    {
        try
        {
            var lesson = await _context.Lessons.FirstOrDefaultAsync(lesson => lesson.Id == id);

            if (lesson == null)
            {
                return NotFound(new { message = "Nincs ilyen ora", result = lesson });
            }   

            _context.Lessons.Remove(lesson);
            await _context.SaveChangesAsync();

            return Ok(new { message = "Sikeres torles.", result = lesson });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message, result = (object?)null });
        }
    }
}