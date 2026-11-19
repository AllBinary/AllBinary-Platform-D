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
module org_allbinary_image_ImageTypeUtil;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class ImageTypeUtil : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    string PNG = "png";
    string JPG = "jpg";
    string GIF = "gif";
    private BasicArrayList list;
    private static __gshared ImageTypeUtil jcell_SINGLETON;
    private static ref ImageTypeUtil SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new ImageTypeUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageTypeUtil()
{
    this.list = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_ImageTypeUtil();
        this.list.add(jbox(JPG));
        this.list.add(jbox(GIF));
        this.list.add(jbox(PNG));
    }
    

    bool isSupported(string mediaFileType)
    {
        mediaFileType = jstring_toLowerCase(mediaFileType);
        for (int index = this.list.size() - 1; index >= 0; index--) {
            string name = jstringOf(this.list.get(index));
            if (jstring_compareTo(mediaFileType, name) == 0) {
                return true;
            }
        }
        return false;
    }
    

    static ImageTypeUtil getInstance()
    {
        return ImageTypeUtil.SINGLETON;
    }
}

