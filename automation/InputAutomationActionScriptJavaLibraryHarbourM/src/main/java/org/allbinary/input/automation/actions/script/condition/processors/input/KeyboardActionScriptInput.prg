// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyboardActionScriptInput INHERIT BasicProfileActionScriptInput
   VAR f_logUtil
   VAR f_keyArray
   VAR f_keyboardActionScriptInputJPanel
   VAR f_press INIT .F.
   VAR f_release INIT .F.
   VAR f_delayBetweenKeys INIT 0
   METHOD initFields_KeyboardActionScriptInput()
   METHOD jifaces()
   METHOD jinit_KeyboardActionScriptInput_1(l_node)
   METHOD jinit_KeyboardActionScriptInput_0()
   METHOD getDelayBetweenKeys_0()
   METHOD setDelayBetweenKeys_1(l_delayBetweenKeys)
   METHOD isPress_0()
   METHOD setPress_1(l_press)
   METHOD isRelease_0()
   METHOD setRelease_1(l_release)
   METHOD isNormal_0()
   METHOD setNormal_0()
   METHOD getKeyArray_0()
   METHOD setKeyArray_1(l_keyArray)
   METHOD showDialog_0()
   METHOD getText_0()
   METHOD setText_1(l_text)
   METHOD integerArrayValue_1(l_text)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD process_1(l_frame)
   METHOD log_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS KeyboardActionScriptInput_jstatics
   VAR f_NAME INIT e"Keyboard"
   METHOD jclinit()
   METHOD getText_1(l_integerArray)
ENDCLASS

FUNCTION KeyboardActionScriptInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInput_jstatics
   RETURN Self

METHOD initFields_KeyboardActionScriptInput() CLASS KeyboardActionScriptInput
   KeyboardActionScriptInput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_keyArray := { KeySingletonFactory_jcls():getInstance_1( KeyEvent_jcls():f_VK_0 ) }
   RETURN Self

METHOD jifaces() CLASS KeyboardActionScriptInput
   RETURN " KeyboardActionScriptInputInterface " + ::BasicProfileActionScriptInput:jifaces()

    
