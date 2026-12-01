// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS BuildMenuCompositeInterface INHERIT JObject
   METHOD jinit_BuildMenuCompositeInterface_0()
   METHOD getCurrentScrollSelectionForm_0()
   METHOD setCurrentScrollSelectionForm_1(l_currentScrollSelectionForm)
   METHOD getBuildingScrollSelectionForm_0()
ENDCLASS

CREATE CLASS BuildMenuCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildMenuCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildMenuCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildMenuCompositeInterface_jstatics
   RETURN Self

METHOD jinit_BuildMenuCompositeInterface_0() CLASS BuildMenuCompositeInterface
   RETURN Self

    
METHOD getCurrentScrollSelectionForm_0() CLASS BuildMenuCompositeInterface
   Break( JR_AbstractMethod( "getCurrentScrollSelectionForm" ) )
   RETURN NIL

    
METHOD setCurrentScrollSelectionForm_1(l_currentScrollSelectionForm) CLASS BuildMenuCompositeInterface
   Break( JR_AbstractMethod( "setCurrentScrollSelectionForm" ) )
   RETURN NIL

    
METHOD getBuildingScrollSelectionForm_0() CLASS BuildMenuCompositeInterface
   Break( JR_AbstractMethod( "getBuildingScrollSelectionForm" ) )
   RETURN NIL



