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
module org_allbinary_game_collision_CollidableBaseBehavior;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_collision_CollidableInterface;
static import org_allbinary_game_collision_LayerCollisionUtil;
static import org_allbinary_game_collision_CollidableInterfaceCompositeInterface;
static import org_allbinary_game_collision_CollisionTypeFactory;
static import org_allbinary_game_collision_CollisionType;

class CollidableBaseBehavior : JObjectBase, org_allbinary_game_collision_CollidableInterface.CollidableInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CollidableInterface = org_allbinary_game_collision_CollidableInterface.CollidableInterface;
    alias LayerCollisionUtil = org_allbinary_game_collision_LayerCollisionUtil.LayerCollisionUtil;
    alias CollidableInterfaceCompositeInterface = org_allbinary_game_collision_CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface;
    alias CollisionTypeFactory = org_allbinary_game_collision_CollisionTypeFactory.CollisionTypeFactory;
    alias CollisionType = org_allbinary_game_collision_CollisionType.CollisionType;
    LogUtil logUtil;
    CommonStrings commonStrings;
    LayerCollisionUtil layerCollisionUtil;
    private bool collidable = true;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CollidableBaseBehavior()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.layerCollisionUtil = LayerCollisionUtil.getInstance();
}
    

    this(bool collidable)
    {
        this.jfields_CollidableBaseBehavior();
        this.collidable = collidable;
    }
    

    void update()
    {
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    void setCollidable(bool collidable)
    {
        this.collidable = collidable;
    }
    

    bool isCollidable(CollidableCompositeLayer ownerLayer)
    {
        return this.collidable;
    }
    

    void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
    {
        throw jthrowable(new JException(jstr(new StringMaker().append(this.commonStrings.NOT_IMPLEMENTED).append(CommonLabels.getInstance().COLON_SEP).append(jclassName(this)))));
    }
    

    bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
    {
        return this.layerCollisionUtil.isCollision(ownerLayer, collisionLayer);
    }
    

    bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        return this.layerCollisionUtil.isCollision(ownerLayer, jcast!(AllBinaryLayer)(collidableInterfaceCompositeInterface));
    }
    

    void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void paint(CollidableCompositeLayer ownerLayer, Graphics graphics)
    {
    }
    

    CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
    {
        return CollisionTypeFactory.getInstance().NONE;
    }
}

