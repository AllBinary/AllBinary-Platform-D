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
module org_allbinary_media_audio_NoPlayer;

import jall;
static import javax_microedition_media_Control;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_audio_BasicPlayer;
static import org_allbinary_media_audio_NullControl;

class NoPlayer : org_allbinary_media_audio_BasicPlayer.BasicPlayer
{
    alias Control = javax_microedition_media_Control.Control;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicPlayer = org_allbinary_media_audio_BasicPlayer.BasicPlayer;
    alias NullControl = org_allbinary_media_audio_NullControl.NullControl;
    private static __gshared NoPlayer jcell_NO_PLAYER;
    static ref NoPlayer NO_PLAYER() { jclinit(); return jcell_NO_PLAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_PLAYER = new NoPlayer();
}
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "close") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "close").length > 0) alias close = org_allbinary_media_audio_BasicPlayer.BasicPlayer.close;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getContentType") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getContentType").length > 0) alias getContentType = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getContentType;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControl") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControl").length > 0) alias getControl = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getControl;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControls") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControls").length > 0) alias getControls = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getControls;
    

    this()
    {
    }
    

    override void close()
    {
    }
    

    override string getContentType()
    {
        return StringUtil.getInstance().NULL_STRING;
    }
    

    override Control getControl(string controlType)
    {
        return new NullControl();
    }
    

    override Control[] getControls()
    {
        return new Control[](0);
    }
}

