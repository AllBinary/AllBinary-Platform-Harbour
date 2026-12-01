// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptInput INHERIT BasicProfileActionScriptProcessor
   VAR f_logUtil
   VAR f_inputRobotInterface
   VAR f_time INIT 0
   MESSAGE initFields_BasicProfileActionScriptInput METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicProfileActionScriptInput_2 METHOD jm2(l_label, l_node)
   MESSAGE jinit_BasicProfileActionScriptInput_1 METHOD jm3(l_label)
   METHOD getTime_0()
   METHOD setTime_1(l_time)
   MESSAGE BasicProfileActionScriptInput_toHashMap_0 METHOD jm4()
   METHOD toXmlNode_1(l_document)
   METHOD setInputRobotInterface_1(l_inputRobotInterface)
   METHOD getInputRobotInterface_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicProfileActionScriptInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptInput_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptInput
   BasicProfileActionScriptInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicProfileActionScriptInput
   RETURN " ProfileActionScriptInputInterface " + ::BasicProfileActionScriptProcessor:jifaces()

    
METHOD jm2(l_label, l_node) CLASS BasicProfileActionScriptInput
   LOCAL l_actionNode, l_inputTypeString, l_timeNode, l_delayString
        ::BasicProfileActionScriptProcessor:jinit_BasicProfileActionScriptProcessor_2( l_label, l_node )
        ::initFields_BasicProfileActionScriptInput()
        Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_START + l_label ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_actionNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionScriptInputData_jcls():f_TYPE, l_node:getChildNodes_0() )
        l_inputTypeString := DomNodeHelper_jcls():getTextNodeValue_1( l_actionNode )
        l_timeNode := DomSearchHelper_jcls():getNodeNoThrow_2( GenericProfileActionScriptInputData_jcls():f_DELAY, l_node:getChildNodes_0() )
        IF ( l_timeNode != NIL )
            l_delayString := DomNodeHelper_jcls():getTextNodeValue_1( l_timeNode )
            ::setTime_1( Integer_jcls():valueOf_1( l_delayString ):intValue_0() )
        ELSE
            ::setTime_1( 0 )
        ENDIF
        ::setInputRobotInterface_1( InputRobotFactory_jcls():getInstance_0():get_1( l_inputTypeString ) )
   RETURN Self

    
METHOD jm3(l_label) CLASS BasicProfileActionScriptInput
   LOCAL l_inputRobotFactory, l_hashtable, l_set, l_iterator
        ::BasicProfileActionScriptProcessor:jinit_BasicProfileActionScriptProcessor_1( l_label )
        ::initFields_BasicProfileActionScriptInput()
        Self:f_logUtil:putF_3( ( Self:f_commonStrings:f_START + l_label ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_inputRobotFactory := InputRobotFactory_jcls():getInstance_0()
        l_hashtable := l_inputRobotFactory:get_0()
        l_set := l_hashtable:keySet_0()
        l_iterator := l_set:iterator_0()
        ::setInputRobotInterface_1( l_inputRobotFactory:get_1( l_iterator:next_0() ) )
        ::setTime_1( 0 )
   RETURN Self

    
METHOD getTime_0() CLASS BasicProfileActionScriptInput
        RETURN Self:f_time

    
METHOD setTime_1(l_time) CLASS BasicProfileActionScriptInput
        Self:f_time := l_time
    RETURN NIL

    
METHOD jm4() CLASS BasicProfileActionScriptInput
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( GenericProfileActionScriptInputData_jcls():f_TYPE, ::getInputRobotInterface_0():getName_0() )
        l_hashMap:put_2( GenericProfileActionScriptInputData_jcls():f_DELAY, Integer_jcls():toString_1( ::getTime_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptInput
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, GenericProfileActionScriptInputData_jcls():f_NAME, ::BasicProfileActionScriptInput_toHashMap_0() )
        RETURN l_node

    
METHOD setInputRobotInterface_1(l_inputRobotInterface) CLASS BasicProfileActionScriptInput
        Self:f_inputRobotInterface := l_inputRobotInterface
    RETURN NIL

    
METHOD getInputRobotInterface_0() CLASS BasicProfileActionScriptInput
        RETURN Self:f_inputRobotInterface

    
METHOD toString_0() CLASS BasicProfileActionScriptInput
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicProfileActionScriptProcessor:toString_0() )
        l_stringBuffer:append_1( e" Input Type: " )
        IF ( ::getInputRobotInterface_0() != NIL )
            l_stringBuffer:append_1( ::getInputRobotInterface_0():getName_0() )
        ELSE
            l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
        ENDIF
        l_stringBuffer:append_1( e" Time: " )
        l_stringBuffer:appendlong_1( ::getTime_0() )
        RETURN l_stringBuffer:toString_0()



