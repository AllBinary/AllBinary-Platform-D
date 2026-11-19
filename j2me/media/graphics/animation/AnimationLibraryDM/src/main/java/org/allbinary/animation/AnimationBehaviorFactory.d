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
module org_allbinary_animation_AnimationBehaviorFactory;

import jall;
static import org_allbinary_animation_AnimationBehavior;

class AnimationBehaviorFactory : JObjectBase
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private static __gshared AnimationBehaviorFactory jcell_instance;
    private static ref AnimationBehaviorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AnimationBehaviorFactory();
}
    

    static AnimationBehaviorFactory getInstance()
    {
        return AnimationBehaviorFactory.instance;
    }
    

    AnimationBehavior getOrCreateInstance()
    {
        return AnimationBehavior.getInstance();
    }
}

