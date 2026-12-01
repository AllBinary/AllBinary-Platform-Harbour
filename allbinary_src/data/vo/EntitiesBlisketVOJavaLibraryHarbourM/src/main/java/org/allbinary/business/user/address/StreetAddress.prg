// Generated Code Do Not Modify
// package org.allbinary.business.user.address
#include "hbclass.ch"

CREATE CLASS StreetAddress INHERIT JObject
   VAR f_logUtil
   VAR f_id
   VAR f_name
   VAR f_street
   VAR f_city
   VAR f_state
   VAR f_code
   VAR f_country
   VAR f_isDefault INIT .F.
   METHOD initFields_StreetAddress()
   METHOD jinit_StreetAddress_0()
   METHOD jinit_StreetAddress_1_Node(l_node)
   METHOD jinit_StreetAddress_1_StreetAddress(l_streetAddress)
   METHOD jinit_StreetAddress_1_HttpServletRequest(l_request)
   METHOD jinit_StreetAddress_6(l_name, l_street, l_city, l_state, l_code, l_country)
   METHOD jinit_StreetAddress_1_HashMap(l_address)
   METHOD log_0()
   METHOD setId_1(l_id)
   METHOD setName_1(l_name)
   METHOD setStreet_1(l_value)
   METHOD setCity_1(l_value)
   METHOD setState_1(l_value)
   METHOD setCode_1(l_value)
   METHOD setCountry_1(l_value)
   METHOD getName_0()
   METHOD getStreet_0()
   METHOD getCity_0()
   METHOD getState_0()
   METHOD getCode_0()
   METHOD getCountry_0()
   METHOD getId_0()
   METHOD isDefault_0()
   METHOD isEmpty_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_StreetAddress_1(a1)
ENDCLASS

CREATE CLASS StreetAddress_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StreetAddress_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StreetAddress_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StreetAddress_jstatics
   RETURN Self

METHOD initFields_StreetAddress() CLASS StreetAddress
   StreetAddress_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_isDefault := .F.
   RETURN Self

    
METHOD jinit_StreetAddress_0() CLASS StreetAddress
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
   RETURN Self

    
METHOD jinit_StreetAddress_1_Node(l_node) CLASS StreetAddress
   LOCAL l_nameNode, l_streetNode, l_cityNode, l_stateNode, l_codeNode, l_countryNode
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
        l_nameNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_NAME, l_node:getChildNodes_0() )
        Self:f_name := DomNodeHelper_jcls():getTextNodeValue_1( l_nameNode )
        l_streetNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_STREET, l_node:getChildNodes_0() )
        Self:f_street := DomNodeHelper_jcls():getTextNodeValue_1( l_streetNode )
        l_cityNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_CITY, l_node:getChildNodes_0() )
        Self:f_city := DomNodeHelper_jcls():getTextNodeValue_1( l_cityNode )
        l_stateNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_STATE, l_node:getChildNodes_0() )
        Self:f_state := DomNodeHelper_jcls():getTextNodeValue_1( l_stateNode )
        l_codeNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_CODE, l_node:getChildNodes_0() )
        Self:f_code := DomNodeHelper_jcls():getTextNodeValue_1( l_codeNode )
        l_countryNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_COUNTRY, l_node:getChildNodes_0() )
        Self:f_country := DomNodeHelper_jcls():getTextNodeValue_1( l_countryNode )
        ::log_0()
   RETURN Self

    
METHOD jinit_StreetAddress_1_StreetAddress(l_streetAddress) CLASS StreetAddress
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
        Self:f_id := l_streetAddress:getId_0()
        Self:f_name := l_streetAddress:getName_0()
        Self:f_street := l_streetAddress:getStreet_0()
        Self:f_city := l_streetAddress:getCity_0()
        Self:f_state := l_streetAddress:getState_0()
        Self:f_code := l_streetAddress:getCode_0()
        Self:f_country := l_streetAddress:getCountry_0()
        Self:f_isDefault := l_streetAddress:isDefault_0()
        ::log_0()
   RETURN Self

    
