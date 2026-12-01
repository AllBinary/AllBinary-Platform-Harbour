// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockedUtilInterface INHERIT JObject
   METHOD jinit_LockedUtilInterface_0()
   METHOD isLocked_0()
   METHOD isLockedFeature_1(l_lockableFeatrue)
ENDCLASS

CREATE CLASS LockedUtilInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LockedUtilInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockedUtilInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockedUtilInterface_jstatics
   RETURN Self

METHOD jinit_LockedUtilInterface_0() CLASS LockedUtilInterface
   RETURN Self

    
METHOD isLocked_0() CLASS LockedUtilInterface
   Break( JR_AbstractMethod( "isLocked" ) )
   RETURN NIL

    
METHOD isLockedFeature_1(l_lockableFeatrue) CLASS LockedUtilInterface
   Break( JR_AbstractMethod( "isLockedFeature" ) )
   RETURN NIL