METHOD jinit_KeyboardActionScriptInput_1(l_node) CLASS KeyboardActionScriptInput
   LOCAL l_actionNode, l_nodeList, l_vector, l_index, jvforN75207, l_childNode, l_keyString, l_time, l_value
        ::BasicProfileActionScriptInput:jinit_BasicProfileActionScriptInput_2( KeyboardActionScriptInput_jcls():f_NAME, l_node )
        ::initFields_KeyboardActionScriptInput()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        l_actionNode := DomSearchHelper_jcls():getNode_2( KeyboardActionScriptInputData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNode != NIL )
            l_nodeList := l_actionNode:getChildNodes_0()
            l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_index := 0
            jvforN75207 := .T.
            DO WHILE IIF( jvforN75207, ( jvforN75207 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_childNode := l_nodeList:item_1( l_index )
                IF l_childNode:getNodeName_0():startsWith_1( KeyboardActionScriptInputData_jcls():f_KEY )
                    l_keyString := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    l_vector:add_1( Integer_jcls():valueOf_1( l_keyString ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( KeyboardActionScriptInputData_jcls():f_DELAY_BETWEEN_KEYS ) == 0 )
                    l_time := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setDelayBetweenKeys_1( Integer_jcls():valueOf_1( l_time ):intValue_0() )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( KeyboardActionScriptInputData_jcls():f_PRESS ) == 0 )
                    l_value := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setPress_1( Boolean_jcls():valueOf_1( l_value ) )
                ELSEIF ( l_childNode:getNodeName_0():compareTo_1( KeyboardActionScriptInputData_jcls():f_RELEASE ) == 0 )
                    l_value := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                    ::setRelease_1( Boolean_jcls():valueOf_1( l_value ) )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Input Unknown Node" ) ) )
                ENDIF
            ENDDO
            ::setKeyArray_1( l_vector:toArrayType_1( JR_NewArray( l_vector:size_0(), NIL ) ) )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Action Script Input Node Null" ) ) )
        ENDIF
        ::setAllowsChildren_1( .F. )
        IF ( ( ! ::isPress_0() ) .AND. ( ! ::isRelease_0() ) )
            ::setNormal_0()
        ENDIF
        Self:f_keyboardActionScriptInputJPanel := KeyboardActionScriptInputJPanel():jinit_KeyboardActionScriptInputJPanel_1( Self )
   RETURN Self

    
METHOD jinit_KeyboardActionScriptInput_0() CLASS KeyboardActionScriptInput
        ::BasicProfileActionScriptInput:jinit_BasicProfileActionScriptInput_1( KeyboardActionScriptInput_jcls():f_NAME )
        ::initFields_KeyboardActionScriptInput()
        IF ( ( ! ::isPress_0() ) .AND. ( ! ::isRelease_0() ) )
            ::setNormal_0()
        ENDIF
        ::setAllowsChildren_1( .F. )
        ::setTime_1( 120 )
        Self:f_keyboardActionScriptInputJPanel := KeyboardActionScriptInputJPanel():jinit_KeyboardActionScriptInputJPanel_1( Self )
   RETURN Self

    
METHOD getDelayBetweenKeys_0() CLASS KeyboardActionScriptInput
        RETURN Self:f_delayBetweenKeys

    
METHOD setDelayBetweenKeys_1(l_delayBetweenKeys) CLASS KeyboardActionScriptInput
        Self:f_delayBetweenKeys := l_delayBetweenKeys
    RETURN NIL

    
METHOD isPress_0() CLASS KeyboardActionScriptInput
        RETURN Self:f_press

    
METHOD setPress_1(l_press) CLASS KeyboardActionScriptInput
        Self:f_press := l_press
    RETURN NIL

    
METHOD isRelease_0() CLASS KeyboardActionScriptInput
        RETURN Self:f_release

    
METHOD setRelease_1(l_release) CLASS KeyboardActionScriptInput
        Self:f_release := l_release
    RETURN NIL

    
METHOD isNormal_0() CLASS KeyboardActionScriptInput
        RETURN ( ::isRelease_0() .AND. ::isPress_0() )

    
METHOD setNormal_0() CLASS KeyboardActionScriptInput
        ::setPress_1( .T. )
        ::setRelease_1( .T. )
    RETURN NIL

    
METHOD getKeyArray_0() CLASS KeyboardActionScriptInput
        RETURN Self:f_keyArray

    
METHOD setKeyArray_1(l_keyArray) CLASS KeyboardActionScriptInput
        IF ( l_keyArray != NIL )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + JR_Str( Len( l_keyArray ) ) ), Self, e"setKeyArray" )
        ENDIF
        Self:f_keyArray := l_keyArray
    RETURN NIL

    
METHOD showDialog_0() CLASS KeyboardActionScriptInput
        Self:f_keyboardActionScriptInputJPanel:getKeyActionJDialog_0():setVisible_1( .T. )
    RETURN NIL

    
METHOD getText_0() CLASS KeyboardActionScriptInput
        RETURN ::getText_1( ::getKeyArray_0() )

    
METHOD setText_1(l_text) CLASS KeyboardActionScriptInput
   LOCAL l_integerArray
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_text ), Self, e"setText" )
        l_integerArray := ::integerArrayValue_1( l_text )
        ::setKeyArray_1( l_integerArray )
    RETURN NIL

    
