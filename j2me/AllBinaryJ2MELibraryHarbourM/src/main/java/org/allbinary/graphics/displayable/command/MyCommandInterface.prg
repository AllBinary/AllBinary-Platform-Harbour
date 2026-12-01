// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.command
#include "hbclass.ch"

CREATE CLASS MyCommandInterface INHERIT JObject
   METHOD jinit_MyCommandInterface_0()
   METHOD addCommand_1(l_command)
   METHOD removeAllCommands_0()
ENDCLASS

CREATE CLASS MyCommandInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyCommandInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCommandInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCommandInterface_jstatics
   RETURN Self

METHOD jinit_MyCommandInterface_0() CLASS MyCommandInterface
   RETURN Self

    
METHOD addCommand_1(l_command) CLASS MyCommandInterface
   Break( JR_AbstractMethod( "addCommand" ) )
   RETURN NIL

    
METHOD removeAllCommands_0() CLASS MyCommandInterface
   Break( JR_AbstractMethod( "removeAllCommands" ) )
   RETURN NIL



