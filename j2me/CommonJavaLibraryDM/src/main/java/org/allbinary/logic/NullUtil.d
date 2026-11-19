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
module org_allbinary_logic_NullUtil;

import jall;

//ActualPlatform
class NullUtil : JObjectBase
{
    JObject NULL_OBJECT;
    string NULL_CLASS;
    JObject[] NULL_OBJECT_ARRAY;
    wchar[] NULL_CHAR_ARRAY;
    byte[] NULL_BYTE_ARRAY;
    short[][] NULL_SHORT_ARRAY_ARRAY;
    int[] NULL_INT_ARRAY;
    int[][] NULL_INT_ARRAY_ARRAY;
    int[][][] NULL_INT_ARRAY_ARRAY_ARRAY;
    float[] NULL_FLOAT_ARRAY;
    private static __gshared NullUtil jcell_instance;
    private static ref NullUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullUtil()
{
    this.NULL_OBJECT = new JObjectBase();
    this.NULL_CLASS = jclassName(this.NULL_OBJECT);
    this.NULL_OBJECT_ARRAY = new JObject[](0);
    this.NULL_CHAR_ARRAY = jnewArray!(wchar[])(0);
    this.NULL_BYTE_ARRAY = new byte[](0);
    this.NULL_SHORT_ARRAY_ARRAY = new short[][](0, 0);
    this.NULL_INT_ARRAY = new int[](0);
    this.NULL_INT_ARRAY_ARRAY = new int[][](0, 0);
    this.NULL_INT_ARRAY_ARRAY_ARRAY = new int[][][](0, 0, 0);
    this.NULL_FLOAT_ARRAY = jnewArray!(float[])(0);
}

this()
{
    this.jfields_NullUtil();
}
    

    static NullUtil getInstance()
    {
        return NullUtil.instance;
    }
}

