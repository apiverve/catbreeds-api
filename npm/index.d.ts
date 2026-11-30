declare module '@apiverve/catbreeds' {
  export interface catbreedsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface catbreedsResponse {
    status: string;
    error: string | null;
    data: CatBreedsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CatBreedsData {
      query:        null | string;
      totalMatches: number | null;
      count:        number | null;
      breeds:       Breed[];
  }
  
  interface Breed {
      name:           null | string;
      alternateNames: (null | string)[];
      origin:         (null | string)[];
      registryStatus: null | string;
      size:           null | string;
      coat:           null | string;
      wildAncestors:  any[];
      developedFrom:  any[];
      weight:         Weight;
      lifeSpan:       LifeSpan;
      traits:         (null | string)[];
      energyLevel:    number | null;
      groomingNeeds:  number | null;
      sheddingLevel:  number | null;
      vocalLevel:     number | null;
      affectionLevel: number | null;
      hypoallergenic: boolean | null;
      description:    null | string;
      wikidataID:     null | string;
  }
  
  interface LifeSpan {
      lowerYears: number | null;
      upperYears: number | null;
  }
  
  interface Weight {
      lowerLbs: number | null;
      upperLbs: number | null;
  }

  export default class catbreedsWrapper {
    constructor(options: catbreedsOptions);

    execute(callback: (error: any, data: catbreedsResponse | null) => void): Promise<catbreedsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: catbreedsResponse | null) => void): Promise<catbreedsResponse>;
    execute(query?: Record<string, any>): Promise<catbreedsResponse>;
  }
}
