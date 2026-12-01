// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS BasicGroupFactory INHERIT JObject
   VAR f_NAME
   VAR f_NO_SUCH_GROUP
   VAR f_GOOD
   VAR f_ENEMY
   VAR f_ENEMY_ON_LEVEL
   VAR f_NONE
   VAR f_GOOD_ARRAY
   VAR f_ENEMY_ARRAY
   VAR f_ENEMY_ON_LEVEL_ARRAY
   VAR f_NONE_ARRAY
   METHOD initFields_BasicGroupFactory()
   METHOD jinit_BasicGroupFactory_0()
ENDCLASS

CREATE CLASS BasicGroupFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicGroupFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupFactory_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_BasicGroupFactory() CLASS BasicGroupFactory
   BasicGroupFactory_jcls()
    ::f_NAME := e"GROUP_NAME"
    ::f_NO_SUCH_GROUP := e"No Such Group: "
    ::f_GOOD := Group():jinit_Group_2( e"Good Guys", JR_I16( 0 ) )
    ::f_ENEMY := Group():jinit_Group_2( e"Bad Guys", JR_I16( 1 ) )
    ::f_ENEMY_ON_LEVEL := Group():jinit_Group_2( e"Bad Guys on Level", JR_I16( 2 ) )
    ::f_NONE := Group():jinit_Group_2( e"Not On A Team", JR_I16( 3 ) )
    ::f_GOOD_ARRAY := { Self:f_GOOD }
    ::f_ENEMY_ARRAY := { Self:f_ENEMY }
    ::f_ENEMY_ON_LEVEL_ARRAY := { Self:f_ENEMY, Self:f_ENEMY_ON_LEVEL }
    ::f_NONE_ARRAY := { Self:f_NONE }
   RETURN Self

METHOD jinit_BasicGroupFactory_0() CLASS BasicGroupFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGroupFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicGroupFactory_jstatics
        IF ( JR_Eq( BasicGroupFactory_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            BasicGroupFactory_jcls():f_instance := BasicGroupFactory():jinit_BasicGroupFactory_0()
        ENDIF
        RETURN BasicGroupFactory_jcls():f_instance



