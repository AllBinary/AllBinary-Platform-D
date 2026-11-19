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
module org_allbinary_media_audio_PlayerComposite;

import jall;
static import javax_microedition_media_Control;
static import javax_microedition_media_Controllable;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_Player;
static import javax_microedition_media_PlayerListener;
static import javax_microedition_media_TimeBase;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_media_audio_TimeBaseInterface;
static import org_allbinary_media_audio_Controllable2;

//BasicPlayerMIDP2
class PlayerComposite : JObjectBase, javax_microedition_media_Controllable.Controllable, javax_microedition_media_Player.Player
{
    alias Control = javax_microedition_media_Control.Control;
    alias Controllable = javax_microedition_media_Controllable.Controllable;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias Player = javax_microedition_media_Player.Player;
    alias PlayerListener = javax_microedition_media_PlayerListener.PlayerListener;
    alias TimeBase = javax_microedition_media_TimeBase.TimeBase;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias TimeBaseInterface = org_allbinary_media_audio_TimeBaseInterface.TimeBaseInterface;
    alias Controllable2 = org_allbinary_media_audio_Controllable2.Controllable2;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private Player player;
    private TimeDelayHelper timeElapsedHelper;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlayerComposite()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.timeElapsedHelper = new TimeDelayHelper(0);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
}
    

    this(Player player, int repeatTime)
    {
        this.jfields_PlayerComposite();
        this.player = player;
        this.timeElapsedHelper.delay = repeatTime;
    }
    

    void addPlayerListener(PlayerListener playerListener)
    {
        this.player.addPlayerListener(playerListener);
    }
    

    void removePlayerListener(PlayerListener playerListener)
    {
        this.player.removePlayerListener(playerListener);
    }
    

    void close()
    {
        this.player.close();
    }
    

    void deallocate()
    {
        this.player.deallocate();
    }
    

    string getContentType()
    {
        return this.player.getContentType();
    }
    

    long getDuration()
    {
        return this.player.getDuration();
    }
    

    long getMediaTime()
    {
        return this.player.getMediaTime();
    }
    

    TimeBase getTimeBase()
    {
        return (jcast!(TimeBaseInterface)(this.player)).getTimeBase();
    }
    

    void setTimeBase(TimeBase timeBase)
    {
        (jcast!(TimeBaseInterface)(this.player)).setTimeBase(timeBase);
    }
    

    void prefetch()
    {
        try {
            this.player.prefetch();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "prefetch", e);
        }
    }
    

    void realize()
    {
        try {
            this.player.realize();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "realize", e);
        }
    }
    

    int getState()
    {
        return this.player.getState();
    }
    

    void setLoopCount(int count)
    {
        this.player.setLoopCount(count);
    }
    

    long setMediaTime(long now)
    {
        try {
            return this.player.setMediaTime(now);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setMediaTime", e);
            return cast(long) (-1);
        }
        return 0;
    }
    

    void start()
    {
        try {
            if (this.timeElapsedHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
                this.player.start();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
    }
    

    void stop()
    {
        try {
            this.player.stop();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stop", e);
        }
    }
    

    Control getControl(string controlType)
    {
        return this.player.getControl(controlType);
    }
    

    Control[] getControls()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setVolume(int leftVolume, int rightVolume)
    {
        Controllable2 controllable2 = (jcast!(Controllable2)(this.player));
        controllable2.setVolume(leftVolume, rightVolume);
    }
    

    Player getPlayerP()
    {
        return this.player;
    }
}

