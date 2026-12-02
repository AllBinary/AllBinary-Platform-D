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
module org_allbinary_image_opengles_OpenGLESGL10Image;

import jall;
static import java_nio_ByteBuffer;
static import java_nio_ByteOrder;
static import java_nio_FloatBuffer;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_opengles_OpenGLLogUtil;
static import org_allbinary_opengles_GLUtil;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_image_opengles_OpenGLESImageDraw;
static import org_allbinary_image_opengles_OpenGLESImageProperties;
static import org_allbinary_image_opengles_OpenGLESImageProcessor;

class OpenGLESGL10Image : org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage
{
    alias ByteBuffer = java_nio_ByteBuffer.ByteBuffer;
    alias ByteOrder = java_nio_ByteOrder.ByteOrder;
    alias FloatBuffer = java_nio_FloatBuffer.FloatBuffer;
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias OpenGLLogUtil = org_allbinary_graphics_opengles_OpenGLLogUtil.OpenGLLogUtil;
    alias GLUtil = org_allbinary_opengles_GLUtil.GLUtil;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias OpenGLESImageDraw = org_allbinary_image_opengles_OpenGLESImageDraw.OpenGLESImageDraw;
    alias OpenGLESImageProperties = org_allbinary_image_opengles_OpenGLESImageProperties.OpenGLESImageProperties;
    alias OpenGLESImageProcessor = org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor;
    private FloatBuffer textureVertexFloatBuffer;
    private OpenGLESImageDraw realOpenGLESImageDraw;
    private OpenGLESImageDraw openGLESImageDraw;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESGL10Image()
{
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
    this.realOpenGLESImageDraw = new class OpenGLESImageDraw
    {
        GLUtil glUtil = GLUtil.getInstance();
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        FloatBuffer textureVertexFloatBuffer = this.outer.textureVertexFloatBuffer;
        float[] regionTextureRectangleFloatArray = jnewArray!(float[])(8);
        FloatBuffer regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
        float[] regionRectangleFloatArray = jtyped(cast(float[])[0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f]);
        FloatBuffer regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
        OpenGLESImageProperties openGLESImageProperties = this.outer.openGLESImageProperties;

        override void drawRegion(GL10 gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
        {
            int imageWidth = this.outer.getWidth();
            int imageHeight = this.outer.getHeight();
            this.regionRectangleFloatArray[7] = cast(float) (viewHeight);
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = width;
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = x_src / imageWidth;
            this.regionTextureRectangleFloatArray[1] = (y_src + height) / imageHeight;
            this.regionTextureRectangleFloatArray[2] = (x_src + width) / imageWidth;
            this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
            this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
            this.regionTextureRectangleFloatArray[5] = y_src / imageHeight;
            this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
            this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
            float u_center = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0f;
            float v_center = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0f;
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, cast(float) (-this.openGLESImageProperties.angle), u_center, v_center);
            gl.glPushMatrix();
            OpenGLESImageProcessor imageProcessor = this.outer.imageProcessor;
            this.outer.openGLESImageTranslate.translate(gl, this.outer, cast(float) (x), cast(float) (-y));
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.outer.openGLESImageTranslate.translate2(gl, this.outer);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            this.regionTextureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glPopMatrix();
        }

        override void draw(GL10 gl, int x, int y, int z)
        {
            int width = this.outer.getWidth();
            int height = this.outer.getHeight();
            this.regionRectangleFloatArray[7] = cast(float) (this.displayInfoSingleton.getLastHeight());
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = cast(float) (width);
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = 0.0f;
            this.regionTextureRectangleFloatArray[1] = 1.0f;
            this.regionTextureRectangleFloatArray[2] = 1.0f;
            this.regionTextureRectangleFloatArray[3] = 1.0f;
            this.regionTextureRectangleFloatArray[4] = 0.0f;
            this.regionTextureRectangleFloatArray[5] = 0.0f;
            this.regionTextureRectangleFloatArray[6] = 1.0f;
            this.regionTextureRectangleFloatArray[7] = 0.0f;
            gl.glPushMatrix();
            this.outer.openGLESImageTranslate.translate(gl, this.outer, cast(float) (x), cast(float) (-y));
            OpenGLESImageProcessor imageProcessor = this.outer.imageProcessor;
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.outer.openGLESImageTranslate.translate2(gl, this.outer);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glEnable(GL10.GL_TEXTURE_2D);
            gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, cast(float) (-this.openGLESImageProperties.angle), 0.5f, 0.5f);
            this.glUtil.position(this.textureVertexFloatBuffer, 0);
            this.textureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.textureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.textureVertexFloatBuffer);
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glPopMatrix();
        }
    };
    this.openGLESImageDraw = OpenGLESImageDraw.getInstance();
}
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "set").length > 0) alias set = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.set;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "drawRegion") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "drawRegion").length > 0) alias drawRegion = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.drawRegion;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage, "draw").length > 0) alias draw = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage.draw;
    

    this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        super(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL10Image();
        this.initVertices();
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
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }
    

    override void drawRegion(GL10 gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }
    

    override void draw(GL10 gl, int x, int y, int z)
    {
        this.openGLESImageDraw.draw(gl, x, y, z);
    }
}

