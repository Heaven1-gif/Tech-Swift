using System;

namespace TechSwift.Core
{
    public enum SystemStatus
    {
        Ready,
        Busy,
        Confused,
        VintageOk,
        Error
    }

    public sealed class Core1997
    {
        public string SystemName => "Tech-Swift Core 1997";
        public Version CoreVersion => new Version(1, 9, 9, 8);

        public SystemStatus Initialize()
        {
            return SystemStatus.VintageOk;
        }

        public SystemStatus PerformCheck(int memoryMb)
        {
            if (memoryMb < 64)
                return SystemStatus.Confused;

            if (memoryMb < 128)
                return SystemStatus.Busy;

            return SystemStatus.Ready;
        }

        public string GetSignature()
        {
            return "© Tech-Swift Labs, 1997–1999";
        }
    }
}
