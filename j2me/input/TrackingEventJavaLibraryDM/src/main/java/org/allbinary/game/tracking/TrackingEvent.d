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
module org_allbinary_game_tracking_TrackingEvent;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_tracking_TrackingEventHandler;

class TrackingEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    private AllBinaryLayer layerInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TrackingEvent()
{
    this.layerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    

    this(JObject allBinaryLayerInterface)
    {
        super(allBinaryLayerInterface);
        this.jfields_TrackingEvent();
        if (allBinaryLayerInterface !is TrackingEventHandler.getInstance()) {
            this.setLayerInterface(jcast!(AllBinaryLayer)(allBinaryLayerInterface));
        }
    }
    

    void init_(JObject anyType)
    {
        this.setSource(anyType);
    }
    

    AllBinaryLayer getLayerInterface()
    {
        return this.layerInterface;
    }
    

    private void setLayerInterface(AllBinaryLayer layerInterface)
    {
        this.layerInterface = layerInterface;
    }
    

    void setLayerInterfaceForCircularStaticPool(AllBinaryLayer layerInterface)
    {
        this.layerInterface = layerInterface;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("TrackingEvent: \n");
        stringBuffer.append("LayerInterface: ");
        stringBuffer.append(jstr(this.layerInterface));
        return jstr(stringBuffer);
    }
}

