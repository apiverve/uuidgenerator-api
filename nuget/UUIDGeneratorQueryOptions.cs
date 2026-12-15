using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.UUIDGenerator
{
    /// <summary>
    /// Query options for the UUID Generator API
    /// </summary>
    public class UUIDGeneratorQueryOptions
    {
        /// <summary>
        /// Number of UUIDs to generate
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }

        /// <summary>
        /// UUID version: 4 (random, the default) or 7 (RFC 9562, Unix-millisecond timestamp first so IDs sort by creation time)
        /// </summary>
        [JsonProperty("version")]
        public int? Version { get; set; }

        /// <summary>
        /// Output format
        /// </summary>
        [JsonProperty("format")]
        public string Format { get; set; }
    }
}
