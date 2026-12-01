// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfigurationUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_GAUGE_UPDATE
   VAR f_FROM
   VAR f_TO
   VAR f_COMPETITION_VALUE INIT 0
   METHOD initFields_GameConfigurationUtil()
   METHOD jinit_GameConfigurationUtil_0()
   METHOD change_2(l_gameOptionsForm, l_gauge)
   METHOD update_1(l_gauge)
   METHOD setDefault_1(l_gauge)
   METHOD updateChallange_2(l_gameOptionsForm, l_gameConfiguration)
   METHOD updateCompetitionValue_0()
   METHOD getCompetitionValue_0()
ENDCLASS

CREATE CLASS GameConfigurationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameConfigurationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationUtil_jstatics
    ::f_instance := GameConfigurationUtil():jinit_GameConfigurationUtil_0()
   RETURN Self

METHOD initFields_GameConfigurationUtil() CLASS GameConfigurationUtil
   GameConfigurationUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_GAUGE_UPDATE := e"Gauge Update: "
    ::f_FROM := e" from: "
    ::f_TO := e" to: "
    ::f_COMPETITION_VALUE := 1
   RETURN Self

METHOD jinit_GameConfigurationUtil_0() CLASS GameConfigurationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameConfigurationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS GameConfigurationUtil_jstatics
        RETURN GameConfigurationUtil_jcls():f_instance

    
METHOD change_2(l_gameOptionsForm, l_gauge) CLASS GameConfigurationUtil
   LOCAL l_gameConfigurationSingleton, l_gameConfiguration
        ::update_1( l_gauge )
        l_gameConfigurationSingleton := GameConfigurationSingleton_jcls():getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton:getInstanceByName_1( l_gauge:getLabel_0() )
        ::updateChallange_2( l_gameOptionsForm, l_gameConfiguration )
    RETURN NIL

    
METHOD update_1(l_gauge) CLASS GameConfigurationUtil
   LOCAL l_gameConfigurationSingleton, l_gameConfiguration, l_smallIntegerSingletonFactory, l_value, l_stringBuffer
        l_gameConfigurationSingleton := GameConfigurationSingleton_jcls():getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton:getInstanceByName_1( l_gauge:getLabel_0() )
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_value := l_smallIntegerSingletonFactory:getAt_1( ( l_gauge:getValue_0() + l_gameConfiguration:getMinValue_0():intValue_0() ) )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_GAUGE_UPDATE )
        l_stringBuffer:append_1( l_gameConfiguration:getName_0() )
        l_stringBuffer:append_1( Self:f_FROM )
        l_stringBuffer:appendint_1( l_gameConfiguration:getValue_0():intValue_0() )
        l_stringBuffer:append_1( Self:f_TO )
        l_stringBuffer:appendint_1( l_value:intValue_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_UPDATE )
        l_gameConfiguration:setValue_1( l_value )
    RETURN NIL

    
