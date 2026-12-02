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
module org_allbinary_image_opengles_OpenGLESGL11VBOImage;

import jall;
static import java_nio_ByteBuffer;
static import java_nio_ByteOrder;
static import java_nio_FloatBuffer;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_opengles_OpenGLLogUtil;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_opengles_GLUtil;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_allbinary_image_opengles_OpenGLESImage;

//This is not actually VBO impl
class OpenGLESGL11VBOImage : org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage
{
    alias ByteBuffer = java_nio_ByteBuffer.ByteBuffer;
    alias ByteOrder = java_nio_ByteOrder.ByteOrder;
    alias FloatBuffer = java_nio_FloatBuffer.FloatBuffer;
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias OpenGLLogUtil = org_allbinary_graphics_opengles_OpenGLLogUtil.OpenGLLogUtil;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias GLUtil = org_allbinary_opengles_GLUtil.GLUtil;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    private GLUtil glUtil;
    private FloatBuffer textureVertexFloatBuffer;
    float[] regionRectangleFloatArray;
    FloatBuffer regionRectangleVertexFloatBuffer;
    private float[] regionTextureRectangleFloatArray;
    private FloatBuffer regionTextureVertexFloatBuffer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESGL11VBOImage()
{
    this.glUtil = GLUtil.getInstance();
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.regionRectangleFloatArray = jtyped(cast(float[])[0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f]);
    this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.regionTextureRectangleFloatArray = jnewArray!(float[])(8);
    this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
}
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set").length > 0) alias set = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.set;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "drawRegion") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "drawRegion").length > 0) alias drawRegion = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.drawRegion;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw").length > 0) alias draw = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.draw;
    

    this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        super(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL11VBOImage();
        this.initVertices();
        this.regionRectangleVertexFloatBuffer.put(FloatBuffer.wrap(this.regionRectangleFloatArray));
        this.regionTextureVertexFloatBuffer.put(FloatBuffer.wrap(this.regionTextureRectangleFloatArray));
    }
    

    void initVertices()
    {
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.put(1.0f);
        this.textureVertexFloatBuffer.put(0.0f);
        this.textureVertexFloatBuffer.rewind();
    }
    

    override void set(GL gl)
    {
        GL10 gl10 = jcast!(GL10)(gl);
        if (super.initTexture(gl10)) {
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(GL10.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }
    

    override void drawRegion(GL10 gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
        this.regionRectangleFloatArray[0] = cast(float) (x);
        this.regionRectangleFloatArray[7] = cast(float) (viewHeight - y);
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = cast(float) (x) + width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = cast(float) (x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = x_src / cast(float) (this.getWidth());
        this.regionTextureRectangleFloatArray[1] = (y_src + height) / cast(float) (this.getHeight());
        this.regionTextureRectangleFloatArray[2] = (x_src + width) / cast(float) (this.getWidth());
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
        this.regionTextureRectangleFloatArray[5] = y_src / cast(float) (this.getHeight());
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
    

    override void draw(GL10 gl, int x, int y, int z)
    {
        this.regionRectangleFloatArray[0] = cast(float) (x);
        this.regionRectangleFloatArray[7] = cast(float) ((DisplayInfoSingleton.getInstance().getLastHeight() - y));
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - cast(float) (this.getHeight());
        this.regionRectangleFloatArray[3] = cast(float) ((x + this.getWidth()));
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = cast(float) (x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glEnable(GL10.GL_TEXTURE_2D);
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.textureVertexFloatBuffer);
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10.GL_TEXTURE_2D);
    }
}

