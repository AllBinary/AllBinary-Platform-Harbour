// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS MultipassState INHERIT JObject
   VAR f_step INIT 0
   VAR f_iteration INIT 0
   VAR f_iteration2 INIT 0
   METHOD initFields_MultipassState()
   METHOD jinit_MultipassState_0()
ENDCLASS

CREATE CLASS MultipassState_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassState_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassState_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassState_jstatics
   RETURN Self

METHOD initFields_MultipassState() CLASS MultipassState
   MultipassState_jcls()
   RETURN Self

METHOD jinit_MultipassState_0() CLASS MultipassState
   ::JObject:jinit_JObject_0()
   ::initFields_MultipassState()
   RETURN Self



