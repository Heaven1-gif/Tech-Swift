using System;
using System.Collections.Generic;

namespace TechSwift.Core
{
    public sealed class MemeProcessor
    {
        private static readonly IReadOnlyList<string> Messages = new List<string>
        {
            "System feels nostalgic.",
            "Error 98: Too much future detected.",
            "This operation succeeded emotionally.",
            "Your computer remembers floppy disks.",
            "Task completed, meaning unclear.",
            "Everything works. Probably."
        };

        private readonly Random _random = new();

        public string GetRandomMessage()
        {
            var index = _random.Next(Messages.Count);
            return Messages[index];
        }

        public string GetMessageForStatus(SystemStatus status)
        {
            return status switch
            {
                SystemStatus.Ready => "System ready for user interaction.",
                SystemStatus.Busy => "System is thinking very hard.",
                SystemStatus.Confused => "System does not understand itself.",
                SystemStatus.VintageOk => "System operates in classic mode.",
                SystemStatus.Error => "Unexpected retro failure.",
                _ => "Unknown system emotion."
            };
        }
    }
}
