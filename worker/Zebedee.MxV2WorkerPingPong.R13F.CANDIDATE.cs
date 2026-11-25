// MX-V2 R13F WORKER PROTOCOL SOURCE CANDIDATE.
// WINDOWS CI PROTOCOL 4/4 PASS; UNSIGNED, NOT ADMITTED.
// Must be compiled as the EXE named in a signed R13D release manifest.
using System;
using System.IO;
using System.Text;

namespace Zebedee.MxV2.Worker
{
    internal static class WorkerPingPong
    {
        private static int Main(string[] args)
        {
            if (args == null || args.Length != 1 ||
                args[0] != "--mx-worker-stdio-r13") return 64;
            try
            {
                using (Stream input = Console.OpenStandardInput())
                using (Stream output = Console.OpenStandardOutput())
                {
                    string line = ReadAsciiLine(input, 96);
                    const string prefix = "MXV2_R13F_PING ";
                    if (!line.StartsWith(prefix, StringComparison.Ordinal)) return 65;
                    string nonce = line.Substring(prefix.Length);
                    if (!IsUpperHexNonce(nonce)) return 66;
                    byte[] result = Encoding.ASCII.GetBytes(
                        "MXV2_R13F_PONG " + nonce + "\n");
                    output.Write(result, 0, result.Length);
                    output.Flush();
                    return 0;
                }
            }
            catch
            {
                return 67;
            }
        }

        private static string ReadAsciiLine(Stream stream, int maxChars)
        {
            var line = new StringBuilder();
            while (true)
            {
                int value = stream.ReadByte();
                if (value < 0) throw new EndOfStreamException();
                if (value == 10) return line.ToString();
                if (value < 32 || value > 126 || line.Length >= maxChars)
                    throw new InvalidDataException("REQUEST_LIMIT_OR_ENCODING");
                line.Append((char)value);
            }
        }

        private static bool IsUpperHexNonce(string text)
        {
            if (text == null || text.Length != 64) return false;
            foreach (char c in text)
            {
                if (!((c >= '0' && c <= '9') ||
                      (c >= 'A' && c <= 'F'))) return false;
            }
            return true;
        }
    }
}
