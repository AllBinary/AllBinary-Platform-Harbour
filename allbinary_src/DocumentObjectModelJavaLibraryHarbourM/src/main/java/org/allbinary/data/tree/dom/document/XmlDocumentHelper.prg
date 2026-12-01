// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document
#include "hbclass.ch"

CREATE CLASS XmlDocumentHelper INHERIT JObject
   VAR f_logUtil
   VAR f_INDENT_NUMBER
   VAR f_indent INIT 0
   VAR f_ignoreDeclaration INIT .F.
   METHOD initFields_XmlDocumentHelper()
   METHOD jinit_XmlDocumentHelper_0()
   METHOD init_2(l_indent, l_ignoreDeclaration)
   METHOD createTransformer_2(l_indent, l_ignoreDeclaration)
   METHOD createTransformer_0()
   METHOD format_1(l_xmlString)
   METHOD formatWithTransformer_2(l_xmlString, l_transformer)
ENDCLASS

CREATE CLASS XmlDocumentHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD toString_1(l_document)
ENDCLASS

FUNCTION XmlDocumentHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlDocumentHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlDocumentHelper_jstatics
    ::f_instance := XmlDocumentHelper():jinit_XmlDocumentHelper_0()
   RETURN Self

METHOD initFields_XmlDocumentHelper() CLASS XmlDocumentHelper
   XmlDocumentHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_INDENT_NUMBER := e"indent-number"
   RETURN Self

    
METHOD getInstance_0() CLASS XmlDocumentHelper_jstatics
        RETURN XmlDocumentHelper_jcls():f_instance

    
METHOD jinit_XmlDocumentHelper_0() CLASS XmlDocumentHelper
   ::JObject:jinit_JObject_0()
   ::initFields_XmlDocumentHelper()
        ::init_2( 4, .T. )
   RETURN Self

    
METHOD init_2(l_indent, l_ignoreDeclaration) CLASS XmlDocumentHelper
        Self:f_indent := l_indent
        Self:f_ignoreDeclaration := l_ignoreDeclaration
    RETURN NIL

    
METHOD createTransformer_2(l_indent, l_ignoreDeclaration) CLASS XmlDocumentHelper
   LOCAL l_booleanFactory, l_transformerFactory, l_transformer
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        l_transformerFactory := TransformerFactory_jcls():newInstance_0()
        l_transformerFactory:setAttribute_2( Self:f_INDENT_NUMBER, l_indent )
        l_transformer := l_transformerFactory:newTransformer_0()
        l_transformer:setOutputProperty_2( OutputKeys_jcls():f_ENCODING, CharacterSetData_jcls():getInstance_0():f_UTF_8 )
        l_transformer:setOutputProperty_2( OutputKeys_jcls():f_OMIT_XML_DECLARATION, IIF( l_ignoreDeclaration, l_booleanFactory:f_YES, l_booleanFactory:f_NO ) )
        l_transformer:setOutputProperty_2( OutputKeys_jcls():f_INDENT, l_booleanFactory:f_YES )
        RETURN l_transformer

    
METHOD createTransformer_0() CLASS XmlDocumentHelper
   LOCAL l_currentIndent, l_currentIgnoreDeclaration
        l_currentIndent := 0
        l_currentIgnoreDeclaration := .F.
        // synchronized
            l_currentIndent := Self:f_indent
            l_currentIgnoreDeclaration := Self:f_ignoreDeclaration
        RETURN ::createTransformer_2( l_currentIndent, l_currentIgnoreDeclaration )

    
METHOD format_1(l_xmlString) CLASS XmlDocumentHelper
        RETURN ::formatWithTransformer_2( l_xmlString, ::createTransformer_0() )

    
METHOD formatWithTransformer_2(l_xmlString, l_transformer) CLASS XmlDocumentHelper
   LOCAL l_src, l_document, l_out
        l_src := InputSource():jinit_InputSource_1( StringReader():jinit_StringReader_1( l_xmlString ) )
        l_document := DocumentBuilderFactory_jcls():newInstance_0():newDocumentBuilder_0():parse_1( l_src )
        l_out := StringWriter():jinit_StringWriter_0()
        l_transformer:transform_2( DOMSource():jinit_DOMSource_1( l_document ), StreamResult():jinit_StreamResult_1( l_out ) )
        RETURN l_out:toString_0()

    
METHOD toString_1(l_document) CLASS XmlDocumentHelper_jstatics
   LOCAL l_domSource, l_byteArrayOutputStream, l_streamResult, l_copyTransformerFactory, l_copyTransformer, jvrv, jvx := "", jvcN70086, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_domSource := DOMSource():jinit_DOMSource_1( l_document )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult():jinit_StreamResult_1( l_byteArrayOutputStream )
            l_copyTransformerFactory := TransformerFactory_jcls():newInstance_0()
            l_copyTransformer := l_copyTransformerFactory:newTransformer_0()
            l_copyTransformer:transform_2( l_domSource, l_streamResult )
            jvrv := l_byteArrayOutputStream:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70086
            IF ValType( jvcN70086 ) != "C"
                jvcN70086 := JR_Caught( jvcN70086 )
                IF JR_InstanceOf( jvcN70086, "Exception" )
                l_e := jvcN70086
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70086 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



