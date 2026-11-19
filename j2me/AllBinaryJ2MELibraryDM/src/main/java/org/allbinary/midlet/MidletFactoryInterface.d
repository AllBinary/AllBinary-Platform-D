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
module org_allbinary_midlet_MidletFactoryInterface;

import jall;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_midlet_AllBinaryMidlet;

class MidletFactoryInterface : JObjectBase
{
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias AllBinaryMidlet = org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet;
    

    MIDlet getInstance()
    {
        return AllBinaryMidlet.getNullInstance();
    }
}

