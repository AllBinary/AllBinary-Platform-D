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
module org_allbinary_game_displayable_canvas_PreGameLockablePaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_image_GameFeatureImageCacheFactory;
static import org_allbinary_logic_system_security_licensing_LockedResources;
static import org_allbinary_logic_system_security_licensing_LockedUtil;
static import org_allbinary_graphics_form_LockablePaintable;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;

class PreGameLockablePaintable : org_allbinary_graphics_form_LockablePaintable.LockablePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    alias LockedResources = org_allbinary_logic_system_security_licensing_LockedResources.LockedResources;
    alias LockedUtil = org_allbinary_logic_system_security_licensing_LockedUtil.LockedUtil;
    alias LockablePaintable = org_allbinary_graphics_form_LockablePaintable.LockablePaintable;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    private int halfWidth;
    private ScrollCurrentSelectionForm paintableForm;
    static if (__traits(hasMember, org_allbinary_graphics_form_LockablePaintable.LockablePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_form_LockablePaintable.LockablePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_form_LockablePaintable.LockablePaintable.paint;
    

    this(ScrollCurrentSelectionForm paintableForm, int lockedIndex)
    {
        super(lockedIndex);
        this.paintableForm = paintableForm;
        this.halfWidth = GameFeatureImageCacheFactory.getInstance().getWithKey(jbox(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE)).getWidth() / 2;
    }
    

    override void paint(Graphics graphics, int currentIndex, int x, int y)
    {
        if (LockedUtil.getInstance().isLocked() && this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex()) {
            this.getAnimation().paintXY(graphics, this.getPaintableForm().getDx() - this.halfWidth, this.getPaintableForm().getDy() + 34);
        }
    }
    

    ScrollCurrentSelectionForm getPaintableForm()
    {
        return this.paintableForm;
    }
}

