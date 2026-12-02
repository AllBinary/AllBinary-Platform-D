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
module javax_microedition_lcdui_ChoiceGroupImageFactory;

import jall;
static import org_allbinary_MIDPUtil;
static import javax_microedition_lcdui_Image;

class ChoiceGroupImageFactory : JObjectBase
{
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    alias Image = javax_microedition_lcdui_Image.Image;
    private byte[] multiOff;
    private byte[] multiOn;
    private byte[] radioOff;
    private byte[] radioOn;
    private MIDPUtil midpUtil;
    private Image imgMultiOffO;
    private Image imgMultiOnO;
    private Image imgRadioOffO;
    private Image imgRadioOnO;
    Image imgMultiOff;
    Image imgMultiOn;
    Image imgRadioOff;
    Image imgRadioOn;
    private Image[] imageArray;
    private static __gshared ChoiceGroupImageFactory jcell_instance;
    private static ref ChoiceGroupImageFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ChoiceGroupImageFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ChoiceGroupImageFactory()
{
    this.multiOff = jtyped(cast(byte[])[cast(byte) (-119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, cast(byte) (-12), cast(byte) (-117), 0, 0, 0, 6, 80, 76, 84, 69, cast(byte) (-1), cast(byte) (-1), cast(byte) (-1), cast(byte) (-69), cast(byte) (-69), cast(byte) (-69), cast(byte) (-57), 75, cast(byte) (-33), cast(byte) (-8), 0, 0, 0, 30, 73, 68, 65, 84, 120, cast(byte) (-38), 99, 96, 96, 96, 96, 12, 101, cast(byte) (-8), cast(byte) (-51), cast(byte) (-32), cast(byte) (-64), 32, cast(byte) (-64), cast(byte) (-60), cast(byte) (-64), cast(byte) (-64), cast(byte) (-128), 11, 51, cast(byte) (-122), 50, cast(byte) (-4), 6, 0, 63, 116, 3, 1, 53, cast(byte) (-108), 39, cast(byte) (-26), 0, 0, 0, 0, 73, 69, 78, 68, cast(byte) (-82), 66, 96, cast(byte) (-126)]);
    this.multiOn = jtyped(cast(byte[])[cast(byte) (-119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, cast(byte) (-12), cast(byte) (-117), 0, 0, 0, 12, 80, 76, 84, 69, cast(byte) (-1), cast(byte) (-1), cast(byte) (-1), cast(byte) (-69), cast(byte) (-69), cast(byte) (-69), 106, 106, 106, 2, 2, 2, 106, cast(byte) (-103), 14, cast(byte) (-47), 0, 0, 0, 53, 73, 68, 65, 84, 120, cast(byte) (-38), 99, 96, 96, 124, cast(byte) (-64), cast(byte) (-16), cast(byte) (-1), cast(byte) (-77), 3, cast(byte) (-45), 65, cast(byte) (-111), 15, 76, 12, 108, 12, 76, 12, cast(byte) (-4), 12, 76, 12, 18, 12, 76, cast(byte) (-68), 127, 24, cast(byte) (-104), 126, 45, 96, 96, cast(byte) (-7), cast(byte) (-11), cast(byte) (-109), cast(byte) (-127), cast(byte) (-23), cast(byte) (-65), 3, 3, cast(byte) (-29), 127, cast(byte) (-122), cast(byte) (-113), 0, 5, 37, 12, cast(byte) (-34), 1, cast(byte) (-99), cast(byte) (-83), 100, 0, 0, 0, 0, 73, 69, 78, 68, cast(byte) (-82), 66, 96, cast(byte) (-126)]);
    this.radioOff = jtyped(cast(byte[])[cast(byte) (-119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, cast(byte) (-44), cast(byte) (-62), cast(byte) (-97), cast(byte) (-75), 0, 0, 0, 9, 80, 76, 84, 69, cast(byte) (-1), cast(byte) (-1), cast(byte) (-1), cast(byte) (-69), cast(byte) (-69), cast(byte) (-69), 106, 106, 106, cast(byte) (-44), 13, cast(byte) (-1), cast(byte) (-24), 0, 0, 0, 42, 73, 68, 65, 84, 120, cast(byte) (-38), 99, 96, 90, cast(byte) (-59), cast(byte) (-64), 32, cast(byte) (-63), 48, cast(byte) (-127), 65, cast(byte) (-127), 65, cast(byte) (-127), 41, cast(byte) (-127), cast(byte) (-31), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, cast(byte) (-6), cast(byte) (-63), 80, cast(byte) (-64), cast(byte) (-64), cast(byte) (-76), cast(byte) (-118), 1, 0, 113, 24, 5, 61, 73, cast(byte) (-68), cast(byte) (-100), 98, 0, 0, 0, 0, 73, 69, 78, 68, cast(byte) (-82), 66, 96, cast(byte) (-126)]);
    this.radioOn = jtyped(cast(byte[])[cast(byte) (-119), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, cast(byte) (-44), cast(byte) (-62), cast(byte) (-97), cast(byte) (-75), 0, 0, 0, 12, 80, 76, 84, 69, cast(byte) (-1), cast(byte) (-1), cast(byte) (-1), cast(byte) (-69), cast(byte) (-69), cast(byte) (-69), 106, 106, 106, 2, 2, 2, 106, cast(byte) (-103), 14, cast(byte) (-47), 0, 0, 0, 50, 73, 68, 65, 84, 120, cast(byte) (-38), 5, cast(byte) (-63), 65, 13, 0, 32, 12, 4, cast(byte) (-63), cast(byte) (-19), cast(byte) (-11), cast(byte) (-117), 1, 18, 68, cast(byte) (-100), 10, 52, 19, 94, 72, 64, 17, 101, cast(byte) (-122), 44, cast(byte) (-44), cast(byte) (-29), 98, cast(byte) (-52), 89, 77, cast(byte) (-102), 40, 2, 85, cast(byte) (-95), cast(byte) (-73), cast(byte) (-63), cast(byte) (-104), cast(byte) (-63), 37, cast(byte) (-117), 15, cast(byte) (-40), 119, 10, 41, 78, 26, cast(byte) (-79), 59, 0, 0, 0, 0, 73, 69, 78, 68, cast(byte) (-82), 66, 96, cast(byte) (-126)]);
    this.midpUtil = MIDPUtil.getInstance();
    this.imgMultiOffO = this.midpUtil.createImageFromByteArray(this.multiOff, 0, cast(int) this.multiOff.length);
    this.imgMultiOnO = this.midpUtil.createImageFromByteArray(this.multiOn, 0, cast(int) this.multiOn.length);
    this.imgRadioOffO = this.midpUtil.createImageFromByteArray(this.radioOff, 0, cast(int) this.radioOff.length);
    this.imgRadioOnO = this.midpUtil.createImageFromByteArray(this.radioOn, 0, cast(int) this.radioOn.length);
    this.imgMultiOff = this.imgMultiOffO;
    this.imgMultiOn = this.imgMultiOnO;
    this.imgRadioOff = this.imgRadioOffO;
    this.imgRadioOn = this.imgRadioOnO;
    this.imageArray = jtyped(cast(Image[])[this.imgMultiOff, this.imgMultiOn, this.imgRadioOff, this.imgRadioOn]);
}

this()
{
    this.jfields_ChoiceGroupImageFactory();
}
    

    static ChoiceGroupImageFactory getInstance()
    {
        return ChoiceGroupImageFactory.instance;
    }
    

    Image[] getImageArray()
    {
        return this.imageArray;
    }
    

    void init_(Image[] imageArray)
    {
        this.imgMultiOff = imageArray[0];
        this.imageArray[0] = this.imgMultiOff;
        this.imgMultiOn = imageArray[1];
        this.imageArray[1] = this.imgMultiOn;
        this.imgRadioOff = imageArray[2];
        this.imageArray[2] = this.imgRadioOff;
        this.imgRadioOn = imageArray[3];
        this.imageArray[3] = this.imgRadioOn;
    }
}

