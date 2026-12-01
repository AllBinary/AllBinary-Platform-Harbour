// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageTypes INHERIT JObject
   VAR f_vector
   METHOD initFields_ImageTypes()
   METHOD jinit_ImageTypes_0()
   METHOD jinit_ImageTypes_1(l_node)
   METHOD getVector_0()
   METHOD toXmlNode_1(l_document)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ImageTypes_jstatics
   METHOD jclinit()
   METHOD valueOf_1(l_anyType)
ENDCLASS

FUNCTION ImageTypes_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageTypes_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageTypes_jstatics
   RETURN Self

METHOD initFields_ImageTypes() CLASS ImageTypes
   ImageTypes_jcls()
    ::f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_ImageTypes_0() CLASS ImageTypes
   ::JObject:jinit_JObject_0()
   ::initFields_ImageTypes()
   RETURN Self

    
METHOD jinit_ImageTypes_1(l_node) CLASS ImageTypes
   LOCAL l_nodeList, l_index, jvforN68509, l_childNode, l_nextImageTypeString
   ::JObject:jinit_JObject_0()
   ::initFields_ImageTypes()
        l_nodeList := l_node:getChildNodes_0()
        l_index := 0
        jvforN68509 := .T.
        DO WHILE IIF( jvforN68509, ( jvforN68509 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_childNode := l_nodeList:item_1( l_index )
            IF ( l_childNode:getNodeName_0():compareTo_1( ImageActionScriptOutputData_jcls():f_TYPE ) == 0 )
                l_nextImageTypeString := DomNodeHelper_jcls():getTextNodeValue_1( l_childNode )
                ::getVector_0():add_1( InputImageType_jcls():getInstance_1( l_nextImageTypeString ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"ImageTypes Unknown Node" ) ) )
            ENDIF
        ENDDO
   RETURN Self

    
METHOD valueOf_1(l_anyType) CLASS ImageTypes_jstatics
   LOCAL l_imageTypes, l_index, jvforN68938, l_imageType
        l_imageTypes := ImageTypes():jinit_ImageTypes_0()
        l_index := 0
        jvforN68938 := .T.
        DO WHILE IIF( jvforN68938, ( jvforN68938 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_anyType ) ) )
            l_imageType := InputImageType_jcls():getInstance_1( l_anyType[ l_index + 1 ] )
            l_imageTypes:getVector_0():add_1( l_imageType )
        ENDDO
        RETURN l_imageTypes

    
METHOD getVector_0() CLASS ImageTypes
        RETURN Self:f_vector

    
METHOD toXmlNode_1(l_document) CLASS ImageTypes
   LOCAL l_newNode, l_size, l_index, jvforN69377, l_imageType
        l_newNode := l_document:createElement_1( ImageActionScriptOutputData_jcls():f_TYPES )
        l_size := Self:f_vector:size_0()
        l_index := 0
        jvforN69377 := .T.
        DO WHILE IIF( jvforN69377, ( jvforN69377 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageType := Self:f_vector:get_1( l_index )
            l_newNode:appendChild_1( ModDomHelper_jcls():createTextNode_3( l_document, ImageActionScriptOutputData_jcls():f_TYPE, l_imageType:getName_0() ) )
        ENDDO
        RETURN l_newNode

    
METHOD toString_0() CLASS ImageTypes
   LOCAL l_stringBuffer, l_size, l_index, jvforN69798, l_imageType
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"ImageTypes: " )
        l_size := Self:f_vector:size_0()
        l_index := 0
        jvforN69798 := .T.
        DO WHILE IIF( jvforN69798, ( jvforN69798 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageType := Self:f_vector:get_1( l_index )
            l_stringBuffer:append_1( l_imageType:getName_0() )
            IF ( l_index < JR_I32( l_size - 1 ) )
                l_stringBuffer:append_1( e", " )
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()



