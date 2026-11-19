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
module org_allbinary_game_combat_destroy_event_DestroyedEvent;

import jall;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_NullGameCanvas;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_combat_destroy_event_DestroyedEventHandler;

class DestroyedEvent : org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject
{
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias NullGameCanvas = org_allbinary_game_displayable_canvas_NullGameCanvas.NullGameCanvas;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias DestroyedEventHandler = org_allbinary_game_combat_destroy_event_DestroyedEventHandler.DestroyedEventHandler;
    private AllBinaryGameCanvas allBinaryGameCanvas;
    private AllBinaryLayer allBinaryLayerInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DestroyedEvent()
{
    this.allBinaryGameCanvas = NullGameCanvas.getInstance();
    this.allBinaryLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
}
    

    this(AllBinaryGameCanvas combatGameCanvas)
    {
        super(DestroyedEventHandler.getInstance());
        this.jfields_DestroyedEvent();
        this.setAllBinaryGameCanvas(combatGameCanvas);
    }
    

    AllBinaryGameCanvas getAllBinaryGameCanvas()
    {
        return this.allBinaryGameCanvas;
    }
    

    AllBinaryLayer getLayerInterface()
    {
        return this.allBinaryLayerInterface;
    }
    

    private void setAllBinaryGameCanvas(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }
    

    void setLayerInterfaceForCircularStaticPool(AllBinaryLayer allBinaryLayerInterface)
    {
        this.allBinaryLayerInterface = allBinaryLayerInterface;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("DestroyedEvent: \n");
        stringBuffer.append("AllBinaryLayerInterface: ");
        stringBuffer.append(jstr(this.allBinaryLayerInterface));
        stringBuffer.append("\nAllBinaryGameCanvas: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getAllBinaryGameCanvas()));
        return jstr(stringBuffer);
    }
}

