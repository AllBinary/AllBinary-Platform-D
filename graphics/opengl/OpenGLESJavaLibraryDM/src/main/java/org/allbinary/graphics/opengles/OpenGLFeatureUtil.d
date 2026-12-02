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
module org_allbinary_graphics_opengles_OpenGLFeatureUtil;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_opengles_OpenGLConfiguration;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;

class OpenGLFeatureUtil : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias OpenGLConfiguration = org_allbinary_graphics_opengles_OpenGLConfiguration.OpenGLConfiguration;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    private bool anyThreed;
    private static __gshared OpenGLFeatureUtil jcell_instance;
    private static ref OpenGLFeatureUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLFeatureUtil();
}
    

    static OpenGLFeatureUtil getInstance()
    {
        return OpenGLFeatureUtil.instance;
    }
    

    this()
    {
        OpenGLConfiguration openGLConfiguration = OpenGLConfiguration.getInstance();
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        this.anyThreed = openGLConfiguration.isOpenGL() && (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D));
    }
    

    bool isAnyThreed()
    {
        return this.anyThreed;
    }
}

