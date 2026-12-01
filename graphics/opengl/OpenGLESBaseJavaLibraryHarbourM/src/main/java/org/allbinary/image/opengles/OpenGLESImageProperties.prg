// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageProperties INHERIT JObject
   VAR f_textureID INIT 0
   VAR f_scaleX INIT 0.0
   VAR f_scaleY INIT 0.0
   VAR f_scaleX2 INIT 0.0
   VAR f_scaleY2 INIT 0.0
   VAR f_angle INIT 0
   VAR f_redf INIT 0.0
   VAR f_greenf INIT 0.0
   VAR f_bluef INIT 0.0
   VAR f_alphaf INIT 0.0
   METHOD initFields_OpenGLESImageProperties()
   METHOD jinit_OpenGLESImageProperties_0()
ENDCLASS

CREATE CLASS OpenGLESImageProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESImageProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageProperties_jstatics
   RETURN Self

METHOD initFields_OpenGLESImageProperties() CLASS OpenGLESImageProperties
   OpenGLESImageProperties_jcls()
    ::f_textureID := JR_I32( - ( 1 ) )
    ::f_scaleX := JR_F32( 1.0 )
    ::f_scaleY := JR_F32( 1.0 )
    ::f_scaleX2 := JR_F32( 1.0 )
    ::f_scaleY2 := JR_F32( 1.0 )
    ::f_redf := JR_F32( 1.0 )
    ::f_greenf := JR_F32( 1.0 )
    ::f_bluef := JR_F32( 1.0 )
    ::f_alphaf := JR_F32( 1.0 )
   RETURN Self

METHOD jinit_OpenGLESImageProperties_0() CLASS OpenGLESImageProperties
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageProperties()
   RETURN Self



