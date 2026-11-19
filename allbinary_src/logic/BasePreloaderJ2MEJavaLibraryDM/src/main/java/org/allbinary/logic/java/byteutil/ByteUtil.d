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
module org_allbinary_logic_java_byteutil_ByteUtil;

import jall;

class ByteUtil : JObjectBase
{
    private static __gshared ByteUtil jcell_instance;
    private static ref ByteUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ByteUtil();
}
    

    static ByteUtil getInstance()
    {
        return ByteUtil.instance;
    }
    

    this()
    {
    }
    

    byte[] xor(byte[] array, byte mask)
    {
        byte[] bytes = new byte[](cast(int) array.length);
        int size = cast(int) array.length;
        int index = 0;
        byte currentByte;
        while (index < size) {
            currentByte = array[index];
            bytes[index] = cast(byte) ((currentByte ^ mask));
            index++;
        }
        return bytes;
    }
    

    byte[] not(byte[] array)
    {
        byte[] bytes = new byte[](cast(int) array.length);
        int size = cast(int) array.length;
        int index = 0;
        while (index < size) {
            bytes[index] = cast(byte) (~array[index]);
            index++;
        }
        return bytes;
    }
    

    byte[] xorByte(byte[] array, int index)
    {
        byte mask = 0;
        if (index == 0) {
            mask = 1;
        }
        if (index == 1) {
            mask = 2;
        }
        if (index == 2) {
            mask = 4;
        }
        if (index == 3) {
            mask = 8;
        }
        if (index == 4) {
            mask = 16;
        }
        if (index == 5) {
            mask = 32;
        }
        if (index == 6) {
            mask = 64;
        }
        if (index == 7) {
            mask = cast(byte) (-127);
        }
        return this.xor(array, mask);
    }
    

    bool compare(byte[] newByteArray, byte[] oldByteArray)
    {
        if (cast(int) newByteArray.length != cast(int) oldByteArray.length) {
            return false;
        } else {
        }
        int size = cast(int) newByteArray.length;
        for (int index = 0; index < size; index++) {
            if (newByteArray[index] != oldByteArray[index]) {
                return false;
            }
        }
        return true;
    }
    

    bool compareWithStats(byte[] newByteArray, int newSize, byte[] oldByteArray, int[] stats)
    {
        if (newSize != cast(int) oldByteArray.length) {
            stats[0] = -1;
            stats[2] = newSize;
            stats[3] = cast(int) oldByteArray.length;
            return false;
        } else {
            stats[0] = newSize;
        }
        stats[1] = 0;
        int size = newSize;
        for (int index = 0; index < size; index++) {
            if (newByteArray[index] != oldByteArray[index]) {
                return false;
            }
            stats[1]++;
        }
        return true;
    }
}

