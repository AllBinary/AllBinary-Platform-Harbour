// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS TimeIntervalActionScriptCondition INHERIT BasicProfileActionScriptCondition
   VAR f_logUtil
   VAR f_timeIntervalActionScriptConditionJPanel
   VAR f_timeHelper
   MESSAGE initFields_TimeIntervalActionScriptCondition METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TimeIntervalActionScriptCondition_1 METHOD jm2(l_node)
   MESSAGE jinit_TimeIntervalActionScriptCondition_0 METHOD jm3()
   METHOD init_0()
   METHOD showDialog_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD log_0()
   METHOD getTimeDelayHelper_0()
   METHOD setTimeDelayHelper_1(l_timeHelper)
   METHOD shouldProcess_1(l_frame)
ENDCLASS

CREATE CLASS TimeIntervalActionScriptCondition_jstatics
   VAR f_NAME INIT e"Time Interval"
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptCondition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptCondition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptCondition_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptCondition
   TimeIntervalActionScriptCondition_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TimeIntervalActionScriptCondition
   RETURN " TimeIntervalActionScriptConditionInterface " + ::BasicProfileActionScriptCondition:jifaces()

    
METHOD jm2(l_node) CLASS TimeIntervalActionScriptCondition
   LOCAL l_actionNode, l_nodeList, l_index, jvforN70351, l_childNode, l_interval
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_2( TimeIntervalActionScriptCondition_jcls():f_NAME, l_node )
        ::initFields_TimeIntervalActionScriptCondition()
        l_actionNode := DomSearchHelper_jcls():getNode_2( TimeIntervalActionScriptConditionData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_index := 0
            jvforN70351 := .T.
            DO WHILE IIF( jvforN70351, ( jvforN70351 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF ( l_childNode:getNodeName_0():compareTo_1( TimeIntervalActionScriptConditionData_jcls():f_TIME ) == 0 )
                    l_interval := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setTimeDelayHelper_1( TimeDelayHelper():jinit_TimeDelayHelper_1( Integer_jcls():valueOf_1( l_interval ) ) )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Time Interval Action Script Condition Unknown Node" ) ) )
                ENDIF
            ENDDO
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Time Interval Action Script Condition Node Null" ) ) )
        ENDIF
        ::init_0()
   RETURN Self

    
METHOD jm3() CLASS TimeIntervalActionScriptCondition
        ::BasicProfileActionScriptCondition:jinit_BasicProfileActionScriptCondition_1( TimeIntervalActionScriptCondition_jcls():f_NAME )
        ::initFields_TimeIntervalActionScriptCondition()
        ::setTimeDelayHelper_1( TimeDelayHelper():jinit_TimeDelayHelper_1( 0 ) )
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS TimeIntervalActionScriptCondition
        Self:f_timeIntervalActionScriptConditionJPanel := TimeIntervalActionScriptConditionJPanel():jinit_TimeIntervalActionScriptCo_0078b404ca( Self )
    RETURN NIL

    
METHOD showDialog_0() CLASS TimeIntervalActionScriptCondition
        Self:f_timeIntervalActionScriptConditionJPanel:getTimeIntervalActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD toHashMap_0() CLASS TimeIntervalActionScriptCondition
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( TimeIntervalActionScriptConditionData_jcls():f_TIME, Integer_jcls():toString_1( Self:f_timeHelper:f_delay ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS TimeIntervalActionScriptCondition
   LOCAL l_node
        l_node := ::BasicProfileActionScriptCondition:toXmlNode_1( l_document )
        l_node:appendChild_1( ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, TimeIntervalActionScriptConditionData_jcls():f_NAME, ::toHashMap_0() ) )
        RETURN l_node

    
METHOD log_0() CLASS TimeIntervalActionScriptCondition
        Self:f_logUtil:putF_3( ( e"Time Interval: " + JR_Str( Self:f_timeHelper:f_delay ) ), Self, e"log" )
    RETURN NIL

    
METHOD getTimeDelayHelper_0() CLASS TimeIntervalActionScriptCondition
        RETURN Self:f_timeHelper

    
METHOD setTimeDelayHelper_1(l_timeHelper) CLASS TimeIntervalActionScriptCondition
        Self:f_timeHelper := l_timeHelper
    RETURN NIL

    
METHOD shouldProcess_1(l_frame) CLASS TimeIntervalActionScriptCondition
   LOCAL l_timeHelper
        l_timeHelper := ::getTimeDelayHelper_0()
        IF l_timeHelper:isTimeTNT_0()
            l_timeHelper:setStartTimeTNT_0()
            RETURN ::BasicProfileActionScriptCondition:shouldProcess_1( l_frame )
        ENDIF
        RETURN .F.



