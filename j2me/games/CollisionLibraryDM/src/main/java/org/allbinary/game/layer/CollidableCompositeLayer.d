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
module org_allbinary_game_layer_CollidableCompositeLayer;

import jall;
static import org_allbinary_ai_ArtificialIntelligence;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_collision_CollidableBaseBehavior;
static import org_allbinary_game_collision_CollidableBaseBehaviorFactory;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_collision_CollidableNeverCollideBehaviorFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_layer_AllBinaryGameLayer;

class CollidableCompositeLayer : org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface
{
    alias ArtificialIntelligence = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence;
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias CollidableBaseBehavior = org_allbinary_game_collision_CollidableBaseBehavior.CollidableBaseBehavior;
    alias CollidableBaseBehaviorFactory = org_allbinary_game_collision_CollidableBaseBehaviorFactory.CollidableBaseBehaviorFactory;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollidableNeverCollideBehaviorFactory = org_allbinary_game_collision_CollidableNeverCollideBehaviorFactory.CollidableNeverCollideBehaviorFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    private CollidableBaseBehavior collidableInferface;
    private static __gshared JObject jcell_NULL_COLLIDABLE_COMPOSITE_LAYER;
    private static ref JObject NULL_COLLIDABLE_COMPOSITE_LAYER() { jclinit(); return jcell_NULL_COLLIDABLE_COMPOSITE_LAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableCompositeLayer()
{
    this.collidableInferface = CollidableNeverCollideBehaviorFactory.getInstance().createBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "implmentsCollidableInterface") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "implmentsCollidableInterface").length > 0) alias implmentsCollidableInterface = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.implmentsCollidableInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "toStringAppend") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "toStringAppend").length > 0) alias toStringAppend = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.toStringAppend;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "toString") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "toString").length > 0) alias toString = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.toString;
    

    static CollidableCompositeLayer getNullInstance()
    {
        if (CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER is NullUtil.getInstance().NULL_OBJECT) {
            CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = new CollidableCompositeLayer(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance());
        }
        return jcast!(CollidableCompositeLayer)(CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER);
    }
    

    this(string name, Rectangle layerInfo, ViewPositionBase viewPosition, CollidableBaseBehaviorFactory collidableBaseBehaviorFactory)
    {
        super(name, layerInfo, viewPosition);
        this.jfields_CollidableCompositeLayer();
        if (collidableBaseBehaviorFactory !is CollidableNeverCollideBehaviorFactory.getInstance()) {
            this.setCollidableInferface(collidableBaseBehaviorFactory.createBehavior());
        }
    }
    

    ArtificialIntelligenceInterface getArtificialIntelligenceInterface()
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return ArtificialIntelligence.getInstance();
    }
    

    CollidableBaseBehavior getCollidableInferface()
    {
        return this.collidableInferface;
    }
    

    void setCollidableInferface(CollidableBaseBehavior collidableInferface)
    {
        this.collidableInferface = collidableInferface;
    }
    

    override bool implmentsCollidableInterface()
    {
        return true;
    }
    

    override void toStringAppend(StringMaker stringBuffer)
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        super.toStringAppend(stringBuffer);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(jstr(this.getCollidableInferface()));
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return jstr(stringBuffer);
    }
}

