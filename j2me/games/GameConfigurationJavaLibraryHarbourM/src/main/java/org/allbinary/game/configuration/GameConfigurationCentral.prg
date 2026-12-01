// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfigurationCentral INHERIT JObject
   VAR f_logUtil
   VAR f_SCALE
   VAR f_ORIENTATION
   VAR f_SENSOR_UPDATE_RATE
   VAR f_VIBRATION
   VAR f_CHALLENGE_LEVEL
   VAR f_COLLIDE_DAMAGE
   VAR f_DURABILITY_CHALLENGE_LEVEL
   VAR f_SPEED_CHALLENGE_LEVEL
   VAR f_ATTACK_CHALLENGE_LEVEL
   VAR f_CONTROL_LEVEL
   VAR f_PLAYER_INPUT_WAIT
   VAR f_SPEED
   VAR f_SOUND_VOLUME
   VAR f_MAX_GAME_OBJECTS
   VAR f_MAX_LAYERS
   VAR f_gameControlFidelity INIT 0
   METHOD initFields_GameConfigurationCentral()
   METHOD jinit_GameConfigurationCentral_0()
   METHOD load_1(l_abeClientInformation)
   METHOD setGameControlFidelity_1(l_gameControlFidelity)
   METHOD getGameControlFidelity_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameConfigurationCentral_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameConfigurationCentral_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationCentral_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationCentral_jstatics
    ::f_SINGLETON := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GameConfigurationCentral() CLASS GameConfigurationCentral
   GameConfigurationCentral_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameControlFidelity := 36
   RETURN Self

    
