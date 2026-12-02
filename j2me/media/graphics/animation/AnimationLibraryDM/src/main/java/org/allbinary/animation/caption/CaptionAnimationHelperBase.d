/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_caption_CaptionAnimationHelperBase;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_color_BasicColor;

class CaptionAnimationHelperBase : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private static __gshared CaptionAnimationHelperBase jcell_INSTANCE;
    static ref CaptionAnimationHelperBase INSTANCE() { jclinit(); return jcell_INSTANCE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_INSTANCE = new CaptionAnimationHelperBase();
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    

    bool isShowing()
    {
        return false;
    }
    

    void tick()
    {
    }
    

    void update(string message, BasicColor basicColor)
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
    }
}

