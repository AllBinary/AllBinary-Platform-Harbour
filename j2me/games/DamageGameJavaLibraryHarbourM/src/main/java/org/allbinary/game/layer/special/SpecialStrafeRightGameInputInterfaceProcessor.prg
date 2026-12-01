// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialStrafeRightGameInputInter_de1fa59818 INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_SpecialStrafeRightGam_563db176ec METHOD jm1()
   MESSAGE jinit_SpecialStrafeRightGameInpu_bdcd254bc5 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialStrafeRightGameInputInter_de1fa59818_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialStrafeRightGameInputInter_de1fa59818_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialStrafeRightGameInputInter_de1fa59818_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialStrafeRightGameInputInter_de1fa59818_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialStrafeRightGameInputInter_de1fa59818
   SpecialStrafeRightGameInputInter_de1fa59818_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialStrafeRightGameInputInter_de1fa59818
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialStrafeRightGam_563db176ec()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialStrafeRightGameInputInter_de1fa59818
        Self:f_specialGameInputInterface:strafeRight_0()
    RETURN NIL



