// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS RelativeRelationship INHERIT JObject
   VAR f_typesAllowedList
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_z INIT 0
   METHOD initFields_RelativeRelationship()
   METHOD jinit_RelativeRelationship_2(l_point, l_typesAllowedList)
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
   METHOD getTypesAllowedList_0()
   METHOD setTypesAllowedList_1(l_typesAllowedList)
ENDCLASS

CREATE CLASS RelativeRelationship_jstatics
   VAR f_NULL_RELATIVE_RELATIONSHIP
   METHOD jclinit()
ENDCLASS

FUNCTION RelativeRelationship_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RelativeRelationship_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RelativeRelationship_jstatics
    ::f_NULL_RELATIVE_RELATIONSHIP := RelativeRelationship():jinit_RelativeRelationship_2( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
   RETURN Self

METHOD initFields_RelativeRelationship() CLASS RelativeRelationship
   RelativeRelationship_jcls()
   RETURN Self

    
METHOD jinit_RelativeRelationship_2(l_point, l_typesAllowedList) CLASS RelativeRelationship
   ::JObject:jinit_JObject_0()
   ::initFields_RelativeRelationship()
        Self:f_x := l_point:getX_0()
        Self:f_y := l_point:getY_0()
        Self:f_z := l_point:getZ_0()
        Self:f_typesAllowedList := l_typesAllowedList
   RETURN Self

    
METHOD getX_0() CLASS RelativeRelationship
        RETURN Self:f_x

    
METHOD getY_0() CLASS RelativeRelationship
        RETURN Self:f_y

    
METHOD getZ_0() CLASS RelativeRelationship
        RETURN Self:f_z

    
METHOD getTypesAllowedList_0() CLASS RelativeRelationship
        RETURN Self:f_typesAllowedList

    
METHOD setTypesAllowedList_1(l_typesAllowedList) CLASS RelativeRelationship
        Self:f_typesAllowedList := l_typesAllowedList
    RETURN NIL



