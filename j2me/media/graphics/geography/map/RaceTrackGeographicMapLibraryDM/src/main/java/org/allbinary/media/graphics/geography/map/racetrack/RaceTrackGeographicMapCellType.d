/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;

class RaceTrackGeographicMapCellType : org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType
{
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    string name;
    private int travelCost;
    

    this(string name, int type, int travelCost, int reset)
    {
        super(type, reset);
        this.name = name;
        this.travelCost = travelCost;
    }
    

    int getTravelCost()
    {
        return this.travelCost;
    }
}

