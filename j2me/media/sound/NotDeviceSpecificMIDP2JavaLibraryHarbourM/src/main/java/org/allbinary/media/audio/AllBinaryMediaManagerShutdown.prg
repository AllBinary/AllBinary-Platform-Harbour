// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AllBinaryMediaManagerShutdown INHERIT JObject
   MESSAGE initFields_AllBinaryMediaManagerShutdown METHOD jm1()
   MESSAGE jinit_AllBinaryMediaManagerShutdown_0 METHOD jm2()
ENDCLASS

CREATE CLASS AllBinaryMediaManagerShutdown_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD shutdown_1(l_soundsFactoryInterface)
ENDCLASS

FUNCTION AllBinaryMediaManagerShutdown_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMediaManagerShutdown_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMediaManagerShutdown_jstatics
    ::f_instance := AllBinaryMediaManagerShutdown():jinit_AllBinaryMediaManagerShutdown_0()
   RETURN Self

METHOD jm1() CLASS AllBinaryMediaManagerShutdown
   AllBinaryMediaManagerShutdown_jcls()
   RETURN Self

METHOD jm2() CLASS AllBinaryMediaManagerShutdown
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryMediaManagerShutdown()
   RETURN Self

    
METHOD shutdown_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManagerShutdown_jstatics
   LOCAL l_logUtil, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonStrings:f_START, AllBinaryMediaManagerShutdown_jcls():f_instance, e"shutdown" )
        AllBinaryMediaManager_jcls():shutdown_1( l_soundsFactoryInterface )
    RETURN NIL



