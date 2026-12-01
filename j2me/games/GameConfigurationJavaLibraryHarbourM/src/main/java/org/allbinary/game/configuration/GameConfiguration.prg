// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfiguration INHERIT JObject
   VAR f_name
   VAR f_defaultValue
   VAR f_value
   VAR f_minValue
   VAR f_maxValue
   VAR f_modifiable
   METHOD initFields_GameConfiguration()
   METHOD jinit_GameConfiguration_4(l_name, l_defaultValue, l_minValue, l_maxValue)
   METHOD setValue_1(l_value)
   METHOD getValue_0()
   METHOD setMaxValue_1(l_maxValue)
   METHOD getMaxValue_0()
   METHOD setMinValue_1(l_minValue)
   METHOD getMinValue_0()
   METHOD setName_1(l_name)
   METHOD getName_0()
   METHOD setDefaultValue_1(l_defaultValue)
   METHOD getDefaultValue_0()
   METHOD setDefault_0()
   METHOD toString_0()
   METHOD setModifiable_1(l_modifiable)
   METHOD isModifiable_0()
ENDCLASS

CREATE CLASS GameConfiguration_jstatics
   VAR f_MIN_VALUE
   METHOD jclinit()
ENDCLASS

FUNCTION GameConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfiguration_jstatics
    ::f_MIN_VALUE := Integer_jcls():f_MIN_VALUE
   RETURN Self

METHOD initFields_GameConfiguration() CLASS GameConfiguration
   GameConfiguration_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_defaultValue := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
    ::f_value := GameConfiguration_jcls():f_MIN_VALUE
    ::f_minValue := Self:f_defaultValue
    ::f_maxValue := Self:f_defaultValue
    ::f_modifiable := BooleanFactory_jcls():getInstance_0():f_TRUE
   RETURN Self

    
METHOD jinit_GameConfiguration_4(l_name, l_defaultValue, l_minValue, l_maxValue) CLASS GameConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_GameConfiguration()
        ::setName_1( l_name )
        ::setDefaultValue_1( l_defaultValue )
        Self:f_value := ::getDefaultValue_0()
        ::setMinValue_1( l_minValue )
        ::setMaxValue_1( l_maxValue )
        GameConfigurationSingleton_jcls():getInstance_0():getHashtable_0():put_2( ::getName_0(), Self )
   RETURN Self

    
METHOD setValue_1(l_value) CLASS GameConfiguration
   LOCAL l_oldValue
        IF ( ! JR_Eq( Self:f_value, l_value ) )
            l_oldValue := Self:f_value
            Self:f_value := l_value
            GameFeatureEventHandler_jcls():getInstance_0():fireEvent_1( GameFeatureEvent():jinit_GameFeatureEvent_2( Self, StringMaker():jinit_StringMaker_0():append_1( Self:f_name ):append_1( e" value: from: " ):appendint_1( l_oldValue:intValue_0() ):append_1( e" to " ):appendint_1( Self:f_value:intValue_0() ):toString_0() ) )
        ENDIF
    RETURN NIL

    
METHOD getValue_0() CLASS GameConfiguration
        RETURN Self:f_value

    
METHOD setMaxValue_1(l_maxValue) CLASS GameConfiguration
        Self:f_maxValue := l_maxValue
    RETURN NIL

    
METHOD getMaxValue_0() CLASS GameConfiguration
        RETURN Self:f_maxValue

    
METHOD setMinValue_1(l_minValue) CLASS GameConfiguration
        Self:f_minValue := l_minValue
    RETURN NIL

    
METHOD getMinValue_0() CLASS GameConfiguration
        RETURN Self:f_minValue

    
METHOD setName_1(l_name) CLASS GameConfiguration
        Self:f_name := l_name
    RETURN NIL

    
METHOD getName_0() CLASS GameConfiguration
        RETURN Self:f_name

    
METHOD setDefaultValue_1(l_defaultValue) CLASS GameConfiguration
        Self:f_defaultValue := l_defaultValue
    RETURN NIL

    
METHOD getDefaultValue_0() CLASS GameConfiguration
        RETURN Self:f_defaultValue

    
METHOD setDefault_0() CLASS GameConfiguration
        ::setValue_1( ::getDefaultValue_0() )
    RETURN NIL

    
METHOD toString_0() CLASS GameConfiguration
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Name: " )
        l_stringBuffer:append_1( Self:f_name )
        l_stringBuffer:append_1( e" Min: " )
        l_stringBuffer:appendint_1( ::getMinValue_0():intValue_0() )
        l_stringBuffer:append_1( e" Max: " )
        l_stringBuffer:appendint_1( ::getMaxValue_0():intValue_0() )
        l_stringBuffer:append_1( e" Value: " )
        l_stringBuffer:appendint_1( ::getValue_0():intValue_0() )
        l_stringBuffer:append_1( e" Default: " )
        l_stringBuffer:appendint_1( ::getDefaultValue_0():intValue_0() )
        l_stringBuffer:append_1( e" Modifiable: " )
        l_stringBuffer:appendboolean_1( ::isModifiable_0():booleanValue_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD setModifiable_1(l_modifiable) CLASS GameConfiguration
        Self:f_modifiable := l_modifiable
    RETURN NIL

    
METHOD isModifiable_0() CLASS GameConfiguration
        RETURN Self:f_modifiable



