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
module org_allbinary_graphics_form_FormTypeFactory;

import jall;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_form_FormType;

class FormTypeFactory : JObjectBase
{
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    string UNK = "Unknown FormType";
    FormType NULL_FORM_TYPE;
    FormType TEMP_HORIZONTAL_FORM;
    FormType HORIZONTAL_FORM;
    FormType VERTICAL_CENTER_FORM;
    private static __gshared FormTypeFactory jcell_instance;
    private static ref FormTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FormTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FormTypeFactory()
{
    this.NULL_FORM_TYPE = new FormType(StringUtil.getInstance().NULL_STRING);
    this.TEMP_HORIZONTAL_FORM = new FormType("TempHorizontal");
    this.HORIZONTAL_FORM = new FormType("Horizontal");
    this.VERTICAL_CENTER_FORM = new FormType("Vertical");
}

this()
{
    this.jfields_FormTypeFactory();
}
    

    static FormTypeFactory getInstance()
    {
        return FormTypeFactory.instance;
    }
    

    FormType getFormType()
    {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        FormType formType;
        if (displayInfo.isPortrait()) {
            formType = this.VERTICAL_CENTER_FORM;
        } else {
            formType = this.HORIZONTAL_FORM;
        }
        return formType;
    }
}

