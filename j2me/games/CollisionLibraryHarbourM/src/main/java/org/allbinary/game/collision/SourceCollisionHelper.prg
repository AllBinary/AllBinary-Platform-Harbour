// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS SourceCollisionHelper INHERIT CollisionHelper
   METHOD initFields_SourceCollisionHelper()
   METHOD jinit_SourceCollisionHelper_1(l_layerInterface)
   METHOD isCollidable_1(l_layerInterface)
ENDCLASS

CREATE CLASS SourceCollisionHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SourceCollisionHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SourceCollisionHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SourceCollisionHelper_jstatics
   RETURN Self

METHOD initFields_SourceCollisionHelper() CLASS SourceCollisionHelper
   SourceCollisionHelper_jcls()
   RETURN Self

    
METHOD jinit_SourceCollisionHelper_1(l_layerInterface) CLASS SourceCollisionHelper
        ::CollisionHelper:jinit_CollisionHelper_1( l_layerInterface )
        ::initFields_SourceCollisionHelper()
   RETURN Self

    
METHOD isCollidable_1(l_layerInterface) CLASS SourceCollisionHelper
        IF ( ! JR_Eq( Self:f_sourceLayerInterface, l_layerInterface ) )
            RETURN .T.
        ENDIF
        RETURN .F.



