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
module org_allbinary_game_combat_damage_AnimationDamageFloaters;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_combat_damage_DamageFloaters;

class AnimationDamageFloaters : org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    LogUtil logUtil;
    private AllBinaryLayer layerInterface;
    private IndexedAnimation[] animationInterfaceArray;
    private CircularIndexUtil circularIndexUtil;
    private int dx;
    private int dy;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnimationDamageFloaters()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "add") && __traits(getOverloads, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "add").length > 0) alias add = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters.add;
    static if (__traits(hasMember, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "paint") && __traits(getOverloads, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "paint").length > 0) alias paint = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters.paint;
    

    this(AllBinaryLayer layerInterface, IndexedAnimation[] animationInterfaceArray, int dx, int dy)
    {
        this.jfields_AnimationDamageFloaters();
        this.animationInterfaceArray = animationInterfaceArray;
        for (int index = cast(int) this.animationInterfaceArray.length - 1; index >= 0; index--) {
            this.animationInterfaceArray[index].setFrame(this.animationInterfaceArray[index].getSize() - 1);
        }
        this.layerInterface = layerInterface;
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.animationInterfaceArray.length);
        this.dx = dx;
        this.dy = dy;
    }
    

    override void add(int damage)
    {
        int i = this.circularIndexUtil.getIndex();
        this.animationInterfaceArray[i].setFrame(0);
        this.circularIndexUtil.next();
    }
    

    override void paint(Graphics graphics)
    {
        try {
            ViewPositionBase viewPosition = this.layerInterface.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            for (int index = 0; index < cast(int) this.animationInterfaceArray.length; index++) {
                IndexedAnimation animationInterface = this.animationInterfaceArray[index];
                if (animationInterface.getFrame() < animationInterface.getAnimationSize() - 1) {
                    int delta = animationInterface.getFrame() * 20;
                    animationInterface.paintXY(graphics, x + this.dx, y - delta + this.dy);
                    animationInterface.nextFrame();
                }
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            CanvasStrings canvasStrings = CanvasStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, canvasStrings.PAINT, e);
        }
    }
}

