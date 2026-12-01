// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformDocument INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_baseNode
   VAR f_document
   METHOD initFields_TransformDocument()
   METHOD jifaces()
   METHOD jinit_TransformDocument_0()
   METHOD getBaseNode_0()
   METHOD getDoc_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS TransformDocument_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformDocument_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformDocument_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformDocument_jstatics
   RETURN Self

METHOD initFields_TransformDocument() CLASS TransformDocument
   TransformDocument_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformDocument
   RETURN " TransformDocumentInterface " + ::JObject:jifaces()

    
METHOD jinit_TransformDocument_0() CLASS TransformDocument
   LOCAL l_allbinaryNode, jvcN69247, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_TransformDocument()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_document := DomDocumentHelper_jcls():create_0()
            l_allbinaryNode := Self:f_document:createElement_1( e"allbinary" )
            Self:f_baseNode := l_allbinaryNode
            Self:f_document:appendChild_1( Self:f_baseNode )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:putF_3( ::log_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ENDIF
        RECOVER USING jvcN69247
            IF ValType( jvcN69247 ) != "C"
                jvcN69247 := JR_Caught( jvcN69247 )
                IF JR_InstanceOf( jvcN69247, "Exception" )
                l_e := jvcN69247
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69247 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getBaseNode_0() CLASS TransformDocument
        RETURN Self:f_baseNode

    
METHOD getDoc_0() CLASS TransformDocument
        RETURN Self:f_document

    
METHOD log_0() CLASS TransformDocument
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



