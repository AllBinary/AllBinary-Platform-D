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
module org_allbinary_layer_event_LayerManagerEvent;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class LayerManagerEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    private AllBinaryLayer layerInterface;
    private string crud;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerManagerEvent()
{
    this.layerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    

    this(LayerManager layerManager, string crud)
    {
        super(layerManager);
        this.jfields_LayerManagerEvent();
        this.crud = crud;
    }
    

    AllBinaryLayer getLayerInterface()
    {
        return this.layerInterface;
    }
    

    void setLayerInterface(AllBinaryLayer layerInterface)
    {
        this.layerInterface = layerInterface;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("LayerManagerEvent: \n");
        stringBuffer.append("LayerInterface: ");
        stringBuffer.append(jstr(this.getLayerInterface()));
        stringBuffer.append("\nCRUD: ");
        stringBuffer.append(this.crud);
        return jstr(stringBuffer);
    }
}

