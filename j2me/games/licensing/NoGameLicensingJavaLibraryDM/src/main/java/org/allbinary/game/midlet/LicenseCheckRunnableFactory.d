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
module org_allbinary_game_midlet_LicenseCheckRunnableFactory;

import jall;
static import org_allbinary_thread_ABRunnable;
static import org_allbinary_thread_NullABRunnable;
static import org_allbinary_game_midlet_SpecialDemoGameMidlet;

class LicenseCheckRunnableFactory : JObjectBase
{
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    alias NullABRunnable = org_allbinary_thread_NullABRunnable.NullABRunnable;
    alias SpecialDemoGameMidlet = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet;
    

    ABRunnable getInstance(SpecialDemoGameMidlet specialDemoGameMidlet)
    {
        return NullABRunnable.getInstance();
    }
}

