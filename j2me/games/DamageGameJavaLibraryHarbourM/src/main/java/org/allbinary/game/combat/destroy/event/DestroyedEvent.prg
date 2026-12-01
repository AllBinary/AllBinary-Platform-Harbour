// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
#include "hbclass.ch"

CREATE CLASS DestroyedEvent INHERIT AllBinaryEventObject
   VAR f_allBinaryGameCanvas
   VAR f_allBinaryLayerInterface
   METHOD initFields_DestroyedEvent()
   METHOD jinit_DestroyedEvent_1(l_combatGameCanvas)
   METHOD getAllBinaryGameCanvas_0()
   METHOD getLayerInterface_0()
   METHOD setAllBinaryGameCanvas_1(l_allBinaryGameCanvas)
   METHOD setLayerInterfaceForCircularStaticPool_1(l_allBinaryLayerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS DestroyedEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DestroyedEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyedEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyedEvent_jstatics
   RETURN Self

METHOD initFields_DestroyedEvent() CLASS DestroyedEvent
   DestroyedEvent_jcls()
    ::f_allBinaryGameCanvas := NullGameCanvas_jcls():getInstance_0()
    ::f_allBinaryLayerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

    
METHOD jinit_DestroyedEvent_1(l_combatGameCanvas) CLASS DestroyedEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( DestroyedEventHandler_jcls():getInstance_0() )
        ::initFields_DestroyedEvent()
        ::setAllBinaryGameCanvas_1( l_combatGameCanvas )
   RETURN Self

    
METHOD getAllBinaryGameCanvas_0() CLASS DestroyedEvent
        RETURN Self:f_allBinaryGameCanvas

    
METHOD getLayerInterface_0() CLASS DestroyedEvent
        RETURN Self:f_allBinaryLayerInterface

    
METHOD setAllBinaryGameCanvas_1(l_allBinaryGameCanvas) CLASS DestroyedEvent
        Self:f_allBinaryGameCanvas := l_allBinaryGameCanvas
    RETURN NIL

    
METHOD setLayerInterfaceForCircularStaticPool_1(l_allBinaryLayerInterface) CLASS DestroyedEvent
        Self:f_allBinaryLayerInterface := l_allBinaryLayerInterface
    RETURN NIL

    
METHOD toString_0() CLASS DestroyedEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"DestroyedEvent: \n" )
        l_stringBuffer:append_1( e"AllBinaryLayerInterface: " )
        l_stringBuffer:append_1( Self:f_allBinaryLayerInterface:toString_0() )
        l_stringBuffer:append_1( e"\nAllBinaryGameCanvas: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getAllBinaryGameCanvas_0() ) )
        RETURN l_stringBuffer:toString_0()



