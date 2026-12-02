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
module org_allbinary_PostGameCommandFactory;

import jall;
static import org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory;
static import org_allbinary_graphics_displayable_MyCanvas;

class PostGameCommandFactory : JObjectBase
{
    alias MultiPlayerGameFeatureFactory = org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory.MultiPlayerGameFeatureFactory;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    private static __gshared PostGameCommandFactory jcell_instance;
    private static ref PostGameCommandFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PostGameCommandFactory();
}
    

    static PostGameCommandFactory getInstance()
    {
        return PostGameCommandFactory.instance;
    }
    

    void addCommands(MyCanvas canvas)
    {
        MultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
    }
}

