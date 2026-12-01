// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS GroupInterface INHERIT JObject
   METHOD jinit_GroupInterface_0()
   METHOD getGroupName_0()
   METHOD getGroupId_0()
ENDCLASS

CREATE CLASS GroupInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GroupInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupInterface_jstatics
   RETURN Self

METHOD jinit_GroupInterface_0() CLASS GroupInterface
   RETURN Self

    
METHOD getGroupName_0() CLASS GroupInterface
   Break( JR_AbstractMethod( "getGroupName" ) )
   RETURN NIL

    
METHOD getGroupId_0() CLASS GroupInterface
   Break( JR_AbstractMethod( "getGroupId" ) )
   RETURN NIL



