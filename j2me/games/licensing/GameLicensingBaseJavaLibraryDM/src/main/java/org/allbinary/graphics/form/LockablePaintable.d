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
module org_allbinary_graphics_form_LockablePaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_logic_system_security_licensing_LockedResources;
static import org_allbinary_logic_system_security_licensing_LockedUtil;
static import org_allbinary_graphics_form_ItemPaintable;

class LockablePaintable : org_allbinary_graphics_form_ItemPaintable.ItemPaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias LockedResources = org_allbinary_logic_system_security_licensing_LockedResources.LockedResources;
    alias LockedUtil = org_allbinary_logic_system_security_licensing_LockedUtil.LockedUtil;
    alias ItemPaintable = org_allbinary_graphics_form_ItemPaintable.ItemPaintable;
    private Animation animation;
    private int lockedIndex;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LockablePaintable()
{
    this.animation = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance(0);
}
    static if (__traits(hasMember, org_allbinary_graphics_form_ItemPaintable.ItemPaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_form_ItemPaintable.ItemPaintable, "paint").length > 0) alias paint = org_allbinary_graphics_form_ItemPaintable.ItemPaintable.paint;
    

    this(int lockedIndex)
    {
        this.jfields_LockablePaintable();
        this.lockedIndex = lockedIndex;
    }
    

    override void paint(Graphics graphics, int currentIndex, int x, int y)
    {
        if (LockedUtil.getInstance().isLocked() && currentIndex >= this.getLockedIndex()) {
            this.getAnimation().paintXY(graphics, x, y);
        }
    }
    

    int getLockedIndex()
    {
        return this.lockedIndex;
    }
    

    Animation getAnimation()
    {
        return this.animation;
    }
}

