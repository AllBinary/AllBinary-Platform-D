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
module org_allbinary_string_CommonSeps;

import jall;
static import org_allbinary_logic_string_StringMaker;

class CommonSeps : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    string NEW_LINE = "\n";
    string SEMICOLON = ";";
    string EQUALS = "=";
    string SPACE = " ";
    string COMMA = ",";
    string COLON = ":";
    string PERIOD = ".";
    string UNDERSCORE = "_";
    string COLON_SEP;
    string COMMA_SEP;
    string PARENTHESIS_OPEN = "(";
    string PARENTHESIS_CLOSE = ")";
    string BRACE_OPEN = "{";
    string BRACE_CLOSE = "}";
    string BRACKET_OPEN = "[";
    string BRACKET_CLOSE = "]";
    string DASH = "-";
    string PERCENT = "%";
    string AMPERSAND = "&";
    string FORWARD_SLASH = "/";
    string BACK_SLASH = "\\";
    string QUESTION = "?";
    string QUOTE = "\"";
    string QUOTE_END = "\",";
    string COMMENT = "//";
    string INDENT = "    ";
    private static __gshared CommonSeps jcell_instance;
    private static ref CommonSeps instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CommonSeps();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommonSeps()
{
    this.COLON_SEP = jstr(new StringMaker().append(this.COLON).append(this.SPACE));
    this.COMMA_SEP = jstr(new StringMaker().append(this.COMMA).append(this.SPACE));
}

this()
{
    this.jfields_CommonSeps();
}
    

    static CommonSeps getInstance()
    {
        return CommonSeps.instance;
    }
}

