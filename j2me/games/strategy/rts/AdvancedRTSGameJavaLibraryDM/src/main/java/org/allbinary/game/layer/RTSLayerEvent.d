/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_RTSLayerEvent;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class RTSLayerEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private PathFindingLayerInterface rtsLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerEvent()
{
    this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
}
    

    this(PathFindingLayerInterface rtsLayer)
    {
        super(rtsLayer);
        this.jfields_RTSLayerEvent();
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("RTSLayerEvent: \n");
        stringBuffer.append("RTSLayer: ");
        stringBuffer.append(jstr(this.getRtsLayer()));
        return jstr(stringBuffer);
    }
    

    PathFindingLayerInterface getRtsLayer()
    {
        return this.rtsLayer;
    }
    

    void setRtsLayer(PathFindingLayerInterface rtsLayer)
    {
        this.rtsLayer = rtsLayer;
    }
}

