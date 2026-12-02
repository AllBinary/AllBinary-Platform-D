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
module org_allbinary_image_opengles_OpenGLESGL11ExtImage;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_khronos_opengles_GL11;
static import javax_microedition_khronos_opengles_GL11Ext;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_opengles_OpenGLLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_allbinary_image_opengles_OpenGLESImage;

//Many devices don't support this even though it is supposed to
class OpenGLESGL11ExtImage : org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias GL11 = javax_microedition_khronos_opengles_GL11.GL11;
    alias GL11Ext = javax_microedition_khronos_opengles_GL11Ext.GL11Ext;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias OpenGLLogUtil = org_allbinary_graphics_opengles_OpenGLLogUtil.OpenGLLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    LogUtil logUtil;
    private int a;
    private int[] rectangle;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESGL11ExtImage()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set").length > 0) alias set = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.set;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw").length > 0) alias draw = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.draw;
    

    this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        super(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL11ExtImage();
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.rectangle = jtyped(cast(int[])[0, this.getHeight(), this.getWidth(), -this.getHeight()]);
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onResize");
            this.a = DisplayInfoSingleton.getInstance().getLastHeight() - this.getHeight();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onResize", e);
        }
    }
    

    override void set(GL gl)
    {
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        GL11 gl11 = jcast!(GL11)(gl);
        if (super.initTexture(gl11)) {
            this.textureFactory.load(gl11, GL10.GL_TEXTURE_2D, 0, this, 0, true);
            gl11.glTexParameteriv(GL10.GL_TEXTURE_2D, GL11Ext.GL_TEXTURE_CROP_RECT_OES, this.rectangle, 0);
            gl11.glDisable(GL10.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl11, this);
        }
    }
    

    override void draw(GL10 gl, int x, int y, int z)
    {
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        GL11Ext gl11Ext = jcast!(GL11Ext)(gl);
        gl11Ext.glDrawTexfOES(cast(float) (x), cast(float) ((this.a - y)), cast(float) (z), cast(float) (this.getWidth()), cast(float) (this.getHeight()));
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
}