METHOD jinit_StreetAddress_1_HttpServletRequest(l_request) CLASS StreetAddress
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
        ::setId_1( l_request:getParameter_1( StreetAddressData_jcls():f_ID ) )
        ::setName_1( l_request:getParameter_1( StreetAddressData_jcls():f_NAME ) )
        ::setStreet_1( l_request:getParameter_1( StreetAddressData_jcls():f_STREET ) )
        ::setCity_1( l_request:getParameter_1( StreetAddressData_jcls():f_CITY ) )
        ::setState_1( l_request:getParameter_1( StreetAddressData_jcls():f_STATE ) )
        ::setCode_1( l_request:getParameter_1( StreetAddressData_jcls():f_CODE ) )
        ::setCountry_1( l_request:getParameter_1( StreetAddressData_jcls():f_COUNTRY ) )
        ::log_0()
   RETURN Self

    
METHOD jinit_StreetAddress_6(l_name, l_street, l_city, l_state, l_code, l_country) CLASS StreetAddress
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
        Self:f_name := l_name
        Self:f_street := l_street
        Self:f_city := l_city
        Self:f_state := l_state
        Self:f_code := l_code
        Self:f_country := l_country
        ::log_0()
   RETURN Self

    
METHOD jinit_StreetAddress_1_HashMap(l_address) CLASS StreetAddress
   LOCAL l_def
   ::JObject:jinit_JObject_0()
   ::initFields_StreetAddress()
        Self:f_id := l_address:get_1( StreetAddressData_jcls():f_ID )
        Self:f_name := l_address:get_1( StreetAddressData_jcls():f_NAME )
        Self:f_street := l_address:get_1( StreetAddressData_jcls():f_STREET )
        Self:f_city := l_address:get_1( StreetAddressData_jcls():f_CITY )
        Self:f_state := l_address:get_1( StreetAddressData_jcls():f_STATE )
        Self:f_code := l_address:get_1( StreetAddressData_jcls():f_CODE )
        Self:f_country := l_address:get_1( StreetAddressData_jcls():f_COUNTRY )
        l_def := l_address:get_1( StreetAddressData_jcls():f_DEFAULT )
        IF ( ( l_def != NIL ) .AND. ( l_def:compareTo_1( StreetAddressData_jcls():f_DEFAULT ) == 0 ) )
            Self:f_isDefault := .T.
        ELSE
            Self:f_isDefault := .F.
        ENDIF
        ::log_0()
   RETURN Self

    
METHOD log_0() CLASS StreetAddress
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( ( e"Created Address: \n" + JR_Str( ::toHashMap_0() ) ), Self, e"log" )
        ENDIF
    RETURN NIL

    
METHOD setId_1(l_id) CLASS StreetAddress
        Self:f_id := l_id
    RETURN NIL

    
METHOD setName_1(l_name) CLASS StreetAddress
        Self:f_name := l_name
    RETURN NIL

    
METHOD setStreet_1(l_value) CLASS StreetAddress
        Self:f_street := l_value
    RETURN NIL

    
METHOD setCity_1(l_value) CLASS StreetAddress
        Self:f_city := l_value
    RETURN NIL

    
METHOD setState_1(l_value) CLASS StreetAddress
        Self:f_state := l_value
    RETURN NIL

    
METHOD setCode_1(l_value) CLASS StreetAddress
        Self:f_code := l_value
    RETURN NIL

    
METHOD setCountry_1(l_value) CLASS StreetAddress
        Self:f_country := l_value
    RETURN NIL

    
METHOD getName_0() CLASS StreetAddress
        RETURN Self:f_name

    
METHOD getStreet_0() CLASS StreetAddress
        RETURN Self:f_street

    
METHOD getCity_0() CLASS StreetAddress
        RETURN Self:f_city

    
METHOD getState_0() CLASS StreetAddress
        RETURN Self:f_state

    
METHOD getCode_0() CLASS StreetAddress
        RETURN Self:f_code

    
METHOD getCountry_0() CLASS StreetAddress
        RETURN Self:f_country

    
METHOD getId_0() CLASS StreetAddress
        RETURN Self:f_id

    
METHOD isDefault_0() CLASS StreetAddress
        RETURN Self:f_isDefault

    
