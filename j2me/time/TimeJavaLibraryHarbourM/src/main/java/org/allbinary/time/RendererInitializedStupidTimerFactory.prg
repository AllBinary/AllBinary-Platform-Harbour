// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS RendererInitializedStupidTimerFactory INHERIT JObject
   MESSAGE initFields_RendererInitializedSt_e3f4f5585c METHOD jm1()
   MESSAGE jinit_RendererInitializedStupidT_ecada4a834 METHOD jm2()
ENDCLASS

CREATE CLASS RendererInitializedStupidTimerFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RendererInitializedStupidTimerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RendererInitializedStupidTimerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RendererInitializedStupidTimerFactory_jstatics
    ::f_instance := StupidTimer():jinit_StupidTimer_0()
   RETURN Self

METHOD jm1() CLASS RendererInitializedStupidTimerFactory
   RendererInitializedStupidTimerFactory_jcls()
   RETURN Self

METHOD jm2() CLASS RendererInitializedStupidTimerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RendererInitializedSt_e3f4f5585c()
   RETURN Self

    
METHOD getInstance_0() CLASS RendererInitializedStupidTimerFactory_jstatics
        RETURN RendererInitializedStupidTimerFactory_jcls():f_instance



