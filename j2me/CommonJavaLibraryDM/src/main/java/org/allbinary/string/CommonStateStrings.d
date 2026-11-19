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
module org_allbinary_string_CommonStateStrings;

import jall;

class CommonStateStrings : JObjectBase
{
    string CONTEXT = "Context: ";
    string FINISH = "finish";
    string CREATE = "onCreate";
    string START = "onStart";
    string RESTART = "onRestart";
    string RESUME = "onResume";
    string PAUSE = "onPause";
    string STOP = "onStop";
    string DESTROY = "onDestroy";
    string BIND = "onBind";
    string ON_SAVE_INSTANCE_STATE = "onSaveInstanceState";
    string ON_START_COMMAND = "onStartCommand";
    private static __gshared CommonStateStrings jcell_instance;
    private static ref CommonStateStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommonStateStrings();
}
    

    static CommonStateStrings getInstance()
    {
        return CommonStateStrings.instance;
    }
}

