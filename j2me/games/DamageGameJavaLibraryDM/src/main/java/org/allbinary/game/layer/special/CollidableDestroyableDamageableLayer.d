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
module org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_collision_CollidableNeverCollideBehaviorFactory;
static import org_allbinary_game_combat_damage_DamageableInterface;
static import org_allbinary_game_combat_destroy_DestroyableInterface;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickupBehavior;
static import org_allbinary_game_layer_pickup_PickupCompositeInterface;
static import org_allbinary_game_part_PartInterface;
static import org_allbinary_game_part_PartInterfaceUtil;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_special_SpecialGameInputInterface;

class CollidableDestroyableDamageableLayer : org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface, org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface, org_allbinary_game_layer_pickup_PickupCompositeInterface.PickupCompositeInterface, org_allbinary_game_layer_special_SpecialGameInputInterface.SpecialGameInputInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CollidableNeverCollideBehaviorFactory = org_allbinary_game_collision_CollidableNeverCollideBehaviorFactory.CollidableNeverCollideBehaviorFactory;
    alias DamageableInterface = org_allbinary_game_combat_damage_DamageableInterface.DamageableInterface;
    alias DestroyableInterface = org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickupBehavior = org_allbinary_game_layer_pickup_PickupBehavior.PickupBehavior;
    alias PickupCompositeInterface = org_allbinary_game_layer_pickup_PickupCompositeInterface.PickupCompositeInterface;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    alias PartInterfaceUtil = org_allbinary_game_part_PartInterfaceUtil.PartInterfaceUtil;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias SpecialGameInputInterface = org_allbinary_game_layer_special_SpecialGameInputInterface.SpecialGameInputInterface;
    private Group[] groupInterface;
    private bool readyForExplosion;
    private int initWidth;
    private int initHeight;
    private int initX;
    private int initY;
    private int initZ;
    PartInterface[] partInterfaceArrayP;
    private PickupBehavior pickupBehavior;
    AllBinaryGameLayerManager allBinaryGameLayerManagerP;
    bool isDraggable = false;
    bool isDragged = false;
    bool isDropped = false;
    private static __gshared JObject jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
    private static ref JObject NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER() { jclinit(); return jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER; }
    enum string READYFOREXPLOSION = "ReadyForExplosion: ";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableDestroyableDamageableLayer()
{
    this.partInterfaceArrayP = PartInterfaceUtil.getZeroArray();
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "getNullInstance") && __traits(getOverloads, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "getNullInstance").length > 0) alias getNullInstance = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer.getNullInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "getGroupInterface") && __traits(getOverloads, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "getGroupInterface").length > 0) alias getGroupInterface = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer.getGroupInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "toStringAppend") && __traits(getOverloads, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "toStringAppend").length > 0) alias toStringAppend = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer.toStringAppend;
    static if (__traits(hasMember, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "toString") && __traits(getOverloads, org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer, "toString").length > 0) alias toString = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer.toString;
    

    static CollidableDestroyableDamageableLayer getNullInstance()
    {
        if (CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER is NullUtil.getInstance().NULL_OBJECT) {
            CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = new CollidableDestroyableDamageableLayer(BasicGroupFactory.getInstance().NONE_ARRAY, StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION);
        }
        return jcast!(CollidableDestroyableDamageableLayer)(CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER);
    }
    

    this(Group[] groupInterface, string name, Rectangle layerInfo, ViewPositionBase viewPosition)
    {
        super(name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory.getInstance());
        this.jfields_CollidableDestroyableDamageableLayer();
        this.initWidth = layerInfo.getWidth();
        this.initHeight = layerInfo.getHeight();
        this.groupInterface = groupInterface;
        this.pickupBehavior = PickupBehavior.getNullInstance();
    }
    

    void initPosition()
    {
        this.setPosition(this.initX, this.initY, this.initZ);
    }
    

    void initPositionXYZ(int x, int y, int z)
    {
        this.initX = x;
        this.initY = y;
        this.initZ = z;
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
    }
    

    void damage(int damage, int damageType)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    int getDamage(int damageType)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    bool isDestroyed()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    override Group[] getGroupInterface()
    {
        return this.groupInterface;
    }
    

    void setGroupInterface(Group[] teamInterface)
    {
        this.groupInterface = teamInterface;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        if (this.allBinaryGameLayerManagerP is null) {
            throw jthrowable(new JRuntimeException());
        }
    }
    

    final bool isReadyForExplosion()
    {
        return this.readyForExplosion;
    }
    

    final void setReadyForExplosion(bool isReadyForExplosion)
    {
        this.readyForExplosion = isReadyForExplosion;
    }
    

    int getInitWidth()
    {
        return this.initWidth;
    }
    

    int getInitHeight()
    {
        return this.initHeight;
    }
    

    int getInitX()
    {
        return this.initX;
    }
    

    int getInitY()
    {
        return this.initY;
    }
    

    void up()
    {
    }
    

    void down()
    {
    }
    

    void right()
    {
    }
    

    void left()
    {
    }
    

    void strafeLeft()
    {
    }
    

    void strafeRight()
    {
    }
    

    void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void upAnalog(int yAnalogValue)
    {
    }
    

    void downAnalog(int yAnalogValue)
    {
    }
    

    void rightAnalog(int xAnalogValue)
    {
    }
    

    void leftAnalog(int xAnalogValue)
    {
    }
    

    void rightTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int xAnalogValue)
    {
    }
    

    void leftTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int xAnalogValue)
    {
    }
    

    void onDestroyed(DestroyedEvent destroyedEvent)
    {
    }
    

    PickupBehavior getPickupBehavior()
    {
        return this.pickupBehavior;
    }
    

    void setPickupBehavior(PickupBehavior pickupBehavior)
    {
        this.pickupBehavior = pickupBehavior;
    }
    

    void addPart(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface)
    {
    }
    

    void setPartInterfaceArray(PartInterface[] partInterfaceArray)
    {
        this.partInterfaceArrayP = partInterfaceArray;
    }
    

    PartInterface[] getPartInterfaceArray()
    {
        return this.partInterfaceArrayP;
    }
    

    override void toStringAppend(StringMaker stringBuffer)
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        super.toStringAppend(stringBuffer);
        stringBuffer.append(commonSeps.NEW_LINE);
        Group[] groupInterfaceArray = this.getGroupInterface();
        int size = cast(int) groupInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            stringBuffer.append(jstr(groupInterfaceArray[index]));
            stringBuffer.append(commonSeps.COMMA);
        }
        PickupBehavior pickupBehavior = this.getPickupBehavior();
        if (pickupBehavior !is null) {
            stringBuffer.append(commonSeps.NEW_LINE);
            stringBuffer.append(jstr(pickupBehavior));
        }
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(CollidableDestroyableDamageableLayer.READYFOREXPLOSION);
        stringBuffer.appendboolean(this.readyForExplosion);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.commonStrings.INIT);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.initZ);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return jstr(stringBuffer);
    }
}

