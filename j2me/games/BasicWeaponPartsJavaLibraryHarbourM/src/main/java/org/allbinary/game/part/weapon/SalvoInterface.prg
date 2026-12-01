// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS SalvoInterface INHERIT JObject
   METHOD jinit_SalvoInterface_0()
   METHOD process_3(l_allbinaryLayerManager, l_angle, l_otherAngle)
   METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
ENDCLASS

CREATE CLASS SalvoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SalvoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SalvoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SalvoInterface_jstatics
   RETURN Self

METHOD jinit_SalvoInterface_0() CLASS SalvoInterface
   RETURN Self

    
METHOD process_3(l_allbinaryLayerManager, l_angle, l_otherAngle) CLASS SalvoInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL

    
METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) CLASS SalvoInterface
   Break( JR_AbstractMethod( "processScore" ) )
   RETURN NIL



