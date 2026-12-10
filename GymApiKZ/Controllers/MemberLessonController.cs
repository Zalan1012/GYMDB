using GymApiKZ.Models;
using GymApiKZ.Models.DTOs;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace GymApiKZ.Controllers
{
    [Route("memberlesson")]
    [ApiController]
    public class MemberLessonController : ControllerBase
    {
        private readonly GymdbContext _context;

        public MemberLessonController(GymdbContext context)
        {
            _context = context;
        }

        [HttpGet("allMembersAllLessons")]
        public async Task<IActionResult> AllMembersAllLessons()
        {
            try
            {
                var members = await _context.Members
                    .Include(members => members.Lessons)
                    .ToListAsync();

                return Ok(new { message = "Fasza", result = members });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message, result = (object?)null });
            }
        }


        [HttpGet("memberAndLessons")]
        public async Task<IActionResult> MemberAndLessons([FromQuery] Guid id)
        {
            try
            {
                var member = await _context.Members
                    .Include(member => member.Lessons)
                    .FirstOrDefaultAsync(member => member.Id == id);

                if (member == null)
                    return NotFound(new { message = "Nincs ilyen", result = (object?)null });

                return Ok(new { message = "Siker", result = member });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message, result = (object?)null });
            }
        }


    }
}