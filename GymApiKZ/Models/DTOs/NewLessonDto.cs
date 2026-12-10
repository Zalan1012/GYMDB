namespace GymApiKZ.Models.DTOs
{
    public class NewLessonDto
    {
        public string ?  Name { get; set; }
        public int DurationMinutes { get; set; }
        public int Level { get; set; }
        public string ? Trainer { get; set; }
    }
}
