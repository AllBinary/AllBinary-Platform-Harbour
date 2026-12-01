// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS PlatformFormInputMappingFactory INHERIT JObject
   VAR f_logUtil
   VAR f_inputToGameKeyMapping
   MESSAGE initFields_PlatformFormInputMappingFactory METHOD jm1()
   MESSAGE jinit_PlatformFormInputMappingFactory_0 METHOD jm2()
   METHOD getOrCreate_0()
ENDCLASS

CREATE CLASS PlatformFormInputMappingFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlatformFormInputMappingFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformFormInputMappingFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformFormInputMappingFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jm1() CLASS PlatformFormInputMappingFactory
   PlatformFormInputMappingFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_inputToGameKeyMapping := InputToGameKeyMapping_jcls():getNullInstance_0()
   RETURN Self

METHOD jm2() CLASS PlatformFormInputMappingFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformFormInputMappingFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PlatformFormInputMappingFactory_jstatics
        IF ( JR_Eq( PlatformFormInputMappingFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            PlatformFormInputMappingFactory_jcls():f_instance := PlatformFormInputMappingFactory():jinit_PlatformFormInputMappingFactory_0()
        ENDIF
        RETURN PlatformFormInputMappingFactory_jcls():f_instance

    
METHOD getOrCreate_0() CLASS PlatformFormInputMappingFactory
   LOCAL l_pcKeyFactory, l_inputToGameKeyMapping, l_gameKeyFactory, l_basicTouchInputFactory, jvcN70460, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_inputToGameKeyMapping, InputToGameKeyMapping_jcls():getNullInstance_0() ) )
                l_pcKeyFactory := PCKeyFactory_jcls():getInstance_0()
                l_inputToGameKeyMapping := InputToGameKeyMapping():jinit_InputToGameKeyMapping_0()
                l_gameKeyFactory := GameKeyFactory_jcls():getInstance_0()
                l_basicTouchInputFactory := BasicTouchInputFactory_jcls():getInstance_0()
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_pcKeyFactory:f_DPAD_UP )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_pcKeyFactory:f_DPAD_DOWN )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_pcKeyFactory:f_DPAD_LEFT )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_pcKeyFactory:f_DPAD_RIGHT )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_KEY_NUM1, l_pcKeyFactory:f_ENTER )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_UP, l_basicTouchInputFactory:f_UP )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_LEFT, l_basicTouchInputFactory:f_LEFT )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_RIGHT, l_basicTouchInputFactory:f_RIGHT )
                l_inputToGameKeyMapping:add_2( l_gameKeyFactory:f_DOWN, l_basicTouchInputFactory:f_DOWN )
                Self:f_inputToGameKeyMapping := l_inputToGameKeyMapping
            ENDIF
        RECOVER USING jvcN70460
            IF ValType( jvcN70460 ) != "C"
                jvcN70460 := JR_Caught( jvcN70460 )
                IF JR_InstanceOf( jvcN70460, "Exception" )
                l_e := jvcN70460
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
                ELSE
                    Break( jvcN70460 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_inputToGameKeyMapping



