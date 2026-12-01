// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS NullOpenGLProcessorFactory INHERIT JObject
   MESSAGE initFields_NullOpenGLProcessorFactory METHOD jm1()
   METHOD jinit_NullOpenGLProcessorFactory_0()
ENDCLASS

CREATE CLASS NullOpenGLProcessorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullOpenGLProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullOpenGLProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullOpenGLProcessorFactory_jstatics
    ::f_instance := OpenGLProcessor():jinit_OpenGLProcessor_0()
   RETURN Self

METHOD jm1() CLASS NullOpenGLProcessorFactory
   NullOpenGLProcessorFactory_jcls()
   RETURN Self

METHOD jinit_NullOpenGLProcessorFactory_0() CLASS NullOpenGLProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NullOpenGLProcessorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NullOpenGLProcessorFactory_jstatics
        RETURN NullOpenGLProcessorFactory_jcls():f_instance



