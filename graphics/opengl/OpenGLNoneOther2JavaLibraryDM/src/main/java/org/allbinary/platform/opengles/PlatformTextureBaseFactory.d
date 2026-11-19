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
module org_allbinary_platform_opengles_PlatformTextureBaseFactory;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_string_CommonStrings;

class PlatformTextureBaseFactory : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    CommonStrings commonStrings;
    private static __gshared PlatformTextureBaseFactory jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY;
    static ref PlatformTextureBaseFactory NULL_PLATFORM_TEXTURE_BASE_FACTORY() { jclinit(); return jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PLATFORM_TEXTURE_BASE_FACTORY = new PlatformTextureBaseFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlatformTextureBaseFactory()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_PlatformTextureBaseFactory();
}
    

    void load(GL10 gl, int target, int level, Image image, int border, bool flip)
    {
    }
}

