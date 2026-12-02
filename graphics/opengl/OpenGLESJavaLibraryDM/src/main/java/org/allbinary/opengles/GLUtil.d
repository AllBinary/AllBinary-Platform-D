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
module org_allbinary_opengles_GLUtil;

import jall;
static import java_nio_Buffer;
static import java_nio_ByteBuffer;
static import java_nio_ByteOrder;
static import java_nio_FloatBuffer;

class GLUtil : JObjectBase
{
    alias Buffer = java_nio_Buffer.Buffer;
    alias ByteBuffer = java_nio_ByteBuffer.ByteBuffer;
    alias ByteOrder = java_nio_ByteOrder.ByteOrder;
    alias FloatBuffer = java_nio_FloatBuffer.FloatBuffer;
    private int BYTES_PER_FLOAT = 4;
    FloatBuffer NULL_FLOAT_BUFFER;
    private static __gshared GLUtil jcell_instance;
    private static ref GLUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GLUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GLUtil()
{
    this.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0).asFloatBuffer();
}

this()
{
    this.jfields_GLUtil();
}
    

    static GLUtil getInstance()
    {
        return GLUtil.instance;
    }
    

    FloatBuffer makeFloatBuffer3(float p_a, float p_b, float p_c)
    {
        ByteBuffer b = ByteBuffer.allocateDirect(3 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer makeFloatBuffer4(float p_a, float p_b, float p_c, float p_d)
    {
        ByteBuffer b = ByteBuffer.allocateDirect(4 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer makeFloatBuffer(ByteBuffer byteBuffer)
    {
        ByteBuffer b = ByteBuffer.allocateDirect(byteBuffer.limit() * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        int unsigned;
        float v;
        while (byteBuffer.hasRemaining()) {
            unsigned = (cast(int) (byteBuffer.get())) & 0xFF;
            v = (cast(float) (unsigned)) / 255.0f;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
    }
    

    Buffer position(Buffer buffer, int newPosition)
    {
        return buffer.position(newPosition);
    }
    

    void rotateUVs(float[] uvs, float angleDegrees, float pivotU, float pivotV)
    {
        double angleRad = Math.toRadians(cast(double) (angleDegrees));
        double cosA = Math.cos(angleRad);
        double sinA = Math.sin(angleRad);
        for (int i = 0; i < cast(int) uvs.length; i += 2) {
            float u = uvs[i];
            float v = uvs[i + 1];
            float du = u - pivotU;
            float dv = v - pivotV;
            float ru = cast(float) ((cast(double) (du) * cosA - cast(double) (dv) * sinA)) + pivotU;
            float rv = cast(float) ((cast(double) (du) * sinA + cast(double) (dv) * cosA)) + pivotV;
            uvs[i] = ru;
            uvs[i + 1] = rv;
        }
    }
}

