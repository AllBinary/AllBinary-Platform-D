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
module org_allbinary_DisposalUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_string_CommonStrings;
static import org_eclipse_swt_graphics_Resource;
static import org_microemu_device_swt_SwtMutableImage;

class DisposalUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Resource = org_eclipse_swt_graphics_Resource.Resource;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    private CommonStrings commonStrings;
    private static __gshared DisposalUtil jcell_instance;
    private static ref DisposalUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DisposalUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DisposalUtil()
{
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_DisposalUtil();
}
    

    static DisposalUtil getInstance()
    {
        return DisposalUtil.instance;
    }
    

    void disposeImage(Image image)
    {
        if (image is null) {
            return;
        }
        if (image.isMutable()) {
            SwtMutableImage mutableImage = jcast!(SwtMutableImage)(image);
            this.disposeResource(jcast!(Resource)(mutableImage.getImage()));
        } else {
        }
    }
    

    void disposeResource(Resource resource)
    {
        if (!resource.isDisposed()) {
            System.out_println(this.commonStrings.CLOSE);
            resource.dispose();
        }
    }
}

