// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfigurationTextInput INHERIT JObject
   VAR f_label
   VAR f_text
   MESSAGE initFields_GameConfigurationTextInput METHOD jm1()
   METHOD jinit_GameConfigurationTextInput_2(l_label, l_text)
   METHOD setText_1(l_text)
   METHOD getText_0()
   METHOD setLabel_1(l_label)
   METHOD getLabel_0()
ENDCLASS

CREATE CLASS GameConfigurationTextInput_jstatics
   VAR f_hashtable
   VAR f_SIMULATOR_IP
   VAR f_SIMULATOR_PORT
   METHOD jclinit()
   METHOD update_1(l_textField)
   METHOD getHashtable_0()
ENDCLASS

FUNCTION GameConfigurationTextInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationTextInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationTextInput_jstatics
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_SIMULATOR_IP := GameConfigurationTextInput():jinit_GameConfigurationTextInput_2( e"IP: ", e"192.168.1.3" )
    ::f_SIMULATOR_PORT := GameConfigurationTextInput():jinit_GameConfigurationTextInput_2( e"Port: ", e"8010" )
   RETURN Self

METHOD jm1() CLASS GameConfigurationTextInput
   GameConfigurationTextInput_jcls()
    ::f_label := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_text := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_GameConfigurationTextInput_2(l_label, l_text) CLASS GameConfigurationTextInput
   ::JObject:jinit_JObject_0()
   ::initFields_GameConfigurationTextInput()
        ::setText_1( l_text )
        ::setLabel_1( l_label )
        GameConfigurationTextInput_jcls():f_hashtable:put_2( ::getLabel_0(), Self )
   RETURN Self

    
METHOD update_1(l_textField) CLASS GameConfigurationTextInput_jstatics
   LOCAL l_anyType, l_gameConfigurationTextInput
        l_anyType := l_textField:getLabel_0()
        l_gameConfigurationTextInput := GameConfigurationTextInput_jcls():f_hashtable:get_1( l_anyType )
        l_gameConfigurationTextInput:setText_1( l_textField:getString_0() )
    RETURN NIL

    
METHOD setText_1(l_text) CLASS GameConfigurationTextInput
        Self:f_text := l_text
    RETURN NIL

    
METHOD getText_0() CLASS GameConfigurationTextInput
        RETURN Self:f_text

    
METHOD setLabel_1(l_label) CLASS GameConfigurationTextInput
        Self:f_label := l_label
    RETURN NIL

    
METHOD getLabel_0() CLASS GameConfigurationTextInput
        RETURN Self:f_label

    
METHOD getHashtable_0() CLASS GameConfigurationTextInput_jstatics
        RETURN GameConfigurationTextInput_jcls():f_hashtable



