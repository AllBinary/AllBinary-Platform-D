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
module org_allbinary_media_graphics_geography_pathfinding_GeographicMapCellPathHistoryInfo;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;

class GeographicMapCellPathHistoryInfo : JObjectBase
{
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    private GeographicMapCellPosition previousGeographicMapCellPosition;
    private GeographicMapCellPosition previousOnPathGeographicMapCellPosition;
    private GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition;
    private GeographicMapCellPosition nextOnPathGeographicMapCellPosition;
    private GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPathHistoryInfo()
{
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
}

this()
{
    this.jfields_GeographicMapCellPathHistoryInfo();
}
    

    GeographicMapCellPosition getPreviousGeographicMapCellPosition()
    {
        return this.previousGeographicMapCellPosition;
    }
    

    void setPreviousGeographicMapCellPosition(GeographicMapCellPosition previousGeographicMapCellPosition)
    {
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getPreviousOnPathGeographicMapCellPosition()
    {
        return this.previousOnPathGeographicMapCellPosition;
    }
    

    void setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition previousOnPathGeographicMapCellPosition)
    {
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextUnvisitedOnPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    void setNextUnvisitedOnPathGeographicMapCellPosition(GeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition)
    {
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextOnPathGeographicMapCellPosition()
    {
        return this.nextOnPathGeographicMapCellPosition;
    }
    

    void setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition nextOnPathGeographicMapCellPosition)
    {
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getNextChosenOnPathGeographicMapCellPosition()
    {
        return this.nextChosenOnPathGeographicMapCellPosition;
    }
    

    void setNextChosenOnPathGeographicMapCellPosition(GeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition)
    {
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition;
    }
}