METHOD isEmpty_0() CLASS StreetAddress
   LOCAL l_EMPTY_STRING
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( ( ( ( ( ( ( ( ( ( ( ( ::getName_0() == NIL ) .AND. ( ::getName_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .AND. ( ::getStreet_0() == NIL ) ) .AND. ( ::getStreet_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .AND. ( ::getCity_0() == NIL ) ) .AND. ( ::getCity_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .AND. ( ::getState_0() == NIL ) ) .AND. ( ::getState_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .AND. ( ::getCode_0() == NIL ) ) .AND. ( ::getCode_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .AND. ( ::getCountry_0() == NIL ) ) .AND. ( ::getCountry_0():compareTo_1( l_EMPTY_STRING ) == 0 ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isValid_0() CLASS StreetAddress
   LOCAL l_EMPTY_STRING
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( ( ( ( ( ( ( ( ( ( ( ( ::getName_0() == NIL ) .OR. ( ::getName_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getStreet_0() == NIL ) ) .OR. ( ::getStreet_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getCity_0() == NIL ) ) .OR. ( ::getCity_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getState_0() == NIL ) ) .OR. ( ::getState_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getCode_0() == NIL ) ) .OR. ( ::getCode_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getCountry_0() == NIL ) ) .OR. ( ::getCountry_0():compareTo_1( l_EMPTY_STRING ) == 0 ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_0() CLASS StreetAddress
   LOCAL l_stringBuffer, l_stringValidationUtil
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Address Failed To Validate - All fields must contain data.<br></br>" )
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getName_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid name" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getStreet_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid street" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getCity_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid city" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getState_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid state" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getCode_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid zipcode" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( ::getCountry_0(), StreetAddressData_jcls():f_MIN, StreetAddressData_jcls():f_MAX ) )
            l_stringBuffer:append_1( e"Please enter a valid country" )
            l_stringBuffer:append_1( e"<br></br>" )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD toValidationInfoDoc_0() CLASS StreetAddress
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS StreetAddress
   LOCAL l_node, jvrv, jvx := "", jvcN76876, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( StreetAddressData_jcls():f_FORM )
            l_node:appendChild_1( ::toXmlNode_1( l_document ) )
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76876
            IF ValType( jvcN76876 ) != "C"
                jvcN76876 := JR_Caught( jvcN76876 )
                IF JR_InstanceOf( jvcN76876, "Exception" )
                l_e := jvcN76876
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGINGERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"toValidationInfoNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76876 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toHashMap_0() CLASS StreetAddress
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( StreetAddressData_jcls():f_ID, Self:f_id )
        l_hashMap:put_2( StreetAddressData_jcls():f_NAME, Self:f_name )
        l_hashMap:put_2( StreetAddressData_jcls():f_STREET, Self:f_street )
        l_hashMap:put_2( StreetAddressData_jcls():f_CITY, Self:f_city )
        l_hashMap:put_2( StreetAddressData_jcls():f_STATE, Self:f_state )
        l_hashMap:put_2( StreetAddressData_jcls():f_CODE, Self:f_code )
        l_hashMap:put_2( StreetAddressData_jcls():f_COUNTRY, Self:f_country )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS StreetAddress
   LOCAL l_stringUtil, l_hashMap, l_keySet, l_keyArray, l_size, l_node, l_i, jvforN77989, l_name, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_hashMap := ::toHashMap_0()
        l_keySet := l_hashMap:keySet_0()
        l_keyArray := l_keySet:toArray_0()
        l_size := Len( l_keyArray )
        l_node := l_document:createElement_1( StreetAddressData_jcls():f_ADDRESS )
        l_i := 0
        jvforN77989 := .T.
        DO WHILE IIF( jvforN77989, ( jvforN77989 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_name := l_keyArray[ l_i + 1 ]
            l_value := l_stringUtil:getNonNull_1( l_hashMap:get_1( l_name ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        RETURN l_node


METHOD jinit_StreetAddress_1(a1) CLASS StreetAddress
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_StreetAddress_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "StreetAddress")
        RETURN ::jinit_StreetAddress_1_StreetAddress(a1)
    ENDIF
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_StreetAddress_1_HttpServletRequest(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_StreetAddress_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_StreetAddress_1_Node(a1)


