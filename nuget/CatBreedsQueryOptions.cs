using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CatBreeds
{
    /// <summary>
    /// Query options for the Cat Breeds API
    /// </summary>
    public class CatBreedsQueryOptions
    {
        /// <summary>
        /// Breed name, alternate name or partial name, e.g. maine coon, sphynx or rex. Use name or at least one filter
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// Another spelling of name, as Dog Breeds uses it; ignored when name is given
        /// </summary>
        [JsonProperty("breed")]
        public string Breed { get; set; }

        /// <summary>
        /// Country of origin, e.g. Thailand, United Kingdom, USA
        /// </summary>
        [JsonProperty("origin")]
        public string Origin { get; set; }

        /// <summary>
        /// Body size
        /// </summary>
        [JsonProperty("size")]
        public string Size { get; set; }

        /// <summary>
        /// Coat type
        /// </summary>
        [JsonProperty("coat")]
        public string Coat { get; set; }

        /// <summary>
        /// true for breeds commonly described as lower-allergen, false for the rest
        /// </summary>
        [JsonProperty("hypoallergenic")]
        public bool? Hypoallergenic { get; set; }
    }
}
