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
module org_allbinary_image_ChoiceGroupImageUtil;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_ChoiceGroupImageFactory;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_image_PreResourceImageUtil;

class ChoiceGroupImageUtil : JObjectBase
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias ChoiceGroupImageFactory = javax_microedition_lcdui_ChoiceGroupImageFactory.ChoiceGroupImageFactory;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias PreResourceImageUtil = org_allbinary_image_PreResourceImageUtil.PreResourceImageUtil;
    private static __gshared ChoiceGroupImageUtil jcell_instance;
    private static ref ChoiceGroupImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ChoiceGroupImageUtil();
}
    

    static ChoiceGroupImageUtil getInstance()
    {
        return ChoiceGroupImageUtil.instance;
    }
    

    void init_()
    {
        Features features = Features.getInstance();
        ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        Image[] imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            int size = cast(int) imageArray.length;
            for (int index = 0; index < size; index++) {
                imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index]);
            }
            choiceGroupFactory.init_(imageArray);
        }
    }
    

    void update(GL gl)
    {
        Features features = Features.getInstance();
        ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        Image[] imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            int size = cast(int) imageArray.length;
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.updateGL(gl, imageArray[index]);
            }
        }
        choiceGroupFactory.init_(imageArray);
    }
    

    void update(Graphics graphics)
    {
        Features features = Features.getInstance();
        ChoiceGroupImageFactory choiceGroupFactory = ChoiceGroupImageFactory.getInstance();
        Image[] imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
            int size = cast(int) imageArray.length;
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.update(graphics, imageArray[index]);
            }
        }
        choiceGroupFactory.init_(imageArray);
    }
}

