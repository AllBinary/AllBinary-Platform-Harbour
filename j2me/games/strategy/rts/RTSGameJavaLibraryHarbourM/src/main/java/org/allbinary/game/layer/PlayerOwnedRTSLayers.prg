// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS PlayerOwnedRTSLayers INHERIT JObject
   VAR f_rtsLayerList
   METHOD initFields_PlayerOwnedRTSLayers()
   METHOD jinit_PlayerOwnedRTSLayers_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS PlayerOwnedRTSLayers_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerOwnedRTSLayers_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerOwnedRTSLayers_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerOwnedRTSLayers_jstatics
   RETURN Self

METHOD initFields_PlayerOwnedRTSLayers() CLASS PlayerOwnedRTSLayers
   PlayerOwnedRTSLayers_jcls()
    ::f_rtsLayerList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_PlayerOwnedRTSLayers_0() CLASS PlayerOwnedRTSLayers
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerOwnedRTSLayers()
   RETURN Self

    
METHOD toString_0() CLASS PlayerOwnedRTSLayers
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"All: " )
        l_stringBuffer:appendint_1( Self:f_rtsLayerList:size_0() )
        RETURN l_stringBuffer:toString_0()



