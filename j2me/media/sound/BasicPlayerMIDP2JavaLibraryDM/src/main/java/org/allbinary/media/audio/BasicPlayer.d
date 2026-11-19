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
module org_allbinary_media_audio_BasicPlayer;

import jall;
static import javax_microedition_media_Control;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_Player;
static import javax_microedition_media_PlayerListener;
static import javax_microedition_media_TimeBase;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_media_audio_TimeBaseInterface;
static import org_allbinary_media_audio_Controllable2;
static import org_allbinary_media_audio_NullControl;

//BasicPlayerMIDP2JavaLibrary
class BasicPlayer : JObjectBase, javax_microedition_media_Player.Player, org_allbinary_media_audio_TimeBaseInterface.TimeBaseInterface, org_allbinary_media_audio_Controllable2.Controllable2
{
    alias Control = javax_microedition_media_Control.Control;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias Player = javax_microedition_media_Player.Player;
    alias PlayerListener = javax_microedition_media_PlayerListener.PlayerListener;
    alias TimeBase = javax_microedition_media_TimeBase.TimeBase;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TimeBaseInterface = org_allbinary_media_audio_TimeBaseInterface.TimeBaseInterface;
    alias Controllable2 = org_allbinary_media_audio_Controllable2.Controllable2;
    alias NullControl = org_allbinary_media_audio_NullControl.NullControl;
    BasicArrayList listenersList;
    private TimeBase timeBase;
    int stateP;
    int loopCountP;
    private static __gshared string jcell_CONTROL_TYPE;
    static ref string CONTROL_TYPE() { jclinit(); return jcell_CONTROL_TYPE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_CONTROL_TYPE = "ToneControl";
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicPlayer()
{
    this.listenersList = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_BasicPlayer();
        this.setLoopCount(0);
        this.setState(Player.UNREALIZED);
    }
    

    string getContentType()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    Control getControl(string controlType)
    {
        return new NullControl();
    }
    

    Control[] getControls()
    {
        return new Control[](0);
    }
    

    void close()
    {
    }
    

    void addPlayerListener(PlayerListener playerListener)
    {
        if (!this.listenersList.contains(playerListener)) {
            this.listenersList.add(playerListener);
        }
    }
    

    void removePlayerListener(PlayerListener playerListener)
    {
        this.listenersList.remove(playerListener);
    }
    

    int getState()
    {
        return this.stateP;
    }
    

    void setState(int state)
    {
        this.stateP = state;
    }
    

    long getDuration()
    {
        return 0L;
    }
    

    long getMediaTime()
    {
        return 0L;
    }
    

    TimeBase getTimeBase()
    {
        return this.timeBase;
    }
    

    void setTimeBase(TimeBase timeBase)
    {
        this.timeBase = timeBase;
    }
    

    void deallocate()
    {
    }
    

    void prefetch()
    {
    }
    

    void realize()
    {
    }
    

    void setLoopCount(int count)
    {
        this.loopCountP = count;
    }
    

    int getLoopCount()
    {
        return this.loopCountP;
    }
    

    long setMediaTime(long now)
    {
        return 0L;
    }
    

    void start()
    {
        this.setState(Player.STARTED);
    }
    

    void stop()
    {
        this.setState(Player.PREFETCHED);
    }
    

    void setVolume(int leftVolume, int rightVolume)
    {
    }
}

