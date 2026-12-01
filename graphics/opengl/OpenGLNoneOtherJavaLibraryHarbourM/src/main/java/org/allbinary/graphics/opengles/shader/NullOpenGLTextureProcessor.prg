// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS NullOpenGLTextureProcessor INHERIT JObject
   MESSAGE initFields_NullOpenGLTextureProcessor METHOD jm1()
   METHOD jinit_NullOpenGLTextureProcessor_0()
ENDCLASS

CREATE CLASS NullOpenGLTextureProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullOpenGLTextureProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullOpenGLTextureProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullOpenGLTextureProcessor_jstatics
    ::f_instance := OpenGLObject3dProcessor():jinit_OpenGLObject3dProcessor_0()
   RETURN Self

METHOD jm1() CLASS NullOpenGLTextureProcessor
   NullOpenGLTextureProcessor_jcls()
   RETURN Self

METHOD jinit_NullOpenGLTextureProcessor_0() CLASS NullOpenGLTextureProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_NullOpenGLTextureProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS NullOpenGLTextureProcessor_jstatics
        RETURN NullOpenGLTextureProcessor_jcls():f_instance