METHOD getInstance_0() CLASS GameConfigurationCentral_jstatics
        IF ( JR_Eq( GameConfigurationCentral_jcls():f_SINGLETON, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GameConfigurationCentral_jcls():f_SINGLETON := GameConfigurationCentral():jinit_GameConfigurationCentral_0()
        ENDIF
        RETURN GameConfigurationCentral_jcls():f_SINGLETON

    
METHOD jinit_GameConfigurationCentral_0() CLASS GameConfigurationCentral
   LOCAL l_smallIntegerSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameConfigurationCentral()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        Self:f_SCALE := GameConfiguration():jinit_GameConfiguration_4( e"Scale", l_smallIntegerSingletonFactory:getAt_1( 2 ), l_smallIntegerSingletonFactory:getAt_1( 2 ), l_smallIntegerSingletonFactory:getAt_1( 3 ) )
        Self:f_ORIENTATION := GameConfiguration():jinit_GameConfiguration_4( e"Orientation", l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 8 ) )
        Self:f_SENSOR_UPDATE_RATE := GameConfiguration():jinit_GameConfiguration_4( e"Sensor Update Rate", l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 3 ) )
        Self:f_VIBRATION := GameConfiguration():jinit_GameConfiguration_4( e"Vibration", l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 3 ) )
        Self:f_CHALLENGE_LEVEL := GameConfiguration():jinit_GameConfiguration_4( e"Global Challenge Level", l_smallIntegerSingletonFactory:getAt_1( 3 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_COLLIDE_DAMAGE := GameConfiguration():jinit_GameConfiguration_4( e"Collide Damage Challenge Level", l_smallIntegerSingletonFactory:getAt_1( 3 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_DURABILITY_CHALLENGE_LEVEL := GameConfiguration():jinit_GameConfiguration_4( e"Enemy Durability Challenge Level", l_smallIntegerSingletonFactory:getAt_1( 3 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_SPEED_CHALLENGE_LEVEL := GameConfiguration():jinit_GameConfiguration_4( e"Enemy Speed Challenge Level", l_smallIntegerSingletonFactory:getAt_1( 3 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_ATTACK_CHALLENGE_LEVEL := GameConfiguration():jinit_GameConfiguration_4( e"Enemy Attack Challenge Level", l_smallIntegerSingletonFactory:getAt_1( 3 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_CONTROL_LEVEL := GameConfiguration():jinit_GameConfiguration_4( e"Control Fidelity", l_smallIntegerSingletonFactory:getAt_1( 5 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_PLAYER_INPUT_WAIT := GameConfiguration():jinit_GameConfiguration_4( e"Input Wait", l_smallIntegerSingletonFactory:getAt_1( 5 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_SPEED := GameConfiguration():jinit_GameConfiguration_4( e"Game Speed (Device Specific)", l_smallIntegerSingletonFactory:getAt_1( 5 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_SOUND_VOLUME := GameConfiguration():jinit_GameConfiguration_4( e"Sound Volume", l_smallIntegerSingletonFactory:getAt_1( 6 ), l_smallIntegerSingletonFactory:getAt_1( 0 ), l_smallIntegerSingletonFactory:getAt_1( 10 ) )
        Self:f_MAX_GAME_OBJECTS := GameConfiguration():jinit_GameConfiguration_4( e"Max Game Objects", l_smallIntegerSingletonFactory:getAt_1( 20 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 50 ) )
        Self:f_MAX_LAYERS := GameConfiguration():jinit_GameConfiguration_4( e"Max Layers", l_smallIntegerSingletonFactory:getAt_1( 20 ), l_smallIntegerSingletonFactory:getAt_1( 1 ), l_smallIntegerSingletonFactory:getAt_1( 50 ) )
   RETURN Self

    
METHOD load_1(l_abeClientInformation) CLASS GameConfigurationCentral
   LOCAL l_commonStrings, l_smallIntegerSingletonFactory, l_keyValuePersistance, l_list, l_hashtable, l_anyType, l_value, jvcN72314, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
            l_keyValuePersistance := GameConfigurationPersistanceSingleton_jcls():getInstance_0()
            l_keyValuePersistance:clear_0()
            l_keyValuePersistance:loadAll_1( l_abeClientInformation )
            l_list := l_keyValuePersistance:getIds_0()
            IF ( l_list:size_0() > 0 )
                l_hashtable := l_keyValuePersistance:get_1( 0 )
                l_anyType := Self:f_SCALE:getName_0()
                l_value := l_hashtable:get_1( l_anyType )
                Self:f_SCALE:setValue_1( l_smallIntegerSingletonFactory:getAt_1( Integer_jcls():valueOf_1( l_value ):intValue_0() ) )
            ELSE
                Self:f_logUtil:putF_3( e"No Game Configuration To Load", Self, l_commonStrings:f_LOAD )
            ENDIF
        RECOVER USING jvcN72314
            IF ValType( jvcN72314 ) != "C"
                jvcN72314 := JR_Caught( jvcN72314 )
                IF JR_InstanceOf( jvcN72314, "Exception" )
                l_e := jvcN72314
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_LOAD, l_e )
                ELSE
                    Break( jvcN72314 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setGameControlFidelity_1(l_gameControlFidelity) CLASS GameConfigurationCentral
        Self:f_gameControlFidelity := l_gameControlFidelity
    RETURN NIL

    
METHOD getGameControlFidelity_0() CLASS GameConfigurationCentral
        RETURN Self:f_gameControlFidelity

    
METHOD toString_0() CLASS GameConfigurationCentral
   LOCAL l_stringBuffer, l_commonStrings
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonStrings := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_SCALE:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_SCALE:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_ORIENTATION:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_ORIENTATION:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_SENSOR_UPDATE_RATE:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_SENSOR_UPDATE_RATE:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_VIBRATION:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_VIBRATION:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_CHALLENGE_LEVEL:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_CHALLENGE_LEVEL:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_COLLIDE_DAMAGE:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_COLLIDE_DAMAGE:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_DURABILITY_CHALLENGE_LEVEL:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_DURABILITY_CHALLENGE_LEVEL:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_SPEED_CHALLENGE_LEVEL:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_SPEED_CHALLENGE_LEVEL:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_ATTACK_CHALLENGE_LEVEL:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_ATTACK_CHALLENGE_LEVEL:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_CONTROL_LEVEL:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_CONTROL_LEVEL:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_SPEED:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_SPEED:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_MAX_GAME_OBJECTS:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_MAX_GAME_OBJECTS:getValue_0():intValue_0() )
        l_stringBuffer:append_1( l_commonStrings:f_COMMA_SEP )
        l_stringBuffer:append_1( Self:f_MAX_LAYERS:getName_0() )
        l_stringBuffer:append_1( l_commonStrings:f_EQUALS )
        l_stringBuffer:appendint_1( Self:f_MAX_LAYERS:getValue_0():intValue_0() )
        RETURN l_stringBuffer:toString_0()



