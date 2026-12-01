// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS DisplayableInterface INHERIT JObject
   METHOD jinit_DisplayableInterface_0()
   METHOD addCommand_1(l_cmd)
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD removeCommand_1(l_cmd)
   METHOD setCommandListener_1(l_l)
ENDCLASS

CREATE CLASS DisplayableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayableInterface_jstatics
   RETURN Self

METHOD jinit_DisplayableInterface_0() CLASS DisplayableInterface
   RETURN Self

    
METHOD addCommand_1(l_cmd) CLASS DisplayableInterface
   Break( JR_AbstractMethod( "addCommand" ) )
   RETURN NIL

    
METHOD getHeight_0() CLASS DisplayableInterface
   Break( JR_AbstractMethod( "getHeight" ) )
   RETURN NIL

    
METHOD getWidth_0() CLASS DisplayableInterface
   Break( JR_AbstractMethod( "getWidth" ) )
   RETURN NIL

    
METHOD removeCommand_1(l_cmd) CLASS DisplayableInterface
   Break( JR_AbstractMethod( "removeCommand" ) )
   RETURN NIL

    
METHOD setCommandListener_1(l_l) CLASS DisplayableInterface
   Break( JR_AbstractMethod( "setCommandListener" ) )
   RETURN NIL



