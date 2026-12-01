// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollisionHelper INHERIT JObject
   VAR f_sourceLayerInterface
   METHOD initFields_CollisionHelper()
   METHOD jinit_CollisionHelper_1(l_sourceLayerInterface)
   METHOD isCollidable_1(l_layerInterface)
   METHOD getOwnerLayerInterface_0()
   METHOD setOwnerLayerInterface_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS CollisionHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollisionHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollisionHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollisionHelper_jstatics
   RETURN Self

METHOD initFields_CollisionHelper() CLASS CollisionHelper
   CollisionHelper_jcls()
   RETURN Self

    
METHOD jinit_CollisionHelper_1(l_sourceLayerInterface) CLASS CollisionHelper
   ::JObject:jinit_JObject_0()
   ::initFields_CollisionHelper()
        Self:f_sourceLayerInterface := l_sourceLayerInterface
   RETURN Self

    
METHOD isCollidable_1(l_layerInterface) CLASS CollisionHelper
        RETURN .T.

    
METHOD getOwnerLayerInterface_0() CLASS CollisionHelper
        RETURN Self:f_sourceLayerInterface

    
METHOD setOwnerLayerInterface_1(l_sourceLayerInterface) CLASS CollisionHelper
        Self:f_sourceLayerInterface := l_sourceLayerInterface
    RETURN NIL



