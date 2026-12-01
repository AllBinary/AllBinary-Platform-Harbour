// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformHttpRequestDocument INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_baseNode
   VAR f_document
   MESSAGE initFields_TransformHttpRequestDocument METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformHttpRequestDocument_2 METHOD jm2(l_pageContext, l_weblisketSession)
   MESSAGE jinit_TransformHttpRequestDocument_1 METHOD jm3(l_searchRequest)
   METHOD getBaseNode_0()
   METHOD getDoc_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS TransformHttpRequestDocument_jstatics
   VAR f_language INIT e"en"
   VAR f_local INIT e"US"
   METHOD jclinit()
ENDCLASS

FUNCTION TransformHttpRequestDocument_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformHttpRequestDocument_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformHttpRequestDocument_jstatics
   RETURN Self

METHOD jm1() CLASS TransformHttpRequestDocument
   TransformHttpRequestDocument_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformHttpRequestDocument
   RETURN " TransformDocumentInterface " + ::JObject:jifaces()

    
METHOD jm2(l_pageContext, l_weblisketSession) CLASS TransformHttpRequestDocument
   LOCAL l_contentType, l_contentTypeNode, l_languageTypeNode, l_localTypeNode, jvcN70889, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_TransformHttpRequestDocument()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_contentType := AcceptableResponseGenerator_jcls():getInstance_0():get_1( l_pageContext:getRequest_0() )
            Self:f_document := DomDocumentHelper_jcls():create_0()
            l_contentTypeNode := Self:f_document:createElement_1( l_contentType )
            l_languageTypeNode := Self:f_document:createElement_1( TransformHttpRequestDocument_jcls():f_language )
            l_localTypeNode := Self:f_document:createElement_1( TransformHttpRequestDocument_jcls():f_local )
            Self:f_baseNode := l_localTypeNode
            l_languageTypeNode:appendChild_1( l_localTypeNode )
            l_contentTypeNode:appendChild_1( l_languageTypeNode )
            Self:f_document:appendChild_1( l_contentTypeNode )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:putF_3( ::log_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ENDIF
        RECOVER USING jvcN70889
            IF ValType( jvcN70889 ) != "C"
                jvcN70889 := JR_Caught( jvcN70889 )
                IF JR_InstanceOf( jvcN70889, "Exception" )
                l_e := jvcN70889
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70889 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jm3(l_searchRequest) CLASS TransformHttpRequestDocument
   LOCAL l_contentType, l_contentTypeNode, l_languageTypeNode, l_localTypeNode, jvcN71685, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_TransformHttpRequestDocument()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_contentType := l_searchRequest:getContentType_0()
            Self:f_document := DomDocumentHelper_jcls():create_0()
            l_contentTypeNode := Self:f_document:createElement_1( l_contentType )
            l_languageTypeNode := Self:f_document:createElement_1( TransformHttpRequestDocument_jcls():f_language )
            l_localTypeNode := Self:f_document:createElement_1( TransformHttpRequestDocument_jcls():f_local )
            Self:f_baseNode := l_localTypeNode
            l_languageTypeNode:appendChild_1( l_localTypeNode )
            l_contentTypeNode:appendChild_1( l_languageTypeNode )
            Self:f_document:appendChild_1( l_contentTypeNode )
        RECOVER USING jvcN71685
            IF ValType( jvcN71685 ) != "C"
                jvcN71685 := JR_Caught( jvcN71685 )
                IF JR_InstanceOf( jvcN71685, "Exception" )
                l_e := jvcN71685
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71685 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getBaseNode_0() CLASS TransformHttpRequestDocument
        RETURN Self:f_baseNode

    
METHOD getDoc_0() CLASS TransformHttpRequestDocument
        RETURN Self:f_document

    
METHOD log_0() CLASS TransformHttpRequestDocument
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( Self:f_baseNode != NIL )
            l_stringBuffer:append_1( e"BaseNode: " )
            l_stringBuffer:append_1( Self:f_baseNode:getNodeName_0() )
        ELSE
            l_stringBuffer:append_1( e"Log-Error: BaseNode is Null" )
        ENDIF
        l_stringBuffer:append_1( e"\nDocument: " )
        l_stringBuffer:append_1( XmlDocumentHelper_jcls():toString_1( Self:f_document ) )
        RETURN l_stringBuffer:toString_0()



