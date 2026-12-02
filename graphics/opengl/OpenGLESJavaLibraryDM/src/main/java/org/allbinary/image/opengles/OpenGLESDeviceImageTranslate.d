/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_image_opengles_OpenGLESDeviceImageTranslate;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_image_opengles_OpenGLESImageTranslate;
static import org_allbinary_image_opengles_OpenGLESImage;

class OpenGLESDeviceImageTranslate : org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias OpenGLESImageTranslate = org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    float translateX = 0.0f;
    float translateY = 0.0f;
    float translateX2 = 0.0f;
    float translateY2 = 0.0f;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate, "translate") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate, "translate").length > 0) alias translate = org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate.translate;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate, "translate2") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate, "translate2").length > 0) alias translate2 = org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate.translate2;
    

    override void translate(GL10 gl, OpenGLESImage openGLESImage, float x, float y)
    {
        openGLESImage.imageProcessor.translate(gl, this.translateX + (openGLESImage.openGLESImageProperties.scaleX * x), this.translateY + (openGLESImage.openGLESImageProperties.scaleY * y));
    }
    

    override void translate2(GL10 gl, OpenGLESImage openGLESImage)
    {
        openGLESImage.imageProcessor.translate(gl, this.translateX2, this.translateY2);
    }
}

