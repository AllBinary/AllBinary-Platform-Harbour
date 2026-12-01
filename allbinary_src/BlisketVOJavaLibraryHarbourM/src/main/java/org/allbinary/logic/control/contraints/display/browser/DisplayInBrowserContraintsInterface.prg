// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.display.browser
#include "hbclass.ch"

CREATE CLASS DisplayInBrowserContraintsInterface INHERIT JObject
   MESSAGE jinit_DisplayInBrowserContraintsInterface_0 METHOD jm1()
   METHOD isMountable_0()
   METHOD isFrameable_0()
   METHOD isQuickFrameable_0()
   METHOD setMountable_1(l_canBeMounted)
   METHOD setFrameable_1(l_canBeFramed)
   METHOD setQuickFrameable_1(l_canBeQuickFramed)
   METHOD setMountedLink_1(l_mountedLink)
   METHOD getMountedLink_0()
ENDCLASS

CREATE CLASS DisplayInBrowserContraintsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayInBrowserContraintsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayInBrowserContraintsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayInBrowserContraintsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS DisplayInBrowserContraintsInterface
   RETURN Self

    
METHOD isMountable_0() CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "isMountable" ) )
   RETURN NIL

    
METHOD isFrameable_0() CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "isFrameable" ) )
   RETURN NIL

    
METHOD isQuickFrameable_0() CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "isQuickFrameable" ) )
   RETURN NIL

    
METHOD setMountable_1(l_canBeMounted) CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "setMountable" ) )
   RETURN NIL

    
METHOD setFrameable_1(l_canBeFramed) CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "setFrameable" ) )
   RETURN NIL

    
METHOD setQuickFrameable_1(l_canBeQuickFramed) CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "setQuickFrameable" ) )
   RETURN NIL

    
METHOD setMountedLink_1(l_mountedLink) CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "setMountedLink" ) )
   RETURN NIL

    
METHOD getMountedLink_0() CLASS DisplayInBrowserContraintsInterface
   Break( JR_AbstractMethod( "getMountedLink" ) )
   RETURN NIL



