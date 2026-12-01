// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS OpenGLESGraphics INHERIT Graphics
   VAR f_commonStrings
   VAR f_gl
   METHOD initFields_OpenGLESGraphics()
   METHOD jifaces()
   METHOD jinit_OpenGLESGraphics_0()
   METHOD updateGL_1(l_gl)
   METHOD set_1(l_gl)
   METHOD init_0()
   METHOD update_0()
   METHOD setOrthoginalMode_0()
   METHOD setCameraMode_0()
   METHOD getGl10_0()
   METHOD setFontDebug_2(l_font, l_fontDebug)
ENDCLASS

CREATE CLASS OpenGLESGraphics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGraphics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGraphics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGraphics_jstatics
   RETURN Self

METHOD initFields_OpenGLESGraphics() CLASS OpenGLESGraphics
   OpenGLESGraphics_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_gl := NullGL10_jcls():f_NULL_GL10
   RETURN Self

METHOD jifaces() CLASS OpenGLESGraphics
   RETURN " OpenGLSurfaceChangedInterface GraphicsInterface " + ::Graphics:jifaces()

    
METHOD jinit_OpenGLESGraphics_0() CLASS OpenGLESGraphics
   ::Graphics:jinit_Graphics_0()
   ::initFields_OpenGLESGraphics()
   RETURN Self

    
METHOD updateGL_1(l_gl) CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD set_1(l_gl) CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD init_0() CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD update_0() CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD setOrthoginalMode_0() CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD setCameraMode_0() CLASS OpenGLESGraphics
    RETURN NIL

    
METHOD getGl10_0() CLASS OpenGLESGraphics
        RETURN Self:f_gl

    
METHOD setFontDebug_2(l_font, l_fontDebug) CLASS OpenGLESGraphics
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



