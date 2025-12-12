using System;
using System.Threading;

namespace TechSwift.Core
{
    public sealed class PseudoSystem
    {
        private readonly Core1997 _core;
        private readonly MemeProcessor _memeProcessor;

        public PseudoSystem(Core1997 core, MemeProcessor memeProcessor)
        {
            _core = core ?? throw new ArgumentNullException(nameof(core));
            _memeProcessor = memeProcessor ?? throw new ArgumentNullException(nameof(memeProcessor));
        }

        public SystemSnapshot Boot(int memoryMb)
        {
            Thread.Sleep(300); 

            var initStatus = _core.Initialize();
            var checkStatus = _core.PerformCheck(memoryMb);

            return new SystemSnapshot
            {
                SystemName = _core.SystemName,
                Version = _core.CoreVersion.ToString(),
                Status = checkStatus,
                Message = _memeProcessor.GetMessageForStatus(checkStatus),
                RandomNote = _memeProcessor.GetRandomMessage(),
                Timestamp = DateTime.UtcNow
            };
        }
    }

    public sealed class SystemSnapshot
    {
        public string SystemName { get; init; }
        public string Version { get; init; }
        public SystemStatus Status { get; init; }
        public string Message { get; init; }
        public string RandomNote { get; init; }
        public DateTime Timestamp { get; init; }
    }
}
