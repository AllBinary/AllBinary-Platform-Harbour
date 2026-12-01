// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageProcessor INHERIT JObject
   METHOD initFields_OpenGLESImageProcessor()
   METHOD jinit_OpenGLESImageProcessor_0()
   METHOD translate_3(l_gl, l_translateX, l_translateY)
   METHOD rotate_2(l_gl, l_angle)
   METHOD scale_3(l_gl, l_scaleX, l_scaleY)
   METHOD colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha)
ENDCLASS

CREATE CLASS OpenGLESImageProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESImageProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageProcessor_jstatics
    ::f_instance := OpenGLESImageProcessor():jinit_OpenGLESImageProcessor_0()
   RETURN Self

METHOD initFields_OpenGLESImageProcessor() CLASS OpenGLESImageProcessor
   OpenGLESImageProcessor_jcls()
   RETURN Self

METHOD jinit_OpenGLESImageProcessor_0() CLASS OpenGLESImageProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESImageProcessor_jstatics
        RETURN OpenGLESImageProcessor_jcls():f_instance

    
METHOD translate_3(l_gl, l_translateX, l_translateY) CLASS OpenGLESImageProcessor
        l_gl:glTranslatef_3( l_translateX, l_translateY, 0 )
    RETURN NIL

    
METHOD rotate_2(l_gl, l_angle) CLASS OpenGLESImageProcessor
        l_gl:glRotatef_4( ( - ( l_angle ) ), 0, 0, 1 )
    RETURN NIL

    
METHOD scale_3(l_gl, l_scaleX, l_scaleY) CLASS OpenGLESImageProcessor
        l_gl:glScalef_3( l_scaleX, l_scaleY, 1 )
    RETURN NIL

    
METHOD colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha) CLASS OpenGLESImageProcessor
    RETURN NIL



