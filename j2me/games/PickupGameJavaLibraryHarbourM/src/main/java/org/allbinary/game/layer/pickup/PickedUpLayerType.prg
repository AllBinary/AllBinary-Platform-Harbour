// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerType INHERIT JObject
   VAR f_name
   METHOD initFields_PickedUpLayerType()
   METHOD jinit_PickedUpLayerType_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PickedUpLayerType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickedUpLayerType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerType_jstatics
   RETURN Self

METHOD initFields_PickedUpLayerType() CLASS PickedUpLayerType
   PickedUpLayerType_jcls()
   RETURN Self

    
METHOD jinit_PickedUpLayerType_1(l_name) CLASS PickedUpLayerType
   ::JObject:jinit_JObject_0()
   ::initFields_PickedUpLayerType()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS PickedUpLayerType
        RETURN Self:f_name



