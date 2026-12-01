// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS EmulatorViewInterface INHERIT JObject
   METHOD jinit_EmulatorViewInterface_0()
   METHOD setMidlet_1(l_midlet)
   METHOD onEmulatorInitComplete_1(l_midletActivity)
   METHOD onSetDisplayable_1(l_displayable)
ENDCLASS

CREATE CLASS EmulatorViewInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmulatorViewInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmulatorViewInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmulatorViewInterface_jstatics
   RETURN Self

METHOD jinit_EmulatorViewInterface_0() CLASS EmulatorViewInterface
   RETURN Self

    
METHOD setMidlet_1(l_midlet) CLASS EmulatorViewInterface
   Break( JR_AbstractMethod( "setMidlet" ) )
   RETURN NIL

    
METHOD onEmulatorInitComplete_1(l_midletActivity) CLASS EmulatorViewInterface
   Break( JR_AbstractMethod( "onEmulatorInitComplete" ) )
   RETURN NIL

    
METHOD onSetDisplayable_1(l_displayable) CLASS EmulatorViewInterface
   Break( JR_AbstractMethod( "onSetDisplayable" ) )
   RETURN NIL



