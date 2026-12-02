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
module org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventUtil;

import jall;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent;
static import org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventHandler;

class GeographicMapCellPositionEventUtil : JObjectBase
{
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias GeographicMapCellPositionTracking = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking.GeographicMapCellPositionTracking;
    alias GeographicMapCellPositionEvent = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent.GeographicMapCellPositionEvent;
    alias GeographicMapCellPositionEventHandler = org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEventHandler.GeographicMapCellPositionEventHandler;
    private GeographicMapCellPositionEvent geographicMapCellPositionEvent;
    private GeographicMapCellPositionEventHandler geographicMapCellPositionEventHandler;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionEventUtil()
{
    this.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance();
}
    

    this(JObject anyType)
    {
        this.jfields_GeographicMapCellPositionEventUtil();
        this.geographicMapCellPositionEvent = new GeographicMapCellPositionEvent(anyType, CellPositionFactory.getInstance().NONE);
    }
    

    void update(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
    {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireEvent(this.geographicMapCellPositionEvent);
    }
    

    void remove(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
    {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireRemoveEvent(this.geographicMapCellPositionEvent);
    }
}

