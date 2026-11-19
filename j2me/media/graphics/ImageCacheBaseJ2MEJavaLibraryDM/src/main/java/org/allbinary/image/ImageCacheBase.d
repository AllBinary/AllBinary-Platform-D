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
module org_allbinary_image_ImageCacheBase;

import jall;
static import java_io_InputStream;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_image_ImageFactory;

class ImageCacheBase : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ImageFactory = org_allbinary_image_ImageFactory.ImageFactory;
    LogUtil logUtil;
    ImageFactory imageFactory;
    ABHashtable hashtable;
    int SIZE = 128;
    int[] widths;
    int[] heights;
    BasicArrayList[] listOfList;
    BasicArrayList[] availableListOfList;
    int volume = 0;
    int nextIndex = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCacheBase()
{
    this.logUtil = LogUtil.getInstance();
    this.imageFactory = ImageFactory.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.widths = new int[](this.SIZE);
    this.heights = new int[](this.SIZE);
    this.listOfList = new BasicArrayList[](this.SIZE);
    this.availableListOfList = new BasicArrayList[](this.SIZE);
}
    

    this()
    {
        this.jfields_ImageCacheBase();
        for (int index = cast(int) this.listOfList.length - 1; index >= 0; index--) {
            this.listOfList[index] = new BasicArrayListD();
        }
        for (int index = cast(int) this.availableListOfList.length - 1; index >= 0; index--) {
            this.availableListOfList[index] = new BasicArrayListD();
        }
    }
    

    Image getImage(JObject resourceId)
    {
        JObject imageCanBeNull = this.hashtable.get(resourceId);
        if (imageCanBeNull is null) {
            return NullImage.NULL_IMAGE;
        }
        return jcast!(Image)(imageCanBeNull);
    }
    

    void releaseAll()
    {
        for (int index = cast(int) this.listOfList.length - 1; index >= 0; index--) {
            this.availableListOfList[index].clear();
            this.availableListOfList[index].addAllList(this.listOfList[index]);
        }
        this.logUtil.putF(jstr(new StringMaker().append("ImageCache: ").append(this.toString())), this, "releaseAll");
    }
    

    int getIndexWH(int width, int height)
    {
        int foundIndex = -1;
        int size = cast(int) this.widths.length;
        for (int index = 0; index < size; index++) {
            if (this.widths[index] == width && this.heights[index] == height) {
                foundIndex = index;
                return foundIndex;
            }
        }
        return foundIndex;
    }
    

    Image getFromAvailable(int foundIndex, int width, int height)
    {
        if (foundIndex != -1) {
            if (this.availableListOfList[foundIndex].size() > 0) {
                BasicArrayList list = this.availableListOfList[foundIndex];
                return jcast!(Image)(list.removeAt(list.size() - 1));
            }
        }
        return NullImage.NULL_IMAGE;
    }
    

    Image get(string caller, int width, int height)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Image getWithKey(JObject key)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Image createImage(string caller, int width, int height)
    {
        return this.imageFactory.createImage(caller, width, height);
    }
    

    Image createImageFromInputStream(JObject key, InputStream inputStream)
    {
        return this.imageFactory.createImageFromInputStream(key, inputStream);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        for (int index = this.nextIndex - 1; index >= 0; index--) {
            int width = this.widths[index];
            int height = this.heights[index];
            int total = this.listOfList[index].size();
            int totalAvailable = this.availableListOfList[index].size();
            stringBuffer.append(" w: ");
            stringBuffer.appendint(width);
            stringBuffer.append(" h: ");
            stringBuffer.appendint(height);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(CommonLabels.getInstance().TOTAL_LABEL);
            stringBuffer.appendint(total);
            stringBuffer.append(" available: ");
            stringBuffer.appendint(totalAvailable);
        }
        return jstr(stringBuffer);
    }
    

    ABHashtable getHashtableP()
    {
        return this.hashtable;
    }
    

    void init_(Image image)
    {
    }
    

    void initProgress()
    {
    }
}

