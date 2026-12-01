// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerPlacementType INHERIT JObject
   VAR f_type INIT 0
   METHOD initFields_LayerPlacementType()
   METHOD jinit_LayerPlacementType_1(l_type)
   METHOD getType_0()
   METHOD setType_1(l_type)
ENDCLASS

CREATE CLASS LayerPlacementType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerPlacementType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPlacementType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPlacementType_jstatics
   RETURN Self

METHOD initFields_LayerPlacementType() CLASS LayerPlacementType
   LayerPlacementType_jcls()
   RETURN Self

    
METHOD jinit_LayerPlacementType_1(l_type) CLASS LayerPlacementType
   ::JObject:jinit_JObject_0()
   ::initFields_LayerPlacementType()
        Self:f_type := l_type
   RETURN Self

    
METHOD getType_0() CLASS LayerPlacementType
        RETURN Self:f_type

    
METHOD setType_1(l_type) CLASS LayerPlacementType
        Self:f_type := l_type
    RETURN NIL



