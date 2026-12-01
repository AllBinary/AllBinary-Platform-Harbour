// Generated Code Do Not Modify
// package views
#include "hbclass.ch"

CREATE CLASS CustomUriTransformView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_transformInfoInterface
   VAR f_transformDocumentInterface
   VAR f_NO_TYPE INIT 0
   METHOD initFields_CustomUriTransformView()
   METHOD jifaces()
   METHOD jinit_CustomUriTransformView_1(l_transformInfoInterface)
   METHOD getTypeId_0()
   METHOD getTransformInfoInterface_0()
   METHOD setTransformInfoInterface_1(l_transformInfoInterface)
   METHOD getTransformDocumentInterface_0()
   METHOD setTransformDocumentInterface_1(l_transformDocumentInterface)
   METHOD toXmlDoc_0()
   METHOD getDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS CustomUriTransformView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomUriTransformView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomUriTransformView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomUriTransformView_jstatics
   RETURN Self

METHOD initFields_CustomUriTransformView() CLASS CustomUriTransformView
   CustomUriTransformView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS CustomUriTransformView
   RETURN " TransformInterface " + ::JObject:jifaces()

    
METHOD jinit_CustomUriTransformView_1(l_transformInfoInterface) CLASS CustomUriTransformView
   ::JObject:jinit_JObject_0()
   ::initFields_CustomUriTransformView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setTransformInfoInterface_1( l_transformInfoInterface )
        ::setTransformDocumentInterface_1( TransformDocumentFactory_jcls():getInstance_0() )
   RETURN Self

    
METHOD getTypeId_0() CLASS CustomUriTransformView
        RETURN Self:f_NO_TYPE

    
METHOD getTransformInfoInterface_0() CLASS CustomUriTransformView
        RETURN Self:f_transformInfoInterface

    
METHOD setTransformInfoInterface_1(l_transformInfoInterface) CLASS CustomUriTransformView
        Self:f_transformInfoInterface := l_transformInfoInterface
    RETURN NIL

    
METHOD getTransformDocumentInterface_0() CLASS CustomUriTransformView
        RETURN Self:f_transformDocumentInterface

    
METHOD setTransformDocumentInterface_1(l_transformDocumentInterface) CLASS CustomUriTransformView
        Self:f_transformDocumentInterface := l_transformDocumentInterface
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS CustomUriTransformView
        RETURN Self:f_transformDocumentInterface:getDoc_0()

    
METHOD getDoc_0() CLASS CustomUriTransformView
   LOCAL l_document, l_dataNode
        l_document := ::getTransformInfoInterface_0():getDataDocument_0()
        l_dataNode := ::getTransformDocumentInterface_0():getDoc_0():importNode_2( l_document:getFirstChild_0(), .T. )
        IF ( l_dataNode != NIL )
            ::getTransformDocumentInterface_0():getBaseNode_0():appendChild_1( l_dataNode )
        ENDIF
        RETURN ::getTransformDocumentInterface_0():getDoc_0()

    
METHOD view_0() CLASS CustomUriTransformView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72059, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := TransformInfoCustomUriTransformer():jinit_TransformInfoCustomUriTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72059
            IF ValType( jvcN72059 ) != "C"
                jvcN72059 := JR_Caught( jvcN72059 )
                IF JR_InstanceOf( jvcN72059, "Exception" )
                l_e := jvcN72059
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72059 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



