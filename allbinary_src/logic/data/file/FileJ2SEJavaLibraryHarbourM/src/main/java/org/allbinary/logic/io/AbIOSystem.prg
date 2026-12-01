// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbIOSystem INHERIT JObject
   VAR f_type
   METHOD initFields_AbIOSystem()
   METHOD jinit_AbIOSystem_0()
   METHOD getType_0()
   METHOD isType_1(l_type)
ENDCLASS

CREATE CLASS AbIOSystem_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbIOSystem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbIOSystem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbIOSystem_jstatics
    ::f_instance := AbIOSystem():jinit_AbIOSystem_0()
   RETURN Self

METHOD initFields_AbIOSystem() CLASS AbIOSystem
   AbIOSystem_jcls()
    ::f_type := e"java.io"
   RETURN Self

METHOD jinit_AbIOSystem_0() CLASS AbIOSystem
   ::JObject:jinit_JObject_0()
   ::initFields_AbIOSystem()
   RETURN Self

    
METHOD getInstance_0() CLASS AbIOSystem_jstatics
        RETURN AbIOSystem_jcls():f_instance

    
METHOD getType_0() CLASS AbIOSystem
        RETURN Self:f_type

    
METHOD isType_1(l_type) CLASS AbIOSystem
        IF ( Self:f_type:compareTo_1( l_type ) == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



