// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS FlagGameResources INHERIT BasicGameResources
   VAR f_NAME
   VAR f_RESOURCE_ICON_ANIMATION
   VAR f_RESOURCE_ICON_BUILD
   VAR f_RESOURCE_ICON
   VAR f_ICON_SIZE
   METHOD initFields_FlagGameResources()
   METHOD jinit_FlagGameResources_0()
   METHOD append_2(l_ROOT, l_sizeString)
ENDCLASS

CREATE CLASS FlagGameResources_jstatics
   VAR f_ICON INIT e"_icon"
   VAR f_BUILD INIT e"_build"
   VAR f_DESTROY INIT e"_destroy"
   VAR f_ICON_BUILD
   METHOD jclinit()
ENDCLASS

FUNCTION FlagGameResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FlagGameResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FlagGameResources_jstatics
    ::f_ICON_BUILD := ( e"_icon" + FlagGameResources_jcls():f_BUILD )
   RETURN Self

METHOD initFields_FlagGameResources() CLASS FlagGameResources
   FlagGameResources_jcls()
    ::f_NAME := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON_ANIMATION := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON_BUILD := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_ICON_SIZE := e"_64_by_64.png"
   RETURN Self

    
METHOD jinit_FlagGameResources_0() CLASS FlagGameResources
   ::BasicGameResources:jinit_BasicGameResources_0()
   ::initFields_FlagGameResources()
   RETURN Self

    
METHOD append_2(l_ROOT, l_sizeString) CLASS FlagGameResources
   LOCAL l_string
        ::BasicGameResources:append_2( l_ROOT, l_sizeString )
        l_string := GameGraphicsResourceUtil_jcls():getInstance_0():getName_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( FlagGameResources_jcls():f_DESTROY )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_sizeString )
        Self:f_RESOURCE_DESTROY := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( FlagGameResources_jcls():f_ICON )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        Self:f_RESOURCE_ICON_ANIMATION := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( FlagGameResources_jcls():f_ICON )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( Self:f_ICON_SIZE )
        Self:f_RESOURCE_ICON := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( FlagGameResources_jcls():f_ICON_BUILD )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( Self:f_ICON_SIZE )
        Self:f_RESOURCE_ICON_BUILD := BasicGameResources_jcls():f_stringBuffer:toString_0()
    RETURN NIL



