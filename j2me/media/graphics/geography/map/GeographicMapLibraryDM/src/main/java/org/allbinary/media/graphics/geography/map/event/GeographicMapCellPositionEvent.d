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
module org_allbinary_media_graphics_geography_map_event_GeographicMapCellPositionEvent;

import jall;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

class GeographicMapCellPositionEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    private CellPosition geographicMapCellPosition;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionEvent()
{
    this.geographicMapCellPosition = CellPositionFactory.getInstance().NONE;
}
    

    this(JObject anyType, CellPosition geographicMapCellPosition)
    {
        super(anyType);
        this.jfields_GeographicMapCellPositionEvent();
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    void init_(JObject anyType)
    {
        this.setSource(anyType);
    }
    

    void setGeographicMapCellPosition(GeographicMapCellPosition geographicMapCellPosition)
    {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    GeographicMapCellPosition getGeographicMapCellPosition()
    {
        return jcast!(GeographicMapCellPosition)(this.geographicMapCellPosition);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("CellPositionEvent: ");
        stringBuffer.append("\nGeographicMapCellPosition: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getGeographicMapCellPosition()));
        return jstr(stringBuffer);
    }
}

