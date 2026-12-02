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
module org_allbinary_image_ImageCache;

import jall;
static import java_io_InputStream;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_J2MEUtil;
static import org_allbinary_TsUtil;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_game_gd_resource_GDResources;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_system_Memory;
static import org_allbinary_image_ImageCacheBase;

class ImageCache : org_allbinary_image_ImageCacheBase.ImageCacheBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Memory = org_allbinary_system_Memory.Memory;
    alias ImageCacheBase = org_allbinary_image_ImageCacheBase.ImageCacheBase;
    CommonStrings commonStrings;
    private TsUtil tsUtil;
    private static __gshared ImageCache jcell_NULL_IMAGE_CACHE;
    static ref ImageCache NULL_IMAGE_CACHE() { jclinit(); return jcell_NULL_IMAGE_CACHE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_IMAGE_CACHE = new ImageCache();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCache()
{
    this.commonStrings = CommonStrings.getInstance();
    this.tsUtil = TsUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "get") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "get").length > 0) alias get = org_allbinary_image_ImageCacheBase.ImageCacheBase.get;
    static if (__traits(hasMember, org_allbinary_image_ImageCacheBase.ImageCacheBase, "getWithKey") && __traits(getOverloads, org_allbinary_image_ImageCacheBase.ImageCacheBase, "getWithKey").length > 0) alias getWithKey = org_allbinary_image_ImageCacheBase.ImageCacheBase.getWithKey;
    

    this()
    {
        this.jfields_ImageCache();
    }
    

    void addListener(JObject renderer)
    {
    }
    

    int getIndex(JObject key)
    {
        GDResources gdResources = GDResources.getInstance();
        string[] resourceStringArray = gdResources.resourceStringArray;
        int size = cast(int) resourceStringArray.length;
        for (int index = 0; index < size; index++) {
            if (resourceStringArray[index] is key) {
                return index;
            }
        }
        this.logUtil.putF(jstr(new StringMaker().append("unable to find key: ").append(StringUtil.getInstance().toString(key))), this, this.commonStrings.RUN);
        throw jthrowable(new JRuntimeException());
    }
    

    override Image get(string caller, int width, int height)
    {
        int foundIndex = this.getIndexWH(width, height);
        Image image = this.getFromAvailable(foundIndex, width, height);
        if (image is NullImage.NULL_IMAGE) {
            this.volume += width * height;
            if (this.volume > 32000) {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage(caller, width, height);
            int[] widths = this.widths;
            if (this.nextIndex > cast(int) widths.length - 1) {
                if (foundIndex == -1) {
                    foundIndex = this.nextIndex;
                    widths[this.nextIndex] = width;
                    this.heights[this.nextIndex] = height;
                    this.nextIndex++;
                }
                this.listOfList[foundIndex].add(image);
            }
        }
        return image;
    }
    

    override Image getWithKey(JObject key)
    {
        Image image = this.getImage(key);
        if (image is NullImage.NULL_IMAGE) {
            ResourceUtil resourceUtil = ResourceUtil.getInstance();
            InputStream resourceInputStream = resourceUtil.getResourceAsStream(jstringOf(key));
            if (resourceInputStream is null) {
                throw jthrowable(new JRuntimeException(jstr(new StringMaker().append("Image resource is not available for key: ").append(StringUtil.getInstance().toString(key)))));
            }
            try {
                image = this.createImageFromInputStream(key, resourceInputStream);
            } catch (JException e) {
                this.logUtil.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF(jstr(new StringMaker().append("InputStream: ").append(StringUtil.getInstance().toString(resourceInputStream))), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET);
                Thread.sleep(100);
                image = this.createImageFromInputStream(key, resourceInputStream);
            }
            if (J2MEUtil.isHTML()) {
            } else {
                resourceInputStream.close();
            }
            this.hashtable.put(key, image);
        }
        return image;
    }
    

    void loadImageForAnimation()
    {
    }
    

    void progressEnded()
    {
    }
    

    void runTask()
    {
    }
    

    bool isLazy()
    {
        return false;
    }
}

