// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS BasicLayerPlacement INHERIT JObject
   VAR f_layerType
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_BasicLayerPlacement()
   METHOD jinit_BasicLayerPlacement_3(l_layerType, l_width, l_height)
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD getLayerType_0()
   METHOD setLayerType_1(l_layerType)
ENDCLASS

CREATE CLASS BasicLayerPlacement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicLayerPlacement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicLayerPlacement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicLayerPlacement_jstatics
   RETURN Self

METHOD initFields_BasicLayerPlacement() CLASS BasicLayerPlacement
   BasicLayerPlacement_jcls()
   RETURN Self

    
METHOD jinit_BasicLayerPlacement_3(l_layerType, l_width, l_height) CLASS BasicLayerPlacement
   ::JObject:jinit_JObject_0()
   ::initFields_BasicLayerPlacement()
        Self:f_layerType := l_layerType
        Self:f_width := l_width
        Self:f_height := l_height
   RETURN Self

    
METHOD getWidth_0() CLASS BasicLayerPlacement
        RETURN Self:f_width

    
METHOD getHeight_0() CLASS BasicLayerPlacement
        RETURN Self:f_height

    
METHOD getLayerType_0() CLASS BasicLayerPlacement
        RETURN Self:f_layerType

    
METHOD setLayerType_1(l_layerType) CLASS BasicLayerPlacement
        Self:f_layerType := l_layerType
    RETURN NIL



