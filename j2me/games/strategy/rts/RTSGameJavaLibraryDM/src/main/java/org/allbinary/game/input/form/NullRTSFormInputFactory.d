/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_input_form_NullRTSFormInputFactory;

import jall;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_input_form_RTSFormInput;

class NullRTSFormInputFactory : JObjectBase
{
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    private static __gshared RTSFormInput jcell_SINGLETON;
    private static ref RTSFormInput SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new RTSFormInput(BasicGroupFactory.getInstance().NONE_ARRAY);
}
    

    static RTSFormInput getInstance()
    {
        return NullRTSFormInputFactory.SINGLETON;
    }
}

