// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS GroupFactory INHERIT JObject
   VAR f_logUtil
   VAR f_NULL_GROUP_ARRAY
   VAR f_list
   VAR f_index INIT 0
   METHOD initFields_GroupFactory()
   METHOD jinit_GroupFactory_0()
   METHOD getNextGroup_0()
   METHOD getNextGroupByName_1(l_name)
   METHOD init_2(l_groups, l_nameArray)
ENDCLASS

CREATE CLASS GroupFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GroupFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupFactory_jstatics
    ::f_instance := GroupFactory():jinit_GroupFactory_0()
   RETURN Self

METHOD initFields_GroupFactory() CLASS GroupFactory
   GroupFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NULL_GROUP_ARRAY := JR_NewArray( 0, NIL )
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_index := 0
   RETURN Self

METHOD jinit_GroupFactory_0() CLASS GroupFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GroupFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GroupFactory_jstatics
        RETURN GroupFactory_jcls():f_instance

    
METHOD getNextGroup_0() CLASS GroupFactory
   LOCAL l_group
        l_group := Self:f_list:f_objectArray[ Self:f_index + 1 ]
        Self:f_index++
        RETURN l_group

    
METHOD getNextGroupByName_1(l_name) CLASS GroupFactory
   LOCAL l_group
        l_group := ::getNextGroup_0()
        l_group:setName_1( l_name )
        RETURN l_group

    
METHOD init_2(l_groups, l_nameArray) CLASS GroupFactory
   LOCAL l_stringMaker, l_stringUtil, l_TEAM, l_size, l_name
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_TEAM := e"Team "
        Self:f_list:clear_0()
        Self:f_index := 0
        l_size := Self:f_list:size_0()
        l_name := NIL
        DO WHILE ( l_size < l_groups )
            l_name := l_stringUtil:f_EMPTY_STRING
            IF ( l_size < Len( l_nameArray ) )
                l_name := l_nameArray[ l_size + 1 ]
            ELSE
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_name := l_stringMaker:append_1( l_TEAM ):appendint_1( l_size ):toString_0()
            ENDIF
            Self:f_list:add_1( Group():jinit_Group_2( l_name, JR_I16( (JR_I32( l_size + 3 )) ) ) )
            l_size++
        ENDDO
    RETURN NIL



