// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitGameResources INHERIT BasicGameResources
   VAR f_NAME
   VAR f_RESOURCE_ICON_ANIMATION
   VAR f_RESOURCE_ICON_BUILD
   VAR f_RESOURCE_ICON
   VAR f_ICON_SIZE
   METHOD initFields_UnitGameResources()
   METHOD jinit_UnitGameResources_0()
   METHOD append_2(l_ROOT, l_sizeString)
   METHOD getString_0()
ENDCLASS

CREATE CLASS UnitGameResources_jstatics
   VAR f_ICON INIT e"_icon"
   VAR f_BUILD INIT e"_build"
   VAR f_DESTROY INIT e"_destroy"
   VAR f_ICON_BUILD
   METHOD jclinit()
ENDCLASS

FUNCTION UnitGameResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitGameResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitGameResources_jstatics
    ::f_ICON_BUILD := ( e"_icon" + UnitGameResources_jcls():f_BUILD )
   RETURN Self

METHOD initFields_UnitGameResources() CLASS UnitGameResources
   UnitGameResources_jcls()
    ::f_NAME := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON_ANIMATION := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON_BUILD := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_ICON := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_ICON_SIZE := e"_64_by_64.png"
   RETURN Self

    
METHOD jinit_UnitGameResources_0() CLASS UnitGameResources
   ::BasicGameResources:jinit_BasicGameResources_0()
   ::initFields_UnitGameResources()
   RETURN Self

    
METHOD append_2(l_ROOT, l_sizeString) CLASS UnitGameResources
   LOCAL l_string
        ::BasicGameResources:append_2( l_ROOT, l_sizeString )
        l_string := GameGraphicsResourceUtil_jcls():getInstance_0():getName_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( UnitGameResources_jcls():f_DESTROY )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_sizeString )
        Self:f_RESOURCE_DESTROY := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( UnitGameResources_jcls():f_ICON )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        Self:f_RESOURCE_ICON_ANIMATION := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( UnitGameResources_jcls():f_ICON )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( Self:f_ICON_SIZE )
        Self:f_RESOURCE_ICON := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( UnitGameResources_jcls():f_ICON_BUILD )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( Self:f_ICON_SIZE )
        Self:f_RESOURCE_ICON_BUILD := BasicGameResources_jcls():f_stringBuffer:toString_0()
    RETURN NIL

    
METHOD getString_0() CLASS UnitGameResources
        IF AndroidUtil_jcls():isAndroid_0()
            RETURN GameGraphicsResourceUtil_jcls():getInstance_0():getStringForFeature_1( GraphicsFeatureFactory_jcls():getInstance_0():f_SPRITE_QUARTER_ROTATION_GRAPHICS )
        ELSE
            RETURN ::BasicGameResources:getString_0()
        ENDIF
    RETURN NIL



