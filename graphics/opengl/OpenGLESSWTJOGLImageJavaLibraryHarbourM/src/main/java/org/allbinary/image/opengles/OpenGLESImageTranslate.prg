// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageTranslate INHERIT JObject
   METHOD initFields_OpenGLESImageTranslate()
   METHOD jinit_OpenGLESImageTranslate_0()
   METHOD translate_4(l_gl, l_openGLESImage, l_x, l_y)
   METHOD translate2_2(l_gl, l_openGLESImage)
ENDCLASS

CREATE CLASS OpenGLESImageTranslate_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESImageTranslate_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageTranslate_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageTranslate_jstatics
    ::f_instance := OpenGLESImageTranslate():jinit_OpenGLESImageTranslate_0()
   RETURN Self

METHOD initFields_OpenGLESImageTranslate() CLASS OpenGLESImageTranslate
   OpenGLESImageTranslate_jcls()
   RETURN Self

METHOD jinit_OpenGLESImageTranslate_0() CLASS OpenGLESImageTranslate
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageTranslate()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESImageTranslate_jstatics
        RETURN OpenGLESImageTranslate_jcls():f_instance

    
METHOD translate_4(l_gl, l_openGLESImage, l_x, l_y) CLASS OpenGLESImageTranslate
        l_openGLESImage:f_imageProcessor:translate_3( l_gl, l_x, l_y )
    RETURN NIL

    
METHOD translate2_2(l_gl, l_openGLESImage) CLASS OpenGLESImageTranslate
    RETURN NIL



