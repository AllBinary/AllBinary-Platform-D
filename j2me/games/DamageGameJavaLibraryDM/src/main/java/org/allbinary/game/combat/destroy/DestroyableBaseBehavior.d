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
module org_allbinary_game_combat_destroy_DestroyableBaseBehavior;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_combat_destroy_DestroyableInterface;

class DestroyableBaseBehavior : JObjectBase, org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias DestroyableInterface = org_allbinary_game_combat_destroy_DestroyableInterface.DestroyableInterface;
    private static __gshared DestroyableBaseBehavior jcell_instance;
    private static ref DestroyableBaseBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DestroyableBaseBehavior();
}
    

    static DestroyableBaseBehavior getInstance()
    {
        return DestroyableBaseBehavior.instance;
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    bool isDestroyed()
    {
        throw jthrowable(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED));
    }
    

    void setDestroyed(bool destroyed)
    {
    }
}

