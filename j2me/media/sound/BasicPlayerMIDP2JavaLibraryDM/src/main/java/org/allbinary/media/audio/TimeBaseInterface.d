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
module org_allbinary_media_audio_TimeBaseInterface;

import jall;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_TimeBase;

interface TimeBaseInterface : JObject
{
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias TimeBase = javax_microedition_media_TimeBase.TimeBase;
    TimeBase getTimeBase();
    void setTimeBase(TimeBase timeBase);
}

