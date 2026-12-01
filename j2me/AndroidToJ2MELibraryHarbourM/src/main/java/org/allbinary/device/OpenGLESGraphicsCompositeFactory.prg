// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS OpenGLESGraphicsCompositeFactory INHERIT JObject
   VAR f_openGLESGraphicsFactory
   MESSAGE initFields_OpenGLESGraphicsCompositeFactory METHOD jm1()
   MESSAGE jinit_OpenGLESGraphicsCompositeFactory_0 METHOD jm2()
   METHOD set_1(l_openGLESGraphicsFactory)
   METHOD get_0()
ENDCLASS

CREATE CLASS OpenGLESGraphicsCompositeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESGraphicsCompositeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGraphicsCompositeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGraphicsCompositeFactory_jstatics
    ::f_instance := OpenGLESGraphicsCompositeFactory():jinit_OpenGLESGraphicsCompositeFactory_0()
   RETURN Self

METHOD jm1() CLASS OpenGLESGraphicsCompositeFactory
   OpenGLESGraphicsCompositeFactory_jcls()
    ::f_openGLESGraphicsFactory := OpenGLESGraphicsFactory():jinit_OpenGLESGraphicsFactory_0()
   RETURN Self

METHOD jm2() CLASS OpenGLESGraphicsCompositeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESGraphicsCompositeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESGraphicsCompositeFactory_jstatics
        RETURN OpenGLESGraphicsCompositeFactory_jcls():f_instance

    
METHOD set_1(l_openGLESGraphicsFactory) CLASS OpenGLESGraphicsCompositeFactory
        Self:f_openGLESGraphicsFactory := l_openGLESGraphicsFactory
    RETURN NIL

    
METHOD get_0() CLASS OpenGLESGraphicsCompositeFactory
        RETURN Self:f_openGLESGraphicsFactory



