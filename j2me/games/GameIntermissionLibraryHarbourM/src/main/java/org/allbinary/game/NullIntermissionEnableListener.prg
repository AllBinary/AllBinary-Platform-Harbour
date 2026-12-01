// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS NullIntermissionEnableListener INHERIT JObject
   MESSAGE initFields_NullIntermissionEnableListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullIntermissionEnableListener_0 METHOD jm2()
   METHOD notifyIntermission_1(l_enable)
ENDCLASS

CREATE CLASS NullIntermissionEnableListener_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullIntermissionEnableListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullIntermissionEnableListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullIntermissionEnableListener_jstatics
    ::f_SINGLETON := NullIntermissionEnableListener():jinit_NullIntermissionEnableListener_0()
   RETURN Self

METHOD jm1() CLASS NullIntermissionEnableListener
   NullIntermissionEnableListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NullIntermissionEnableListener
   RETURN " IntermissionEnableListenerInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS NullIntermissionEnableListener_jstatics
        RETURN NullIntermissionEnableListener_jcls():f_SINGLETON

    
METHOD jm2() CLASS NullIntermissionEnableListener
   ::JObject:jinit_JObject_0()
   ::initFields_NullIntermissionEnableListener()
   RETURN Self

    
METHOD notifyIntermission_1(l_enable) CLASS NullIntermissionEnableListener
    RETURN NIL



