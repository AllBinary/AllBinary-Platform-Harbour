// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerEvent INHERIT AllBinaryEventObject
   VAR f_rtsLayer
   METHOD initFields_RTSLayerEvent()
   METHOD jinit_RTSLayerEvent_1(l_rtsLayer)
   METHOD toString_0()
   METHOD getRtsLayer_0()
   METHOD setRtsLayer_1(l_rtsLayer)
ENDCLASS

CREATE CLASS RTSLayerEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerEvent_jstatics
   RETURN Self

METHOD initFields_RTSLayerEvent() CLASS RTSLayerEvent
   RTSLayerEvent_jcls()
    ::f_rtsLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
   RETURN Self

    
METHOD jinit_RTSLayerEvent_1(l_rtsLayer) CLASS RTSLayerEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_rtsLayer )
        ::initFields_RTSLayerEvent()
   RETURN Self

    
METHOD toString_0() CLASS RTSLayerEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"RTSLayerEvent: \n" )
        l_stringBuffer:append_1( e"RTSLayer: " )
        l_stringBuffer:append_1( ::getRtsLayer_0():toString_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD getRtsLayer_0() CLASS RTSLayerEvent
        RETURN Self:f_rtsLayer

    
METHOD setRtsLayer_1(l_rtsLayer) CLASS RTSLayerEvent
        Self:f_rtsLayer := l_rtsLayer
    RETURN NIL