METHOD getText_1(l_integerArray) CLASS KeyboardActionScriptInput_jstatics
   LOCAL l_index, l_stringBuffer, l_nextInteger
        l_index := 0
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        DO WHILE ( l_index < Len( l_integerArray ) )
            l_nextInteger := l_integerArray[ l_index + 1 ]
            IF KeyUtil_jcls():isNormallyDisplayed_1( l_nextInteger )
                l_stringBuffer:append_1( KeyEvent_jcls():getKeyText_1( l_nextInteger ) )
            ELSE
                l_stringBuffer:append_1( ( ( ( e"" + Chr( 38 ) + e"#" ) + JR_Str( l_nextInteger ) ) + e";" ) )
            ENDIF
            l_index++
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD integerArrayValue_1(l_text) CLASS KeyboardActionScriptInput
   LOCAL l_vector, l_index, l_aChar, l_endIndex, l_nextCharString, l_integerArray
        Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_text ), Self, e"integerArrayValue" )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        DO WHILE ( l_index < l_text:length_0() )
            l_aChar := l_text:charAt_1( l_index )
            IF ( l_aChar == 38 )
                IF ( l_text:charAt_1( JR_I32( l_index + 1 ) ) == 35 )
                    l_endIndex := l_text:indexOf_2( 59, JR_I32( l_index + 1 ) )
                    IF ( l_endIndex != JR_I32( - ( 1 ) ) )
                        l_nextCharString := l_text:substring_2( JR_I32( l_index + 2 ), l_endIndex )
                        Self:f_logUtil:putF_3( ( ( CommonLabels_jcls():getInstance_0():f_NEXT + e" Char String: " ) + l_nextCharString ), Self, e"integerArrayValue" )
                        l_vector:add_1( Integer_jcls():valueOf_1( l_nextCharString:substring_2( l_index, l_nextCharString:length_0() ) ) )
                        l_index := JR_I32( JR_I32( l_index + l_nextCharString:length_0() ) + 3 )
                        LOOP
                    ENDIF
                ENDIF
            ENDIF
            l_vector:add_1( KeySingletonFactory_jcls():getHashtable_0():get_1( String:valueOf_1( JR_CharString( l_aChar ) ) ) )
            l_index++
        ENDDO
        l_integerArray := l_vector:toArrayType_1( JR_NewArray( l_vector:size_0(), NIL ) )
        RETURN l_integerArray

    
METHOD toHashMap_0() CLASS KeyboardActionScriptInput
   LOCAL l_hashMap, l_index, jvforN78910
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_index := 0
        jvforN78910 := .T.
        DO WHILE IIF( jvforN78910, ( jvforN78910 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getKeyArray_0() ) ) )
            l_hashMap:put_2( ( KeyboardActionScriptInputData_jcls():f_KEY + JR_Str( l_index ) ), Integer_jcls():toString_1( ::getKeyArray_0()[ l_index + 1 ] ) )
        ENDDO
        l_hashMap:put_2( KeyboardActionScriptInputData_jcls():f_DELAY_BETWEEN_KEYS, Integer_jcls():toString_1( ::getDelayBetweenKeys_0() ) )
        l_hashMap:put_2( KeyboardActionScriptInputData_jcls():f_PRESS, Boolean_jcls():toString_1( ::isPress_0() ) )
        l_hashMap:put_2( KeyboardActionScriptInputData_jcls():f_RELEASE, Boolean_jcls():toString_1( ::isRelease_0() ) )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS KeyboardActionScriptInput
   LOCAL l_node
        l_node := ::BasicProfileActionScriptInput:toXmlNode_1( l_document )
        l_node:appendChild_1( ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, KeyboardActionScriptInputData_jcls():f_NAME, ::toHashMap_0() ) )
        RETURN l_node

    
METHOD process_1(l_frame) CLASS KeyboardActionScriptInput
        KeyboardInputAutomationProcessor_jcls():process_1( Self )
    RETURN NIL

    
METHOD log_0() CLASS KeyboardActionScriptInput
        Self:f_logUtil:putF_3( ::toString_0(), Self, e"log" )
    RETURN NIL

    
METHOD toString_0() CLASS KeyboardActionScriptInput
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicProfileActionScriptInput:toString_0() )
        l_stringBuffer:append_1( e" Text: " )
        l_stringBuffer:append_1( ::getText_0() )
        l_stringBuffer:append_1( e" isPress: " )
        l_stringBuffer:appendboolean_1( ::isPress_0() )
        l_stringBuffer:append_1( e" isRelease: " )
        l_stringBuffer:appendboolean_1( ::isRelease_0() )
        l_stringBuffer:append_1( e" Between Key Delay: " )
        l_stringBuffer:appendint_1( ::getDelayBetweenKeys_0() )
        RETURN l_stringBuffer:toString_0()



