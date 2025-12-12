using System.Text.Json;

namespace TechSwift.Core
{
    public static class Bridge1999
    {
        private static readonly Core1997 Core = new();
        private static readonly MemeProcessor MemeProcessor = new();
        private static readonly PseudoSystem System =
            new(Core, MemeProcessor);

        public static string BootAsJson(int memoryMb)
        {
            var snapshot = System.Boot(memoryMb);

            var options = new JsonSerializerOptions
            {
                WriteIndented = true
            };

            return JsonSerializer.Serialize(snapshot, options);
        }
    }
}
