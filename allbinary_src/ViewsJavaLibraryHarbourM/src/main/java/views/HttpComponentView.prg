// Generated Code Do Not Modify
// package views
#include "hbclass.ch"

CREATE CLASS HttpComponentView INHERIT TransformInfoHttpComposite
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_domNodeInterfaceVector
   VAR f_transformDocumentInterface
   VAR f_NO_TYPE INIT 0
   METHOD initFields_HttpComponentView()
   METHOD jifaces()
   METHOD jinit_HttpComponentView_1(l_transformInfoInterface)
   METHOD getTypeId_0()
   METHOD getTransformDocumentInterface_0()
   METHOD setTransformDocumentInterface_1(l_transformDocumentInterface)
   METHOD addDomNodeInterface_1(l_domNodeInterface)
   METHOD toXmlDoc_0()
   METHOD getDoc_0()
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS HttpComponentView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HttpComponentView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpComponentView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpComponentView_jstatics
   RETURN Self

METHOD initFields_HttpComponentView() CLASS HttpComponentView
   HttpComponentView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS HttpComponentView
   RETURN " TransformInterface " + ::TransformInfoHttpComposite:jifaces()

    
METHOD jinit_HttpComponentView_1(l_transformInfoInterface) CLASS HttpComponentView
        ::TransformInfoHttpComposite:jinit_TransformInfoHttpComposite_1( l_transformInfoInterface )
        ::initFields_HttpComponentView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_domNodeInterfaceVector := BasicArrayListD():jinit_BasicArrayListD_0()
        ::setTransformDocumentInterface_1( TransformHttpRequestDocumentFactory_jcls():getInstance_2( ::getPageContext_0(), ::getWeblisketSession_0() ) )
   RETURN Self

    
METHOD getTypeId_0() CLASS HttpComponentView
        RETURN Self:f_NO_TYPE

    
METHOD getTransformDocumentInterface_0() CLASS HttpComponentView
        RETURN Self:f_transformDocumentInterface

    
METHOD setTransformDocumentInterface_1(l_transformDocumentInterface) CLASS HttpComponentView
        Self:f_transformDocumentInterface := l_transformDocumentInterface
    RETURN NIL

    
METHOD addDomNodeInterface_1(l_domNodeInterface) CLASS HttpComponentView
        Self:f_domNodeInterfaceVector:add_1( l_domNodeInterface )
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS HttpComponentView
   LOCAL l_size, l_index, jvforN72450, l_domNodeInterface, jvrv, jvx := "", jvcN72393, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_size := Self:f_domNodeInterfaceVector:size_0()
            l_index := 0
            jvforN72450 := .T.
            DO WHILE IIF( jvforN72450, ( jvforN72450 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_domNodeInterface := Self:f_domNodeInterfaceVector:get_1( l_index )
                Self:f_transformDocumentInterface:getBaseNode_0():appendChild_1( l_domNodeInterface:toXmlNode_1( Self:f_transformDocumentInterface:getDoc_0() ) )
            ENDDO
            jvrv := ::getTransformDocumentInterface_0():getDoc_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72393
            IF ValType( jvcN72393 ) != "C"
                jvcN72393 := JR_Caught( jvcN72393 )
                IF JR_InstanceOf( jvcN72393, "Exception" )
                l_e := jvcN72393
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlDoc()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72393 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getDoc_0() CLASS HttpComponentView
   LOCAL l_document, l_node, l_dataNode
        l_document := ::getTransformInfoInterface_0():getDataDocument_0()
        l_node := DomNodeHelper_jcls():getFirstChildElement_1( l_document )
        IF ( l_node != NIL )
            l_dataNode := ::getTransformDocumentInterface_0():getDoc_0():importNode_2( l_node, .T. )
            IF ( l_dataNode != NIL )
                ::getTransformDocumentInterface_0():getBaseNode_0():appendChild_1( l_dataNode )
            ENDIF
        ENDIF
        RETURN ::getTransformDocumentInterface_0():getDoc_0()

    
METHOD view_0() CLASS HttpComponentView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN73228, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::toXmlDoc_0()
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := BasicTransformer():jinit_BasicTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73228
            IF ValType( jvcN73228 ) != "C"
                jvcN73228 := JR_Caught( jvcN73228 )
                IF JR_InstanceOf( jvcN73228, "Exception" )
                l_e := jvcN73228
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73228 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS HttpComponentView
        RETURN ::TransformInfoHttpComposite:getTransformInfoInterface_0()



