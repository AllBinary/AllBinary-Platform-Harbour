// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS OpenGLBitmapConfig INHERIT JObject
   VAR f_bitmapConfig
   METHOD initFields_OpenGLBitmapConfig()
   METHOD jinit_OpenGLBitmapConfig_1(l_bitmapConfig)
ENDCLASS

CREATE CLASS OpenGLBitmapConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLBitmapConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLBitmapConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLBitmapConfig_jstatics
   RETURN Self

METHOD initFields_OpenGLBitmapConfig() CLASS OpenGLBitmapConfig
   OpenGLBitmapConfig_jcls()
   RETURN Self

    
METHOD jinit_OpenGLBitmapConfig_1(l_bitmapConfig) CLASS OpenGLBitmapConfig
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLBitmapConfig()
        Self:f_bitmapConfig := l_bitmapConfig
   RETURN Self



