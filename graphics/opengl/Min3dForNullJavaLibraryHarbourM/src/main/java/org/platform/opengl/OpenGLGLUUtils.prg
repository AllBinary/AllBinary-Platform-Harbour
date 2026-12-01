// Generated Code Do Not Modify
// package org.platform.opengl
#include "hbclass.ch"

CREATE CLASS OpenGLGLUUtils INHERIT JObject
   METHOD initFields_OpenGLGLUUtils()
   METHOD jinit_OpenGLGLUUtils_0()
   METHOD makeByteBuffer_2(l_bmp, l_flip)
   METHOD texImage2D_8_GL10_String_int_int_76a27586b2(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip)
   METHOD texImage2D_8_GL10_String_int_int_f28194049c(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_bitmap, l_border, l_flip)
   METHOD texImage2D_8(a1, a2, a3, a4, a5, a6, a7, a8)
ENDCLASS

CREATE CLASS OpenGLGLUUtils_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLGLUUtils_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLGLUUtils_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLGLUUtils_jstatics
    ::f_instance := OpenGLGLUUtils():jinit_OpenGLGLUUtils_0()
   RETURN Self

METHOD initFields_OpenGLGLUUtils() CLASS OpenGLGLUUtils
   OpenGLGLUUtils_jcls()
   RETURN Self

METHOD jinit_OpenGLGLUUtils_0() CLASS OpenGLGLUUtils
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLGLUUtils()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLGLUUtils_jstatics
        RETURN OpenGLGLUUtils_jcls():f_instance

    
METHOD makeByteBuffer_2(l_bmp, l_flip) CLASS OpenGLGLUUtils
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD texImage2D_8_GL10_String_int_int_76a27586b2(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_openGLESImage, l_border, l_flip) CLASS OpenGLGLUUtils
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD texImage2D_8_GL10_String_int_int_f28194049c(l_gl, l_glVersion, l_target, l_level, l_generateMipMap, l_bitmap, l_border, l_flip) CLASS OpenGLGLUUtils
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )


METHOD texImage2D_8(a1, a2, a3, a4, a5, a6, a7, a8) CLASS OpenGLGLUUtils
    IF JR_IsA(a1, "GL10") .AND. JR_IsStr(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4) .AND. JR_IsBool(a5) .AND. JR_IsA(a6, "OpenGLESImage") .AND. JR_IsInt(a7) .AND. JR_IsBool(a8)
        RETURN ::texImage2D_8_GL10_String_int_int_76a27586b2(a1, a2, a3, a4, a5, a6, a7, a8)
    ENDIF
    IF JR_IsA(a1, "GL10") .AND. JR_IsStr(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4) .AND. JR_IsBool(a5) .AND. JR_IsA(a6, "OpenGLBitmap") .AND. JR_IsInt(a7) .AND. JR_IsBool(a8)
        RETURN ::texImage2D_8_GL10_String_int_int_f28194049c(a1, a2, a3, a4, a5, a6, a7, a8)
    ENDIF
    RETURN ::texImage2D_8_GL10_String_int_int_76a27586b2(a1, a2, a3, a4, a5, a6, a7, a8)


