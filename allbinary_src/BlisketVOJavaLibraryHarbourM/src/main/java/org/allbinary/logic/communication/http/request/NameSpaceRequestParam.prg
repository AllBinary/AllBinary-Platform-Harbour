// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS NameSpaceRequestParam INHERIT JObject
   VAR f_logUtil
   VAR f_nameSpaceVector
   VAR f_nameSpacePropertiesHashMap
   VAR f_value
   METHOD initFields_NameSpaceRequestParam()
   METHOD jinit_NameSpaceRequestParam_2(l_nameSpace, l_value)
   METHOD getPackages_0()
   METHOD getPackageProperties_1(l_packageIndex)
   METHOD getValue_0()
   METHOD generatePackagePropertiesHashMap_1(l_properties)
ENDCLASS

CREATE CLASS NameSpaceRequestParam_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NameSpaceRequestParam_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NameSpaceRequestParam_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NameSpaceRequestParam_jstatics
   RETURN Self

METHOD initFields_NameSpaceRequestParam() CLASS NameSpaceRequestParam
   NameSpaceRequestParam_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_NameSpaceRequestParam_2(l_nameSpace, l_value) CLASS NameSpaceRequestParam
   LOCAL l_beginIndex, l_packages, l_sepTokenizer, l_nameSpaceWithPropertiesVector, l_nameSpaceAndPropertiesTokenizer, l_packageIndex, l_list, l_index, l_size, l_nameSpaceWithProperties, l_nameSpaceAndPropertiesVector, l_packageName, l_properties, l_packagePropertiesHashMap
   ::JObject:jinit_JObject_0()
   ::initFields_NameSpaceRequestParam()
        Self:f_nameSpaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_nameSpacePropertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_value := l_value
        l_beginIndex := l_nameSpace:indexOf_1( NameSpaceRequestParamData_jcls():f_NAME )
        IF ( l_beginIndex < 0 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not a NameSpaceRequest" ) ) )
        ENDIF
        l_packages := l_nameSpace:substring_1( JR_I32( JR_I32( l_beginIndex + NameSpaceRequestParamData_jcls():f_NAME:length_0() ) + NameSpaceRequestParamData_jcls():f_SEP:length_0() ) )
        l_sepTokenizer := Tokenizer():jinit_Tokenizer_1( NameSpaceRequestParamData_jcls():f_SEP )
        l_nameSpaceWithPropertiesVector := l_sepTokenizer:getTokensFromString_2( l_packages, BasicArrayListD():jinit_BasicArrayListD_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"\nSep Tokens: " + l_nameSpaceWithPropertiesVector:toString_0() ), Self, e"NameSpaceRequestParam()" )
        ENDIF
        l_nameSpaceAndPropertiesTokenizer := Tokenizer():jinit_Tokenizer_1( NameSpaceRequestParamData_jcls():f_PROPERTIES )
        l_packageIndex := 0
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        l_size := l_nameSpaceWithPropertiesVector:size_0()
        DO WHILE ( l_index < l_size )
            l_nameSpaceWithProperties := l_nameSpaceWithPropertiesVector:get_1( ( l_index++ ) )
            l_list:clear_0()
            l_nameSpaceAndPropertiesVector := l_nameSpaceAndPropertiesTokenizer:getTokensFromString_2( l_nameSpaceWithProperties, l_list )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( ( e"\nPackageName and PackageName Properties Tokens: " + l_nameSpaceAndPropertiesVector:toString_0() ), Self, e"NameSpaceRequestParam()" )
            ENDIF
            IF ( l_nameSpaceAndPropertiesVector:size_0() > 0 )
                l_packageName := l_nameSpaceAndPropertiesVector:get_1( 0 )
                IF ( l_packageName == NIL )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Package Name Is Null" ) ) )
                ENDIF
                Self:f_nameSpaceVector:add_1( l_packageName )
                IF ( l_nameSpaceAndPropertiesVector:size_0() > 1 )
                    l_properties := l_nameSpaceAndPropertiesVector:get_1( 1 )
                    l_packagePropertiesHashMap := ::generatePackagePropertiesHashMap_1( l_properties )
                    Self:f_nameSpacePropertiesHashMap:put_2( Integer_jcls():toString_1( l_packageIndex ), l_packagePropertiesHashMap )
                ENDIF
                l_packageIndex++
            ENDIF
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"NameSpace: " + Self:f_nameSpaceVector:toString_0() ), Self, e"NameSpaceRequestParam()" )
        ENDIF
   RETURN Self

    
METHOD getPackages_0() CLASS NameSpaceRequestParam
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"NameSpace: " + Self:f_nameSpaceVector:toString_0() ), Self, e"getPackages()" )
        ENDIF
        RETURN Self:f_nameSpaceVector

    
METHOD getPackageProperties_1(l_packageIndex) CLASS NameSpaceRequestParam
   LOCAL l_packagePropertiesHashMap
        l_packagePropertiesHashMap := Self:f_nameSpacePropertiesHashMap:get_1( Integer_jcls():toString_1( l_packageIndex ) )
        IF ( l_packagePropertiesHashMap == NIL )
            l_packagePropertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"Package Properties: " + l_packagePropertiesHashMap:toString_0() ), Self, e"getPackagesProperties()" )
        ENDIF
        RETURN l_packagePropertiesHashMap

    
METHOD getValue_0() CLASS NameSpaceRequestParam
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"\nValue: " + Self:f_value ), Self, e"getValue()" )
        ENDIF
        RETURN Self:f_value

    
METHOD generatePackagePropertiesHashMap_1(l_properties) CLASS NameSpaceRequestParam
   LOCAL l_propertiesTokenizer, l_packagePropertiesHashMap, l_propertyVector, l_list, l_propertyTokenizer, l_index, l_size, l_property, l_propertyNameValueVector, l_index2, l_propertyName, l_propertyValue
        l_propertiesTokenizer := Tokenizer():jinit_Tokenizer_1( NameSpaceRequestParamData_jcls():f_PROPERTIESSEPARATOR )
        l_packagePropertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_propertyVector := l_propertiesTokenizer:getTokensFromString_2( l_properties, BasicArrayListD():jinit_BasicArrayListD_0() )
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_propertyTokenizer := Tokenizer():jinit_Tokenizer_1( HtmlNameMathData_jcls():getInstance_0():f_EQUALS )
        l_index := 0
        l_size := l_propertyVector:size_0()
        DO WHILE ( l_index < l_size )
            l_property := l_propertyVector:get_1( l_index )
            l_list:clear_0()
            l_propertyNameValueVector := l_propertyTokenizer:getTokensFromString_2( l_property, l_list )
            l_index2 := 0
            DO WHILE ( l_index2 < l_propertyNameValueVector:size_0() )
                l_propertyName := l_propertyNameValueVector:get_1( ( l_index2++ ) )
                IF ( l_propertyNameValueVector:size_0() > 1 )
                    l_propertyValue := l_propertyNameValueVector:get_1( ( l_index2++ ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                        Self:f_logUtil:putF_3( ( ( ( e"\nProperty Name: " + l_propertyName ) + e"\nProperty Value: " ) + l_propertyValue ), Self, e"generatePackagePropertiesHashMap()" )
                    ENDIF
                    l_packagePropertiesHashMap:put_2( l_propertyName, l_propertyValue )
                ELSE
                    l_packagePropertiesHashMap:put_2( l_propertyName, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                ENDIF
            ENDDO
        ENDDO
        RETURN l_packagePropertiesHashMap



