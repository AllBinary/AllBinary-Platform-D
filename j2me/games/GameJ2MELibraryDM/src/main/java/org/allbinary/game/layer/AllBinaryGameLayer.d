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
module org_allbinary_game_layer_AllBinaryGameLayer;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_view_event_ViewPositionEvent;
static import org_allbinary_view_event_ViewPositionEventListenerInterface;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_game_layer_SWTBlackPaintable;
static import org_allbinary_game_layer_GameLayerUtil;

class AllBinaryGameLayer : org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, org_allbinary_view_event_ViewPositionEventListenerInterface.ViewPositionEventListenerInterface, org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias ViewPositionEvent = org_allbinary_view_event_ViewPositionEvent.ViewPositionEvent;
    alias ViewPositionEventListenerInterface = org_allbinary_view_event_ViewPositionEventListenerInterface.ViewPositionEventListenerInterface;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias SWTBlackPaintable = org_allbinary_game_layer_SWTBlackPaintable.SWTBlackPaintable;
    alias GameLayerUtil = org_allbinary_game_layer_GameLayerUtil.GameLayerUtil;
    CommonStrings commonStrings;
    BasicColorSetUtil basicSetColorUtil;
    BasicColor RED;
    private Paintable paintable;
    private BasicArrayList gameKeyEventList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryGameLayer()
{
    this.commonStrings = CommonStrings.getInstance();
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.RED = BasicColorFactory.getInstance().RED;
    this.paintable = createPaintable();
    this.gameKeyEventList = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "move") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "move").length > 0) alias move = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.move;
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "onChangeEvent") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "onChangeEvent").length > 0) alias onChangeEvent = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.onChangeEvent;
    

    static Paintable createPaintable()
    {
        if (SWTUtil.isSWT) {
            return new SWTBlackPaintable();
        }
        return NullPaintable.getInstance();
    }
    

    this(string name, Rectangle layerInfo, ViewPositionBase viewPosition)
    {
        super(name, layerInfo, viewPosition);
        this.jfields_AllBinaryGameLayer();
    }
    

    void set(GL gl)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void move()
    {
    }
    

    BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }
    

    void processInput(AllBinaryLayerManager allBinaryLayerManager)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onViewPositionChangeEvent()
    {
        this.onChangeEvent(this.viewPositionEvent);
    }
    

    override void onChangeEvent(ViewPositionEvent layerManagerEvent)
    {
        if (GameLayerUtil.isOnScreen(this)) {
            this.setVisible(true);
        } else {
            this.setVisible(false);
        }
    }
    

    void paintFirst(Graphics graphics)
    {
        this.paintable.paint(graphics);
    }
    

    void paintDebug(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.basicSetColorUtil.setBasicColorP(graphics, this.RED);
        graphics.drawRect(viewX, viewY, this.getWidth(), this.getHeight());
    }
    

    void setWidth(int width)
    {
        super.setLayerWidth(width);
        this.setHalfWidth(width >> 1);
    }
    

    void setHeight(int height)
    {
        super.setLayerHeight(height);
        this.setHalfHeight(height >> 1);
    }
}

