// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS GameTickTimeDelayHelperFactory INHERIT JObject
   MESSAGE initFields_GameTickTimeDelayHelperFactory METHOD jm1()
   MESSAGE jinit_GameTickTimeDelayHelperFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS GameTickTimeDelayHelperFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameTickTimeDelayHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameTickTimeDelayHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameTickTimeDelayHelperFactory_jstatics
    ::f_instance := GameTickTimeDelayHelper():jinit_GameTickTimeDelayHelper_1( JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD jm1() CLASS GameTickTimeDelayHelperFactory
   GameTickTimeDelayHelperFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameTickTimeDelayHelperFactory_jstatics
        RETURN GameTickTimeDelayHelperFactory_jcls():f_instance

    
METHOD jm2() CLASS GameTickTimeDelayHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameTickTimeDelayHelperFactory()
   RETURN Self



