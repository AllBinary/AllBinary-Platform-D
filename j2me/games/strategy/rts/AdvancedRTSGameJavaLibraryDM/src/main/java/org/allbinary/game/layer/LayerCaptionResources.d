/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
module org_allbinary_game_layer_LayerCaptionResources;

import jall;

class LayerCaptionResources : JObjectBase
{
    string RESOURCE = "/unit_message_bubbled_box.png";
    private static __gshared LayerCaptionResources jcell_instance;
    private static ref LayerCaptionResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerCaptionResources();
}
    

    static LayerCaptionResources getInstance()
    {
        return LayerCaptionResources.instance;
    }
    

    this()
    {
    }
}

