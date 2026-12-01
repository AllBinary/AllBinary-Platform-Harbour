// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow.request
#include "hbclass.ch"

CREATE CLASS BasicWorkFlow INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_workFlowDoc
   VAR f_workFlowName
   VAR f_storeName
   METHOD initFields_BasicWorkFlow()
   METHOD jinit_BasicWorkFlow_0()
   METHOD jinit_BasicWorkFlow_2(l_hashMap, l_pageContext)
   METHOD jinit_BasicWorkFlow_1(l_hashMap)
   METHOD getName_0()
   METHOD getStoreName_0()
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS BasicWorkFlow_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWorkFlow_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWorkFlow_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWorkFlow_jstatics
   RETURN Self

METHOD initFields_BasicWorkFlow() CLASS BasicWorkFlow
   BasicWorkFlow_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicWorkFlow_0() CLASS BasicWorkFlow
   LOCAL l_workFlowNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWorkFlow()
        Self:f_workFlowName := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        Self:f_workFlowDoc := DomDocumentHelper_jcls():create_0()
        l_workFlowNode := Self:f_workFlowDoc:createElement_1( WorkFlowData_jcls():getInstance_0():f_WORKFLOW )
        Self:f_workFlowDoc:appendChild_1( l_workFlowNode )
   RETURN Self

    
METHOD jinit_BasicWorkFlow_2(l_hashMap, l_pageContext) CLASS BasicWorkFlow
   LOCAL l_weblisketSession, l_requestHashMap
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWorkFlow()
        l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_storeName := l_weblisketSession:getStoreName_0()
        l_requestHashMap := RequestParams():jinit_RequestParams_1( l_pageContext ):toHashMap_0()
        Self:f_workFlowName := l_requestHashMap:get_1( WorkFlowData_jcls():getInstance_0():f_NAME )
        Self:f_workFlowDoc := DomDocumentHelper_jcls():create_1( l_requestHashMap:get_1( WorkFlowData_jcls():getInstance_0():f_DATA ) )
   RETURN Self

    
METHOD jinit_BasicWorkFlow_1(l_hashMap) CLASS BasicWorkFlow
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWorkFlow()
        Self:f_workFlowName := l_hashMap:get_1( WorkFlowData_jcls():getInstance_0():f_NAME )
        Self:f_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        Self:f_workFlowDoc := DomDocumentHelper_jcls():create_1( l_hashMap:get_1( WorkFlowData_jcls():getInstance_0():f_DATA ) )
   RETURN Self

    
METHOD getName_0() CLASS BasicWorkFlow
        RETURN Self:f_workFlowName

    
METHOD getStoreName_0() CLASS BasicWorkFlow
        RETURN Self:f_storeName

    
METHOD getKey_0() CLASS BasicWorkFlow
        RETURN ::getName_0()

    
METHOD toVector_0() CLASS BasicWorkFlow
   LOCAL l_values, l_calendar, l_time
        l_values := BasicArrayListD():jinit_BasicArrayListD_0()
        l_values:add_1( Self:f_workFlowName )
        l_values:add_1( Self:f_storeName )
        l_values:add_1( XmlDocumentHelper_jcls():toString_1( Self:f_workFlowDoc ) )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:add_1( l_time )
        l_values:add_1( l_time )
        RETURN l_values

    
METHOD toHashMap_0() CLASS BasicWorkFlow
   LOCAL l_hashMap, l_calendar, l_time
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( WorkFlowData_jcls():getInstance_0():f_NAME, Self:f_workFlowName )
        l_hashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
        l_hashMap:put_2( WorkFlowData_jcls():getInstance_0():f_DATA, XmlDocumentHelper_jcls():toString_1( Self:f_workFlowDoc ) )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS BasicWorkFlow
   LOCAL l_hashMap, l_keySet, l_node, l_nameArray, l_size, l_index, jvforN74807, l_name, l_value, jvrv, jvx := "", jvcN74547, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_hashMap := ::toHashMap_0()
            l_keySet := l_hashMap:keySet_0()
            l_node := l_document:createElement_1( WorkFlowData_jcls():getInstance_0():f_WORKFLOW )
            l_nameArray := l_keySet:toArray_0()
            l_size := Len( l_nameArray )
            l_index := 0
            jvforN74807 := .T.
            DO WHILE IIF( jvforN74807, ( jvforN74807 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_name := l_nameArray[ l_index + 1 ]
                l_value := l_hashMap:get_1( l_name )
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
            ENDDO
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74547
            IF ValType( jvcN74547 ) != "C"
                jvcN74547 := JR_Caught( jvcN74547 )
                IF JR_InstanceOf( jvcN74547, "Exception" )
                l_e := jvcN74547
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN74547 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS BasicWorkFlow
   LOCAL jvrv, jvx := "", jvcN75315, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_workFlowDoc
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75315
            IF ValType( jvcN75315 ) != "C"
                jvcN75315 := JR_Caught( jvcN75315 )
                IF JR_InstanceOf( jvcN75315, "Exception" )
                l_e := jvcN75315
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlDoc()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN75315 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS BasicWorkFlow
   LOCAL l_returnBoolean, jvrv, jvx := "", jvcN75532, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_returnBoolean := .T.
            IF ( Self:f_workFlowName == NIL )
                l_returnBoolean := .F.
            ENDIF
            jvrv := l_returnBoolean
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75532
            IF ValType( jvcN75532 ) != "C"
                jvcN75532 := JR_Caught( jvcN75532 )
                IF JR_InstanceOf( jvcN75532, "Exception" )
                l_e := jvcN75532
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75532 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS BasicWorkFlow
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN75869, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( Self:f_workFlowName == NIL )
                l_stringBuffer:append_1( e"No WorkFlow name specified." )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75869
            IF ValType( jvcN75869 ) != "C"
                jvcN75869 := JR_Caught( jvcN75869 )
                IF JR_InstanceOf( jvcN75869, "Exception" )
                l_e := jvcN75869
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN75869 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS BasicWorkFlow
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS BasicWorkFlow
        RETURN NIL



