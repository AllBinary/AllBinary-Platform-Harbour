// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS CompositeGroup INHERIT JObject
   VAR f_logUtil
   VAR f_groupInterface
   VAR f_list
   METHOD initFields_CompositeGroup()
   METHOD jinit_CompositeGroup_1(l_groupInterface)
   METHOD clear_0()
   METHOD add_1(l_groupInterface)
   METHOD isInGroup_1(l_groupInterface)
   METHOD getGroup_0()
ENDCLASS

CREATE CLASS CompositeGroup_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompositeGroup_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompositeGroup_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompositeGroup_jstatics
   RETURN Self

METHOD initFields_CompositeGroup() CLASS CompositeGroup
   CompositeGroup_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_CompositeGroup_1(l_groupInterface) CLASS CompositeGroup
   ::JObject:jinit_JObject_0()
   ::initFields_CompositeGroup()
        Self:f_groupInterface := l_groupInterface
   RETURN Self

    
METHOD clear_0() CLASS CompositeGroup
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD add_1(l_groupInterface) CLASS CompositeGroup
   LOCAL l_commonStrings, l_groupCommonFactory, l_stringBuffer
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_groupCommonFactory:f_ADDING_LABEL )
        l_stringBuffer:append_1( l_groupInterface:toString_0() )
        l_stringBuffer:append_1( l_groupCommonFactory:f_TO_LABEL )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_groupInterface ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_ADD )
        Self:f_list:add_1( l_groupInterface )
    RETURN NIL

    
METHOD isInGroup_1(l_groupInterface) CLASS CompositeGroup
        IF Self:f_list:contains_1( l_groupInterface )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getGroup_0() CLASS CompositeGroup
        RETURN Self:f_groupInterface



