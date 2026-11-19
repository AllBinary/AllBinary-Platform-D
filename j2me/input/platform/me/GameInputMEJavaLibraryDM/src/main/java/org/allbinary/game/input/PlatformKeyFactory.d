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
module org_allbinary_game_input_PlatformKeyFactory;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_input_J2MEGameKey;
static import org_allbinary_game_input_J2MEKeyFactory;
static import org_allbinary_game_input_Input;

class PlatformKeyFactory : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias J2MEGameKey = org_allbinary_game_input_J2MEGameKey.J2MEGameKey;
    alias J2MEKeyFactory = org_allbinary_game_input_J2MEKeyFactory.J2MEKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static PlatformKeyFactory getInstance()
    {
        if (PlatformKeyFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            PlatformKeyFactory.instance = new PlatformKeyFactory();
        }
        return jcast!(PlatformKeyFactory)(PlatformKeyFactory.instance);
    }
    

    string getString(int keyCode)
    {
        return J2MEGameKey.getString(keyCode);
    }
    

    bool isSubmission(Input input)
    {
        return J2MEKeyFactory.getInstance().isSubmission(input);
    }
    

    bool isDelete(Input input)
    {
        return J2MEKeyFactory.getInstance().isDelete(input);
    }
    

    bool isBackSpace(Input input)
    {
        return J2MEKeyFactory.getInstance().isBackSpace(input);
    }
    

    bool isLeft(Input input)
    {
        return J2MEKeyFactory.getInstance().isLeft(input);
    }
    

    bool isRight(Input input)
    {
        return J2MEKeyFactory.getInstance().isRight(input);
    }
    

    bool isUp(Input input)
    {
        return J2MEKeyFactory.getInstance().isUp(input);
    }
    

    bool isDown(Input input)
    {
        return J2MEKeyFactory.getInstance().isDown(input);
    }
    

    bool isEnter(Input input)
    {
        return J2MEKeyFactory.getInstance().isEnter(input);
    }
}

