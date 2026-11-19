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
module org_allbinary_game_configuration_GameConfigurationTextInput;

import jall;
static import javax_microedition_lcdui_TextField;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashtable;

class GameConfigurationTextInput : JObjectBase
{
    alias TextField = javax_microedition_lcdui_TextField.TextField;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    private string label;
    private string text;
    private static __gshared ABHashtable jcell_hashtable;
    private static ref ABHashtable hashtable() { jclinit(); return jcell_hashtable; }
    private static __gshared GameConfigurationTextInput jcell_SIMULATOR_IP;
    static ref GameConfigurationTextInput SIMULATOR_IP() { jclinit(); return jcell_SIMULATOR_IP; }
    private static __gshared GameConfigurationTextInput jcell_SIMULATOR_PORT;
    static ref GameConfigurationTextInput SIMULATOR_PORT() { jclinit(); return jcell_SIMULATOR_PORT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_hashtable = StdUtil.getInstance().createHashtable();
    jcell_SIMULATOR_IP = new GameConfigurationTextInput("IP: ", "192.168.1.3");
    jcell_SIMULATOR_PORT = new GameConfigurationTextInput("Port: ", "8010");
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameConfigurationTextInput()
{
    this.label = StringUtil.getInstance().EMPTY_STRING;
    this.text = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string label, string text)
    {
        this.jfields_GameConfigurationTextInput();
        this.setText(text);
        this.setLabel(label);
        GameConfigurationTextInput.hashtable.put(this.getLabel(), this);
    }
    

    static void update(TextField textField)
    {
        JObject anyType = textField.getLabel();
        GameConfigurationTextInput gameConfigurationTextInput = jcast!(GameConfigurationTextInput)(GameConfigurationTextInput.hashtable.get(anyType));
        gameConfigurationTextInput.setText(textField.getString());
    }
    

    void setText(string text)
    {
        this.text = text;
    }
    

    string getText()
    {
        return this.text;
    }
    

    void setLabel(string label)
    {
        this.label = label;
    }
    

    string getLabel()
    {
        return this.label;
    }
    

    static ABHashtable getHashtable()
    {
        return GameConfigurationTextInput.hashtable;
    }
}

