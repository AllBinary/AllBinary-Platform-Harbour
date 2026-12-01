// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageDraw INHERIT JObject
   METHOD initFields_OpenGLESImageDraw()
   METHOD jinit_OpenGLESImageDraw_0()
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS OpenGLESImageDraw_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESImageDraw_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageDraw_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageDraw_jstatics
    ::f_instance := OpenGLESImageDraw():jinit_OpenGLESImageDraw_0()
   RETURN Self

METHOD initFields_OpenGLESImageDraw() CLASS OpenGLESImageDraw
   OpenGLESImageDraw_jcls()
   RETURN Self

METHOD jinit_OpenGLESImageDraw_0() CLASS OpenGLESImageDraw
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageDraw()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESImageDraw_jstatics
        RETURN OpenGLESImageDraw_jcls():f_instance

    
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESImageDraw
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESImageDraw
    RETURN NIL



