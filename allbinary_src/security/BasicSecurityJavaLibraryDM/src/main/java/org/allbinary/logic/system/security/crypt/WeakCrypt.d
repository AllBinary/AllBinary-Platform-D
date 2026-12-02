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
module org_allbinary_logic_system_security_crypt_WeakCrypt;

import jall;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_crypt_jcehelper_AbCrypt;
static import org_allbinary_logic_system_security_crypt_jcehelper_KeySpecFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_system_security_crypt_DatabaseEncoder;

class WeakCrypt : JObjectBase
{
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbCrypt = org_allbinary_logic_system_security_crypt_jcehelper_AbCrypt.AbCrypt;
    alias KeySpecFactory = org_allbinary_logic_system_security_crypt_jcehelper_KeySpecFactory.KeySpecFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias DatabaseEncoder = org_allbinary_logic_system_security_crypt_DatabaseEncoder.DatabaseEncoder;
    private TsUtil tsUtil;
    private AbCrypt abCrypt;
    private static __gshared string[] jcell_keys;
    private static ref string[] keys() { jclinit(); return jcell_keys; }
    private static __gshared int jcell_KEYMAX;
    static ref int KEYMAX() { jclinit(); return jcell_KEYMAX; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_keys = jtyped(cast(string[])["qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833"]);
    jcell_KEYMAX = cast(int) WeakCrypt.keys.length;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WeakCrypt()
{
    this.tsUtil = TsUtil.getInstance();
    this.abCrypt = new AbCrypt(KeySpecFactory.getInstance_jstatic().DES);
}
    

    this(int key)
    {
        this.jfields_WeakCrypt();
        try {
            this.abCrypt.init_(WeakCrypt.keys[key]);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "SuperCrypt(key)", e);
        }
    }
    

    string encrypt(string value)
    {
        try {
            byte[] crypted = this.abCrypt.encrypt(this.tsUtil.getByteArray(value));
            return DatabaseEncoder.encode(crypted);
        } catch (JException e) {
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e);
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
    

    string decrypt(string value)
    {
        try {
            byte[] decrypted = this.abCrypt.decrypt(DatabaseEncoder.decode(value));
            return JString.newString(decrypted);
        } catch (JException e) {
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return StringUtil.getInstance().EMPTY_STRING;
        }
        return null;
    }
}

