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
module org_allbinary_midlet_MidletCompositeInterface;

import jall;
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_midlet_AllBinaryMidlet;

interface MidletCompositeInterface : JObject
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias AllBinaryMidlet = org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet;
    void setMidlet(MIDlet midlet);
    AllBinaryMidlet getMidlet();
    Displayable getDisplayable();
}

