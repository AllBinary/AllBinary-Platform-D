/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
module org_allbinary_MIDPUtil;

import jall;
static import java_io_IOException;
static import java_io_InputStream;
static import javax_microedition_lcdui_Form;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_Item;
static import javax_microedition_media_Manager;
static import javax_microedition_media_MediaException;
static import javax_microedition_media_Player;

//like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
class MIDPUtil : JObjectBase
{
    alias JIOException = java_io_IOException.JIOException;
    alias InputStream = java_io_InputStream.InputStream;
    alias Form = javax_microedition_lcdui_Form.Form;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias Manager = javax_microedition_media_Manager.Manager;
    alias MediaException = javax_microedition_media_MediaException.MediaException;
    alias Player = javax_microedition_media_Player.Player;
    private static __gshared MIDPUtil jcell_instance;
    private static ref MIDPUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MIDPUtil();
}
    

    static MIDPUtil getInstance()
    {
        return MIDPUtil.instance;
    }
    

    Image createImageWH(int width, int height)
    {
        return Image.createImage(width, height);
    }
    

    Image createImageFromByteArray(byte[] imageData, int imageOffset, int imageLength)
    {
        return Image.createImage(imageData, imageOffset, imageLength);
    }
    

    Image createImageFromInputStream(InputStream inputStream)
    {
        return Image.createImage(inputStream);
    }
    

    Player createPlayerFromInputStream(InputStream inputStream, string type)
    {
        return Manager.createPlayer(inputStream, type);
    }
    

    int appendItem(Form form, Item item)
    {
        return form.append(item);
    }
}

