// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS OpenGLESGraphicsFactory INHERIT JObject
   METHOD initFields_OpenGLESGraphicsFactory()
   METHOD jinit_OpenGLESGraphicsFactory_0()
   METHOD getOpenGLESGraphicsInstance_0()
ENDCLASS

CREATE CLASS OpenGLESGraphicsFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGraphicsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGraphicsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGraphicsFactory_jstatics
   RETURN Self

METHOD initFields_OpenGLESGraphicsFactory() CLASS OpenGLESGraphicsFactory
   OpenGLESGraphicsFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLESGraphicsFactory_0() CLASS OpenGLESGraphicsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESGraphicsFactory()
   RETURN Self

    
METHOD getOpenGLESGraphicsInstance_0() CLASS OpenGLESGraphicsFactory
        RETURN OpenGLESNullGraphicsFactory_jcls():getInstance_0()



