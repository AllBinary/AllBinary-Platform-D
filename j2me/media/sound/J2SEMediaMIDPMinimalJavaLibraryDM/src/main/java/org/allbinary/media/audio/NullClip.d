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
module org_allbinary_media_audio_NullClip;

import jall;
static import java_io_IOException;
static import javax_sound_sampled_AudioFormat;
static import javax_sound_sampled_AudioInputStream;
static import javax_sound_sampled_BooleanControl;
static import javax_sound_sampled_Clip;
static import javax_sound_sampled_Control;
static import javax_sound_sampled_DataLine;
static import javax_sound_sampled_LineListener;
static import javax_sound_sampled_LineUnavailableException;
static import org_allbinary_media_audio_NullJ2SEControl;
static import org_allbinary_media_audio_NullAudioFormat;

class NullClip : JObjectBase, javax_sound_sampled_Clip.Clip
{
    alias JIOException = java_io_IOException.JIOException;
    alias AudioFormat = javax_sound_sampled_AudioFormat.AudioFormat;
    alias AudioInputStream = javax_sound_sampled_AudioInputStream.AudioInputStream;
    alias BooleanControl = javax_sound_sampled_BooleanControl.BooleanControl;
    alias Clip = javax_sound_sampled_Clip.Clip;
    alias Control = javax_sound_sampled_Control.Control;
    alias DataLine = javax_sound_sampled_DataLine.DataLine;
    alias LineListener = javax_sound_sampled_LineListener.LineListener;
    alias LineUnavailableException = javax_sound_sampled_LineUnavailableException.LineUnavailableException;
    alias NullJ2SEControl = org_allbinary_media_audio_NullJ2SEControl.NullJ2SEControl;
    alias NullAudioFormat = org_allbinary_media_audio_NullAudioFormat.NullAudioFormat;
    private static __gshared NullJ2SEControl jcell_NULL_CONTROL;
    static ref NullJ2SEControl NULL_CONTROL() { jclinit(); return jcell_NULL_CONTROL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CONTROL = new NullJ2SEControl(BooleanControl.Type.MUTE);
}
    

    void open(AudioFormat format, byte[] data, int offset, int bufferSize)
    {
    }
    

    void open(AudioInputStream stream)
    {
    }
    

    int getFrameLength()
    {
        return 0;
    }
    

    long getMicrosecondLength()
    {
        return 0L;
    }
    

    void setFramePosition(int frames)
    {
    }
    

    void setMicrosecondPosition(long microseconds)
    {
    }
    

    void setLoopPoints(int start, int end)
    {
    }
    

    void loop(int count)
    {
    }
    

    void drain()
    {
    }
    

    void flush()
    {
    }
    

    void start()
    {
    }
    

    void stop()
    {
    }
    

    bool isRunning()
    {
        return false;
    }
    

    bool isActive()
    {
        return false;
    }
    

    AudioFormat getFormat()
    {
        return NullAudioFormat.NULL_AUDIO_FORMAT;
    }
    

    int getBufferSize()
    {
        return 0;
    }
    

    int available()
    {
        return 0;
    }
    

    int getFramePosition()
    {
        return 0;
    }
    

    long getLongFramePosition()
    {
        return 0L;
    }
    

    long getMicrosecondPosition()
    {
        return 0L;
    }
    

    float getLevel()
    {
        return 0.0f;
    }
    

    DataLine.Info getLineInfo()
    {
        return new DataLine.Info(jclassName(this), NullAudioFormat.NULL_AUDIO_FORMAT);
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    bool isOpen()
    {
        return false;
    }
    

    Control[] getControls()
    {
        return new Control[](0);
    }
    

    bool isControlSupported(Control.Type control)
    {
        return false;
    }
    

    Control getControl(Control.Type control)
    {
        return NullClip.NULL_CONTROL;
    }
    

    void addLineListener(LineListener listener)
    {
    }
    

    void removeLineListener(LineListener listener)
    {
    }
}

