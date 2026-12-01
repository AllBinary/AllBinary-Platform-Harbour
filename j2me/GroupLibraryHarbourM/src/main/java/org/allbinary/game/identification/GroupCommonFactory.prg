// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS GroupCommonFactory INHERIT JObject
   VAR f_ID
   VAR f_GROUP_NAME_LABEL
   VAR f_ID_LABEL
   VAR f_ADDING_LABEL
   VAR f_TO_LABEL
   METHOD initFields_GroupCommonFactory()
   METHOD jinit_GroupCommonFactory_0()
ENDCLASS

CREATE CLASS GroupCommonFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GroupCommonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupCommonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupCommonFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_GroupCommonFactory() CLASS GroupCommonFactory
   GroupCommonFactory_jcls()
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 10 )
    ::f_GROUP_NAME_LABEL := e"Group Name: "
    ::f_ID_LABEL := e" Id: "
    ::f_ADDING_LABEL := e"Adding: "
    ::f_TO_LABEL := e" to: "
   RETURN Self

METHOD jinit_GroupCommonFactory_0() CLASS GroupCommonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GroupCommonFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GroupCommonFactory_jstatics
        IF ( JR_Eq( GroupCommonFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            GroupCommonFactory_jcls():f_instance := GroupCommonFactory():jinit_GroupCommonFactory_0()
        ENDIF
        RETURN GroupCommonFactory_jcls():f_instance



