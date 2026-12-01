// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESDeviceImageTranslate INHERIT OpenGLESImageTranslate
   VAR f_translateX INIT 0.0
   VAR f_translateY INIT 0.0
   VAR f_translateX2 INIT 0.0
   VAR f_translateY2 INIT 0.0
   MESSAGE initFields_OpenGLESDeviceImageTranslate METHOD jm1()
   MESSAGE jinit_OpenGLESDeviceImageTranslate_0 METHOD jm2()
   METHOD translate_4(l_gl, l_openGLESImage, l_x, l_y)
   METHOD translate2_2(l_gl, l_openGLESImage)
ENDCLASS

CREATE CLASS OpenGLESDeviceImageTranslate_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESDeviceImageTranslate_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESDeviceImageTranslate_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESDeviceImageTranslate_jstatics
   RETURN Self

METHOD jm1() CLASS OpenGLESDeviceImageTranslate
   OpenGLESDeviceImageTranslate_jcls()
    ::f_translateX := JR_F32( 0.0 )
    ::f_translateY := JR_F32( 0.0 )
    ::f_translateX2 := JR_F32( 0.0 )
    ::f_translateY2 := JR_F32( 0.0 )
   RETURN Self

METHOD jm2() CLASS OpenGLESDeviceImageTranslate
   ::OpenGLESImageTranslate:jinit_OpenGLESImageTranslate_0()
   ::initFields_OpenGLESDeviceImageTranslate()
   RETURN Self

    
METHOD translate_4(l_gl, l_openGLESImage, l_x, l_y) CLASS OpenGLESDeviceImageTranslate
        l_openGLESImage:f_imageProcessor:translate_3( l_gl, JR_F32( ::f_translateX + (JR_F32( l_openGLESImage:f_openGLESImageProperties:f_scaleX * l_x )) ), JR_F32( ::f_translateY + (JR_F32( l_openGLESImage:f_openGLESImageProperties:f_scaleY * l_y )) ) )
    RETURN NIL

    
METHOD translate2_2(l_gl, l_openGLESImage) CLASS OpenGLESDeviceImageTranslate
        l_openGLESImage:f_imageProcessor:translate_3( l_gl, ::f_translateX2, ::f_translateY2 )
    RETURN NIL



