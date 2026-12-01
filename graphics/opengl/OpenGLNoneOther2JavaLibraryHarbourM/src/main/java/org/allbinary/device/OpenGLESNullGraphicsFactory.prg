// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS OpenGLESNullGraphicsFactory INHERIT JObject
   MESSAGE initFields_OpenGLESNullGraphicsFactory METHOD jm1()
   METHOD jinit_OpenGLESNullGraphicsFactory_0()
ENDCLASS

CREATE CLASS OpenGLESNullGraphicsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESNullGraphicsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESNullGraphicsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESNullGraphicsFactory_jstatics
    ::f_instance := OpenGLESGraphics():jinit_OpenGLESGraphics_0()
   RETURN Self

METHOD jm1() CLASS OpenGLESNullGraphicsFactory
   OpenGLESNullGraphicsFactory_jcls()
   RETURN Self

METHOD jinit_OpenGLESNullGraphicsFactory_0() CLASS OpenGLESNullGraphicsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESNullGraphicsFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESNullGraphicsFactory_jstatics
        RETURN OpenGLESNullGraphicsFactory_jcls():f_instance



