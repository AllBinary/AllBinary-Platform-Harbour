// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS ScaleFactorFactory INHERIT JObject
   VAR f_DEFAULT_SCALE_FACTOR INIT 0
   VAR f_DEFAULT_SCALE_VALUE INIT 0
   METHOD initFields_ScaleFactorFactory()
   METHOD jinit_ScaleFactorFactory_0()
ENDCLASS

CREATE CLASS ScaleFactorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScaleFactorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScaleFactorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScaleFactorFactory_jstatics
    ::f_instance := ScaleFactorFactory():jinit_ScaleFactorFactory_0()
   RETURN Self

METHOD initFields_ScaleFactorFactory() CLASS ScaleFactorFactory
   ScaleFactorFactory_jcls()
    ::f_DEFAULT_SCALE_FACTOR := 10
    ::f_DEFAULT_SCALE_VALUE := 1024
   RETURN Self

METHOD jinit_ScaleFactorFactory_0() CLASS ScaleFactorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ScaleFactorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ScaleFactorFactory_jstatics
        RETURN ScaleFactorFactory_jcls():f_instance



