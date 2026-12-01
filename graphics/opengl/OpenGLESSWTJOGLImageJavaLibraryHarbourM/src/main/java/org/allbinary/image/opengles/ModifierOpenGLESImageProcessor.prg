// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS ModifierOpenGLESImageProcessor INHERIT OpenGLESImageProcessor
   MESSAGE initFields_ModifierOpenGLESImageProcessor METHOD jm1()
   MESSAGE jinit_ModifierOpenGLESImageProcessor_0 METHOD jm2()
   METHOD colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha)
ENDCLASS

CREATE CLASS ModifierOpenGLESImageProcessor_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ModifierOpenGLESImageProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModifierOpenGLESImageProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModifierOpenGLESImageProcessor_jstatics
    ::f_instanceC := ModifierOpenGLESImageProcessor():jinit_ModifierOpenGLESImageProcessor_0()
   RETURN Self

METHOD jm1() CLASS ModifierOpenGLESImageProcessor
   ModifierOpenGLESImageProcessor_jcls()
   RETURN Self

METHOD jm2() CLASS ModifierOpenGLESImageProcessor
   ::OpenGLESImageProcessor:jinit_OpenGLESImageProcessor_0()
   ::initFields_ModifierOpenGLESImageProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS ModifierOpenGLESImageProcessor_jstatics
        RETURN ModifierOpenGLESImageProcessor_jcls():f_instanceC

    
METHOD colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha) CLASS ModifierOpenGLESImageProcessor
        l_gl:glColor4f_4( l_red, l_green, l_blue, l_alpha )
    RETURN NIL



