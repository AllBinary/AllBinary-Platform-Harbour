// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfigurationSingleton INHERIT JObject
   VAR f_list
   VAR f_hashtable
   MESSAGE initFields_GameConfigurationSingleton METHOD jm1()
   METHOD jinit_GameConfigurationSingleton_0()
   METHOD getInstanceByName_1(l_name)
   METHOD getOptionsBasicArrayList_0()
   METHOD add_1(l_gameConfiguration)
   METHOD getHashtable_0()
ENDCLASS

CREATE CLASS GameConfigurationSingleton_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameConfigurationSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationSingleton_jstatics
    ::f_SINGLETON := GameConfigurationSingleton():jinit_GameConfigurationSingleton_0()
   RETURN Self

METHOD jm1() CLASS GameConfigurationSingleton
   GameConfigurationSingleton_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameConfigurationSingleton_jstatics
        RETURN GameConfigurationSingleton_jcls():f_SINGLETON

    
METHOD jinit_GameConfigurationSingleton_0() CLASS GameConfigurationSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_GameConfigurationSingleton()
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD getInstanceByName_1(l_name) CLASS GameConfigurationSingleton
        RETURN Self:f_hashtable:get_1( l_name )

    
METHOD getOptionsBasicArrayList_0() CLASS GameConfigurationSingleton
        RETURN Self:f_list

    
METHOD add_1(l_gameConfiguration) CLASS GameConfigurationSingleton
        Self:f_list:add_1( l_gameConfiguration )
    RETURN NIL

    
METHOD getHashtable_0() CLASS GameConfigurationSingleton
        RETURN Self:f_hashtable



