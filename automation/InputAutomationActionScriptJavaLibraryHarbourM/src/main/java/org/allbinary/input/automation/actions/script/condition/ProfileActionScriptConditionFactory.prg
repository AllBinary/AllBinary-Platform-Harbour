// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptConditionFactory INHERIT JObject
   MESSAGE initFields_ProfileActionScriptCo_a74cf83828 METHOD jm1()
   MESSAGE jinit_ProfileActionScriptConditionFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS ProfileActionScriptConditionFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION ProfileActionScriptConditionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptConditionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptConditionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ProfileActionScriptConditionFactory
   ProfileActionScriptConditionFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS ProfileActionScriptConditionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProfileActionScriptCo_a74cf83828()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS ProfileActionScriptConditionFactory_jstatics
   LOCAL l_profileActionScriptConditionInterface
        l_profileActionScriptConditionInterface := NIL
        IF ( DomSearchHelper_jcls():getNodeNoThrow_2( ColorAtActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptConditionInterface := ColorAtActionScriptCondition():jinit_ColorAtActionScriptCondition_1( l_node )
        ELSEIF ( DomSearchHelper_jcls():getNodeNoThrow_2( TimeIntervalActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptConditionInterface := TimeIntervalActionScriptCondition():jinit_TimeIntervalActionScriptCondition_1( l_node )
        ELSEIF ( DomSearchHelper_jcls():getNodeNoThrow_2( AlwaysActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() ) != NIL )
            l_profileActionScriptConditionInterface := AlwaysActionScriptCondition():jinit_AlwaysActionScriptCondition_1( l_node )
        ENDIF
        RETURN l_profileActionScriptConditionInterface



