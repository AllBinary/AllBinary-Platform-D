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
module org_allbinary_media_audio_PCClipWavPlayer;

import jall;
static import org_allbinary_thread_ARunnable;
static import java_io_ByteArrayInputStream;
static import java_io_InputStream;
static import javax_microedition_media_Control;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_PlayerListener;
static import javax_sound_sampled_AudioInputStream;
static import javax_sound_sampled_AudioSystem;
static import javax_sound_sampled_Clip;
static import javax_sound_sampled_FloatControl;
static import javax_sound_sampled_LineEvent;
static import javax_sound_sampled_LineListener;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_thread_MusicThreadPool;
static import org_allbinary_media_audio_BasicPlayer;
static import org_allbinary_media_audio_NullAudioFormat;
static import org_allbinary_media_audio_NullClip;
static import org_allbinary_media_audio_NullControl;

class PCClipWavPlayer : org_allbinary_media_audio_BasicPlayer.BasicPlayer, javax_sound_sampled_LineListener.LineListener
{
    alias ARunnable = org_allbinary_thread_ARunnable.ARunnable;
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias Control = javax_microedition_media_Control.Control;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias PlayerListener = javax_microedition_media_PlayerListener.PlayerListener;
    alias AudioInputStream = javax_sound_sampled_AudioInputStream.AudioInputStream;
    alias AudioSystem = javax_sound_sampled_AudioSystem.AudioSystem;
    alias Clip = javax_sound_sampled_Clip.Clip;
    alias FloatControl = javax_sound_sampled_FloatControl.FloatControl;
    alias LineEvent = javax_sound_sampled_LineEvent.LineEvent;
    alias LineListener = javax_sound_sampled_LineListener.LineListener;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias MusicThreadPool = org_allbinary_thread_MusicThreadPool.MusicThreadPool;
    alias BasicPlayer = org_allbinary_media_audio_BasicPlayer.BasicPlayer;
    alias NullAudioFormat = org_allbinary_media_audio_NullAudioFormat.NullAudioFormat;
    alias NullClip = org_allbinary_media_audio_NullClip.NullClip;
    alias NullControl = org_allbinary_media_audio_NullControl.NullControl;
    LogUtil logUtil;
    private AudioInputStream audioInputStream;
    private Clip clip;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PCClipWavPlayer()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "close") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "close").length > 0) alias close = org_allbinary_media_audio_BasicPlayer.BasicPlayer.close;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getContentType") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getContentType").length > 0) alias getContentType = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getContentType;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "start") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "start").length > 0) alias start = org_allbinary_media_audio_BasicPlayer.BasicPlayer.start;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "stop") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "stop").length > 0) alias stop = org_allbinary_media_audio_BasicPlayer.BasicPlayer.stop;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControl") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControl").length > 0) alias getControl = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getControl;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControls") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getControls").length > 0) alias getControls = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getControls;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "setVolume") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "setVolume").length > 0) alias setVolume = org_allbinary_media_audio_BasicPlayer.BasicPlayer.setVolume;
    static if (__traits(hasMember, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getDuration") && __traits(getOverloads, org_allbinary_media_audio_BasicPlayer.BasicPlayer, "getDuration").length > 0) alias getDuration = org_allbinary_media_audio_BasicPlayer.BasicPlayer.getDuration;
    

    this(InputStream inputStream)
    {
        this.jfields_PCClipWavPlayer();
        AudioInputStream audioInputStream = new AudioInputStream(new ByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0);
        Clip clip = new NullClip();
        try {
            audioInputStream = AudioSystem.getAudioInputStream(inputStream);
            clip = this.create(audioInputStream);
            if (clip is null) {
                this.logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, new JException());
                throw jthrowable(new JRuntimeException());
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.audioInputStream = audioInputStream;
        this.clip = clip;
    }
    

    override void close()
    {
        MusicThreadPool.getInstance().runTask(new class ARunnable
        {

            override void run()
            {
                try {
                    close2();
                } catch (JException e) {
                    PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                }
            }
        });
    }
    

    private void close2()
    {
        this.clip.drain();
        this.clip.flush();
        this.clip.close();
    }
    

    override string getContentType()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    override void start()
    {
        MusicThreadPool.getInstance().runTask(new class ARunnable
        {

            override void run()
            {
                try {
                    start2();
                } catch (JException e) {
                    PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                }
            }
        });
    }
    

    private void start2()
    {
        this.clip.setFramePosition(0);
        this.clip.loop(this.getLoopCount());
        this.clip.start();
        super.start();
    }
    

    private Clip create(AudioInputStream audioInputStream)
    {
        Clip clip = AudioSystem.getClip();
        clip.addLineListener(this);
        clip.open(audioInputStream);
        return clip;
    }
    

    override void stop()
    {
        MusicThreadPool.getInstance().runTask(new class ARunnable
        {

            override void run()
            {
                try {
                    stop2();
                } catch (JException e) {
                    PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                }
            }
        });
    }
    

    private void stop2()
    {
        this.clip.stop();
        super.stop();
    }
    

    override Control getControl(string controlType)
    {
        return new NullControl();
    }
    

    override Control[] getControls()
    {
        return new Control[](0);
    }
    

    override void setVolume(int leftVolume, int rightVolume)
    {
        this.setVolumeF((cast(float) (leftVolume)) / 100.0f);
    }
    

    private float getVolume()
    {
        FloatControl masterGainFloatControl = jcast!(FloatControl)(clip.getControl(FloatControl.Type.MASTER_GAIN));
        return cast(float) (Math.pow(10.0f, masterGainFloatControl.getValue() / 20.0f));
    }
    

    private void setVolumeF(float volume)
    {
        if (volume < 0.0f || volume > 1.0f) {
            throw jthrowable(new JIllegalArgumentException("Volume: " ~ jstr(volume)));
        }
        FloatControl masterGainFloatControl = jcast!(FloatControl)(this.clip.getControl(FloatControl.Type.MASTER_GAIN));
        masterGainFloatControl.setValue(20.0f * cast(float) (Math.log10(volume)));
    }
    

    override long getDuration()
    {
        return this.clip.getMicrosecondLength() / 1000L;
    }
    

    void update(LineEvent event)
    {
        if (event.getType().equals(LineEvent.Type.STOP)) {
            int size = this.listenersList.size();
            for (int index = 0; index < size; index++) {
                PlayerListener listener = jcast!(PlayerListener)(this.listenersList.get(size));
                listener.playerUpdate(this, PlayerListener.END_OF_MEDIA, null);
            }
        }
    }
}

