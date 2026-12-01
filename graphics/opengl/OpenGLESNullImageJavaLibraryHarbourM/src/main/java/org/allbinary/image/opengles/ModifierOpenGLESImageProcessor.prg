// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS ModifierOpenGLESImageProcessor INHERIT OpenGLESImageProcessor
   MESSAGE initFields_ModifierOpenGLESImageProcessor METHOD jm1()
   MESSAGE jinit_ModifierOpenGLESImageProcessor_0 METHOD jm2()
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



