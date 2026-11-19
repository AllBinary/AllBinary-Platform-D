/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_graphics_opengles_shader_Shader;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;

class Shader : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    string shaderName;
    BasicArrayList shaderStringList;
    string shaderAsString;
    int shaderHandle;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Shader()
{
    this.shaderName = StringUtil.getInstance().EMPTY_STRING;
    this.shaderStringList = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.shaderAsString = StringUtil.getInstance().EMPTY_STRING;
}

this()
{
    this.jfields_Shader();
}
}

