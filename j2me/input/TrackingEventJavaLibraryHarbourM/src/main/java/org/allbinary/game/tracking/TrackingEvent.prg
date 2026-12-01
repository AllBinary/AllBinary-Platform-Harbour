// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS TrackingEvent INHERIT AllBinaryEventObject
   VAR f_layerInterface
   METHOD initFields_TrackingEvent()
   METHOD jinit_TrackingEvent_1(l_allBinaryLayerInterface)
   METHOD init_1(l_anyType)
   METHOD getLayerInterface_0()
   METHOD setLayerInterface_1(l_layerInterface)
   METHOD setLayerInterfaceForCircularStaticPool_1(l_layerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS TrackingEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrackingEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackingEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackingEvent_jstatics
   RETURN Self

METHOD initFields_TrackingEvent() CLASS TrackingEvent
   TrackingEvent_jcls()
    ::f_layerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

    
METHOD jinit_TrackingEvent_1(l_allBinaryLayerInterface) CLASS TrackingEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_allBinaryLayerInterface )
        ::initFields_TrackingEvent()
        IF ( ! JR_Eq( l_allBinaryLayerInterface, TrackingEventHandler_jcls():getInstance_0() ) )
            ::setLayerInterface_1( l_allBinaryLayerInterface )
        ENDIF
   RETURN Self

    
METHOD init_1(l_anyType) CLASS TrackingEvent
        ::setSource_1( l_anyType )
    RETURN NIL

    
METHOD getLayerInterface_0() CLASS TrackingEvent
        RETURN Self:f_layerInterface

    
METHOD setLayerInterface_1(l_layerInterface) CLASS TrackingEvent
        Self:f_layerInterface := l_layerInterface
    RETURN NIL

    
METHOD setLayerInterfaceForCircularStaticPool_1(l_layerInterface) CLASS TrackingEvent
        Self:f_layerInterface := l_layerInterface
    RETURN NIL

    
METHOD toString_0() CLASS TrackingEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"TrackingEvent: \n" )
        l_stringBuffer:append_1( e"LayerInterface: " )
        l_stringBuffer:append_1( Self:f_layerInterface:toString_0() )
        RETURN l_stringBuffer:toString_0()



