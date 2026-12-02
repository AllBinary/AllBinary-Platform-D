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
module org_allbinary_graphics_opengles_renderer_EmulatorCustomRenderer;

import jall;
static import javax_microedition_khronos_egl_EGLConfig;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_emulator_InitEmulatorFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_graphics_opengles_renderer_RendererStrings;

class EmulatorCustomRenderer : JObjectBase
{
    alias EGLConfig = javax_microedition_khronos_egl_EGLConfig.EGLConfig;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias InitEmulatorFactory = org_allbinary_emulator_InitEmulatorFactory.InitEmulatorFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias RendererStrings = org_allbinary_graphics_opengles_renderer_RendererStrings.RendererStrings;
    LogUtil logUtil;
    CommonStrings commonStrings;
    RendererStrings renderStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_EmulatorCustomRenderer()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.renderStrings = RendererStrings.getInstance();
}

this()
{
    this.jfields_EmulatorCustomRenderer();
}
    

    void onSurfaceCreated(GL10 gl, EGLConfig eglConfig)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        InitEmulatorFactory initEmulatorFactory = InitEmulatorFactory.getInstance();
        if (!initEmulatorFactory.isInitEmulator()) {
            try {
                string WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!initEmulatorFactory.isInitEmulator()) {
                    PreLogUtil.put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    Thread.sleep(180);
                }
            } catch (JException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
        }
    }
}

