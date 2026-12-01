// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS Group INHERIT JObject
   VAR f_name
   VAR f_teamId INIT 0
   VAR f_string
   METHOD initFields_Group()
   METHOD jifaces()
   METHOD jinit_Group_2(l_teamName, l_teamId)
   METHOD getGroupName_0()
   METHOD setName_1(l_name)
   METHOD getGroupId_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS Group_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Group_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Group_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Group_jstatics
   RETURN Self

METHOD initFields_Group() CLASS Group
   Group_jcls()
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_string := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jifaces() CLASS Group
   RETURN " GroupInterface " + ::JObject:jifaces()

    
METHOD jinit_Group_2(l_teamName, l_teamId) CLASS Group
   ::JObject:jinit_JObject_0()
   ::initFields_Group()
        Self:f_teamId := l_teamId
        ::setName_1( l_teamName )
   RETURN Self

    
METHOD getGroupName_0() CLASS Group
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS Group
   LOCAL l_groupCommonFactory, l_stringBuffer
        Self:f_name := l_name
        l_groupCommonFactory := GroupCommonFactory_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_groupCommonFactory:f_GROUP_NAME_LABEL )
        l_stringBuffer:append_1( Self:f_name )
        l_stringBuffer:append_1( l_groupCommonFactory:f_ID_LABEL )
        l_stringBuffer:appendshort_1( Self:f_teamId )
        Self:f_string := l_stringBuffer:toString_0()
    RETURN NIL

    
METHOD getGroupId_0() CLASS Group
        RETURN Self:f_teamId

    
METHOD toString_0() CLASS Group
        RETURN Self:f_string



