// Generated Code Do Not Modify
// package org.allbinary.game.ai
#include "hbclass.ch"

CREATE CLASS BasicAI INHERIT ArtificialIntelligence
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameKeyEventFactory
   VAR f_ownerLayerInterface
   VAR f_gameInput
   VAR f_lastKey INIT 0
   METHOD initFields_BasicAI()
   METHOD jifaces()
   METHOD jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD processKeyAI_1(l_key)
   METHOD setLastKey_1(l_lastKey)
   METHOD getLastKey_0()
   METHOD getOwnerLayerInterface_0()
   METHOD getGameInput_0()
   METHOD getName_0()
   METHOD toString_0()
   METHOD getSourceId_0()
ENDCLASS

CREATE CLASS BasicAI_jstatics
   VAR f_AI_VISITOR
   VAR f_ID
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAI_jstatics
    ::f_AI_VISITOR := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 )
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 1 )
   RETURN Self

METHOD initFields_BasicAI() CLASS BasicAI
   BasicAI_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_gameKeyEventFactory := GameKeyEventFactory_jcls():getInstance_0()
    ::f_lastKey := JR_I32( - ( 1 ) )
   RETURN Self

METHOD jifaces() CLASS BasicAI
   RETURN " GameKeyEventSourceInterface " + ::ArtificialIntelligence:jifaces()

    
METHOD jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput) CLASS BasicAI
   ::ArtificialIntelligence:jinit_ArtificialIntelligence_0()
   ::initFields_BasicAI()
        Self:f_ownerLayerInterface := l_ownerLayerInterface
        Self:f_gameInput := l_gameInput
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS BasicAI
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD processKeyAI_1(l_key) CLASS BasicAI
        IF ( l_key != JR_I32( - ( 1 ) ) )
            Self:f_gameInput:add_1( Self:f_gameKeyEventFactory:getInstanceForKey_2( Self, l_key ) )
        ENDIF
    RETURN NIL

    
METHOD setLastKey_1(l_lastKey) CLASS BasicAI
        Self:f_lastKey := l_lastKey
    RETURN NIL

    
METHOD getLastKey_0() CLASS BasicAI
        RETURN Self:f_lastKey

    
METHOD getOwnerLayerInterface_0() CLASS BasicAI
        RETURN Self:f_ownerLayerInterface

    
METHOD getGameInput_0() CLASS BasicAI
        RETURN Self:f_gameInput

    
METHOD getName_0() CLASS BasicAI
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD toString_0() CLASS BasicAI
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( e" LastKey: " )
        l_stringBuffer:append_1( CanvasUtil_jcls():getKeyName_1( ::getLastKey_0() ) )
        RETURN l_stringBuffer:toString_0()

    
METHOD getSourceId_0() CLASS BasicAI
        RETURN 1



