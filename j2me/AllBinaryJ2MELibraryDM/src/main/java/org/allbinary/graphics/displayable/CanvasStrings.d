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
module org_allbinary_graphics_displayable_CanvasStrings;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;

class CanvasStrings : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    string CONSTRUCTOR = "MyCanvas::MyCanvas";
    string PAUSE = "MyCanvas::pause";
    string UN_PAUSE = "MyCanvas::unPause";
    string SET_FULL_SCREEN_MODE = "setFullScreenMode";
    string SIZE_CHANGED = "sizeChanged";
    string SCALED_IMAGES = "scaledImages";
    string PAINT = "paint";
    string ON_DISPLAY_CHANGE_EVENT = "onDisplayChangeEvent";
    string UPDATE_MEASUREMENT = "updateMeasurement";
    string FD_WIDTH = " font/display width: ";
    string FD_HEIGHT = " font/display height: ";
    BasicArrayList EMPTY_CHILD_NAME_LIST;
    string ABOUT = "About";
    string OPTIONS = "Options";
    string FONT_ATLAS = "/font.png";
    string OBJ_MODEL = "_obj";
    string MD2_MODEL = "_md2";
    string _PNG = ".png";
    private static __gshared CanvasStrings jcell_instance;
    private static ref CanvasStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CanvasStrings();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CanvasStrings()
{
    this.EMPTY_CHILD_NAME_LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
}

this()
{
    this.jfields_CanvasStrings();
}
    

    static CanvasStrings getInstance()
    {
        return CanvasStrings.instance;
    }
}