METHOD setDefault_1(l_gauge) CLASS GameConfigurationUtil
   LOCAL l_gameConfigurationSingleton, l_gameConfiguration, l_stringBuffer
        l_gameConfigurationSingleton := GameConfigurationSingleton_jcls():getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton:getInstanceByName_1( l_gauge:getLabel_0() )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Gauge Default: " )
        l_stringBuffer:append_1( l_gameConfiguration:getName_0() )
        l_stringBuffer:append_1( Self:f_TO )
        l_stringBuffer:appendint_1( l_gameConfiguration:getDefaultValue_0():intValue_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"setDefault" )
        l_gauge:setValue_1( JR_I32( l_gameConfiguration:getDefaultValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
        l_gameConfiguration:setValue_1( l_gameConfiguration:getDefaultValue_0() )
    RETURN NIL

    
METHOD updateChallange_2(l_gameOptionsForm, l_gameConfiguration) CLASS GameConfigurationUtil
   LOCAL l_gameConfigurationSingleton, l_gameConfigurationCentral, l_size, l_index, jvforN79835, l_item, l_gauge, l_name, l_nextGameConfiguration
        l_gameConfigurationSingleton := GameConfigurationSingleton_jcls():getInstance_0()
        l_gameConfigurationCentral := GameConfigurationCentral_jcls():getInstance_0()
        IF ( JR_Eq( l_gameConfiguration, l_gameConfigurationCentral:f_CHALLENGE_LEVEL ) )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"updateChallange" )
            l_gameConfigurationCentral:f_COLLIDE_DAMAGE:setValue_1( l_gameConfiguration:getValue_0() )
            l_gameConfigurationCentral:f_ATTACK_CHALLENGE_LEVEL:setValue_1( l_gameConfiguration:getValue_0() )
            l_gameConfigurationCentral:f_DURABILITY_CHALLENGE_LEVEL:setValue_1( l_gameConfiguration:getValue_0() )
            l_gameConfigurationCentral:f_SPEED_CHALLENGE_LEVEL:setValue_1( l_gameConfiguration:getValue_0() )
            l_size := l_gameOptionsForm:size_0()
            l_index := 0
            jvforN79835 := .T.
            DO WHILE IIF( jvforN79835, ( jvforN79835 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_item := l_gameOptionsForm:get_1( l_index )
                IF JR_InstanceOf( l_item, "GameConfigurationGauge" )
                    l_gauge := l_item
                    l_name := l_item:getLabel_0()
                    l_nextGameConfiguration := l_gameConfigurationSingleton:getInstanceByName_1( l_name )
                    IF ( JR_Eq( l_nextGameConfiguration, l_gameConfigurationCentral:f_COLLIDE_DAMAGE ) )
                        l_gauge:setValue_1( JR_I32( l_gameConfigurationCentral:f_COLLIDE_DAMAGE:getValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
                    ELSEIF ( JR_Eq( l_nextGameConfiguration, l_gameConfigurationCentral:f_DURABILITY_CHALLENGE_LEVEL ) )
                        l_gauge:setValue_1( JR_I32( l_gameConfigurationCentral:f_DURABILITY_CHALLENGE_LEVEL:getValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
                    ELSEIF ( JR_Eq( l_nextGameConfiguration, l_gameConfigurationCentral:f_ATTACK_CHALLENGE_LEVEL ) )
                        l_gauge:setValue_1( JR_I32( l_gameConfigurationCentral:f_ATTACK_CHALLENGE_LEVEL:getValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
                    ELSEIF ( JR_Eq( l_nextGameConfiguration, l_gameConfigurationCentral:f_SPEED_CHALLENGE_LEVEL ) )
                        l_gauge:setValue_1( JR_I32( l_gameConfigurationCentral:f_SPEED_CHALLENGE_LEVEL:getValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
                    ENDIF
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD updateCompetitionValue_0() CLASS GameConfigurationUtil
   LOCAL l_gameConfigurationCentral
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"updateCompetitionValue" )
        l_gameConfigurationCentral := GameConfigurationCentral_jcls():getInstance_0()
        Self:f_COMPETITION_VALUE := JR_I32( JR_I32( JR_I32( l_gameConfigurationCentral:f_COLLIDE_DAMAGE:getValue_0():intValue_0() + l_gameConfigurationCentral:f_ATTACK_CHALLENGE_LEVEL:getValue_0():intValue_0() ) + l_gameConfigurationCentral:f_DURABILITY_CHALLENGE_LEVEL:getValue_0():intValue_0() ) + l_gameConfigurationCentral:f_SPEED_CHALLENGE_LEVEL:getValue_0():intValue_0() )
        Self:f_COMPETITION_VALUE := (hb_bitShift( Self:f_COMPETITION_VALUE, - hb_bitAnd( 2, 31 ) ))
    RETURN NIL

    
METHOD getCompetitionValue_0() CLASS GameConfigurationUtil
        RETURN Self:f_COMPETITION_VALUE



