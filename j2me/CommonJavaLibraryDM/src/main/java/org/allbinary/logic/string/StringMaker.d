// Generated Code Do Not Modify
module org_allbinary_logic_string_StringMaker;

import jall;

class StringMaker : JObjectBase
{
    private wchar[] charArray;
    private int currentLength;
    

    this()
    {
        this.charArray = jnewArray!(wchar[])(20);
    }
    

    StringMaker append(string string_)
    {
        int stringLength = jlength(string_);
        this.ensureCapacity(this.currentLength + stringLength);
        jstring_getChars(string_, 0, stringLength, this.charArray, this.currentLength);
        this.currentLength += stringLength;
        return this;
    }
    

    StringMaker appendchar(wchar c)
    {
        this.ensureCapacity(this.currentLength + 1);
        this.charArray[this.currentLength++] = c;
        return this;
    }
    

    StringMaker appendCharArray(wchar[] charArray, int start, int end)
    {
        this.ensureCapacity(this.currentLength + (end - start));
        for (int index = start; index < end; index++) {
            this.charArray[this.currentLength++] = charArray[index];
        }
        return this;
    }
    

    StringMaker appendbyte(byte b)
    {
        this.append(Integer.toString(b));
        return this;
    }
    

    StringMaker appendshort(short b)
    {
        this.append(Integer.toString(b));
        return this;
    }
    

    StringMaker appendint(int i)
    {
        this.append(Integer.toString(i));
        return this;
    }
    

    StringMaker appendlong(long l)
    {
        this.append(Long.toString(l));
        return this;
    }
    

    StringMaker appendfloat(float f)
    {
        this.append(Float.toString(f));
        return this;
    }
    

    StringMaker appendboolean(bool bool_)
    {
        if (bool_) {
            this.ensureCapacity(this.currentLength + 4);
            this.charArray[this.currentLength++] = cast(wchar) 't';
            this.charArray[this.currentLength++] = cast(wchar) 'r';
            this.charArray[this.currentLength++] = cast(wchar) 'u';
            this.charArray[this.currentLength++] = cast(wchar) 'e';
        } else {
            this.ensureCapacity(this.currentLength + 5);
            this.charArray[this.currentLength++] = cast(wchar) 'f';
            this.charArray[this.currentLength++] = cast(wchar) 'a';
            this.charArray[this.currentLength++] = cast(wchar) 'l';
            this.charArray[this.currentLength++] = cast(wchar) 's';
            this.charArray[this.currentLength++] = cast(wchar) 'e';
        }
        return this;
    }
    

    void ensureCapacity(int minSize)
    {
        int oldCapacity = cast(int) this.charArray.length;
        if (minSize > oldCapacity) {
            int newCapacity = oldCapacity * 3;
            if (newCapacity < minSize) {
                newCapacity = minSize;
            }
            wchar[] copy = jnewArray!(wchar[])(newCapacity);
            int min = this.min(cast(int) this.charArray.length, newCapacity);
            System.arraycopy(this.charArray, 0, copy, 0, min);
            this.charArray = copy;
        }
    }
    

    int min(int value, int value2)
    {
        return ((value <= value2) ? value : value2);
    }
    

    StringMaker delete_(int start, int end)
    {
        this.currentLength -= (end - start);
        return this;
    }
    

    int length()
    {
        return this.currentLength;
    }
    

    override string toString()
    {
        return JString.newString(this.charArray, 0, this.currentLength);
    }
}

