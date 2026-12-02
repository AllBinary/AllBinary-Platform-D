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
module org_allbinary_layer_AllBinaryLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_view_event_ViewPositionEvent;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_LayerInterface;

class AllBinaryLayer : org_allbinary_layer_Layer.Layer, org_allbinary_layer_LayerInterface.LayerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias ViewPositionEvent = org_allbinary_view_event_ViewPositionEvent.ViewPositionEvent;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    ViewPositionEvent viewPositionEvent;
    private int halfWidth;
    private int halfHeight;
    private string name;
    private ViewPositionBase viewPosition;
    private static __gshared AllBinaryLayer jcell_NULL_ALLBINARY_LAYER;
    static ref AllBinaryLayer NULL_ALLBINARY_LAYER() { jclinit(); return jcell_NULL_ALLBINARY_LAYER; }
    enum string TYPE = "Type: ";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_LAYER = new AllBinaryLayer(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryLayer()
{
    this.viewPositionEvent = new ViewPositionEvent(this);
    this.viewPosition = ViewPositionBase.NULL_VIEW_POSITION;
}
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "setPosition") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "setPosition").length > 0) alias setPosition = org_allbinary_layer_Layer.Layer.setPosition;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "moveDXYZ") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "moveDXYZ").length > 0) alias moveDXYZ = org_allbinary_layer_Layer.Layer.moveDXYZ;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "getXP") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "getXP").length > 0) alias getXP = org_allbinary_layer_Layer.Layer.getXP;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "getYP") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "getYP").length > 0) alias getYP = org_allbinary_layer_Layer.Layer.getYP;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "getZP") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "getZP").length > 0) alias getZP = org_allbinary_layer_Layer.Layer.getZP;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "getWidth") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "getWidth").length > 0) alias getWidth = org_allbinary_layer_Layer.Layer.getWidth;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "getHeight") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "getHeight").length > 0) alias getHeight = org_allbinary_layer_Layer.Layer.getHeight;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "setVisible") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "setVisible").length > 0) alias setVisible = org_allbinary_layer_Layer.Layer.setVisible;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "isVisible") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "isVisible").length > 0) alias isVisible = org_allbinary_layer_Layer.Layer.isVisible;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "paint") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "paint").length > 0) alias paint = org_allbinary_layer_Layer.Layer.paint;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "toStringAppend") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "toStringAppend").length > 0) alias toStringAppend = org_allbinary_layer_Layer.Layer.toStringAppend;
    

    this(string name, Rectangle rectangle, ViewPositionBase viewPosition)
    {
        super(rectangle.getWidth(), rectangle.getHeight());
        this.jfields_AllBinaryLayer();
        string localName;
        localName = jstr(new StringMaker().append(name).append(CommonSeps.getInstance().COLON).append(Integer.toHexString(TsUtil.getInstance().hashCode(this))));
        this.name = localName;
        GPoint point = rectangle.getPoint();
        this.setPosition(point.getX(), point.getY(), point.getZ());
        this.setHalfWidth((this.getWidth() >> 1));
        this.setHalfHeight((this.getHeight() >> 1));
        this.viewPosition = viewPosition;
        this.viewPosition.setAllbinaryLayer(this);
    }
    

    override void setPosition(int x, int y, int z)
    {
        super.setPosition(x, y, z);
    }
    

    override void moveDXYZ(int dx, int dy, int dz)
    {
        super.moveDXYZ(dx, dy, dz);
    }
    

    override int getXP()
    {
        return super.getXP();
    }
    

    override int getYP()
    {
        return super.getYP();
    }
    

    override int getZP()
    {
        return super.getZP();
    }
    

    override int getWidth()
    {
        return super.getWidth();
    }
    

    override int getHeight()
    {
        return super.getHeight();
    }
    

    override void setVisible(bool visible)
    {
        super.setVisible(visible);
    }
    

    override bool isVisible()
    {
        return super.isVisible();
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
    }
    

    void onChangeEvent(ViewPositionEvent layerManagerEvent)
    {
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    int getX2()
    {
        return this.getXP() + this.getWidth();
    }
    

    int getY2()
    {
        return this.getYP() + this.getHeight();
    }
    

    int getZ2()
    {
        return cast(int) ((cast(long) (this.getZP()) + this.getDepth()));
    }
    

    string getName()
    {
        return this.name;
    }
    

    void setHalfWidth(int halfWidth)
    {
        this.halfWidth = halfWidth;
    }
    

    int getHalfWidth()
    {
        return this.halfWidth;
    }
    

    void setHalfHeight(int halfHeight)
    {
        this.halfHeight = halfHeight;
    }
    

    int getHalfHeight()
    {
        return this.halfHeight;
    }
    

    int getHalfDepth()
    {
        return cast(int) (this.getDepth()) / 2;
    }
    

    ViewPositionBase getViewPosition()
    {
        return this.viewPosition;
    }
    

    void setViewPosition(ViewPositionBase viewPosition)
    {
        this.viewPosition = viewPosition;
    }
    

    Group[] getGroupInterface()
    {
        return BasicGroupFactory.getInstance().NONE_ARRAY;
    }
    

    bool implmentsTickableInterface()
    {
        return false;
    }
    

    bool implmentsGameInputInterface()
    {
        return false;
    }
    

    bool implmentsArtificialIntelligenceCompositeInterface()
    {
        return false;
    }
    

    bool implmentsCollidableInterface()
    {
        return false;
    }
    

    bool implementsThreedInterface()
    {
        return OpenGLFeatureUtil.getInstance().isAnyThreed();
    }
    

    int getType()
    {
        return -1;
    }
    

    int getMultiPlayerType()
    {
        return -1;
    }
    

    override void toStringAppend(StringMaker stringBuffer)
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        stringBuffer.append(this.getName());
        stringBuffer.append(commonSeps.COLON);
        stringBuffer.append(AllBinaryLayer.TYPE);
        stringBuffer.appendint(this.getType());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(this.getXP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.getYP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.getZP());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return jstr(stringBuffer);
    }
}

