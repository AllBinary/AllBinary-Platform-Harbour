// Generated Code Do Not Modify
// package views
#include "hbclass.ch"

CREATE CLASS BasicComponentView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_transformDocumentInterface
   VAR f_transformInfoInterface
   VAR f_NO_TYPE INIT 0
   METHOD initFields_BasicComponentView()
   METHOD jifaces()
   METHOD jinit_BasicComponentView_1(l_transformInfoInterface)
   METHOD getTypeId_0()
   METHOD getTransformDocumentInterface_0()
   METHOD setTransformDocumentInterface_1(l_transformDocumentInterface)
   METHOD getTransformInfoInterface_0()
   METHOD setTransformInfoInterface_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD getDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BasicComponentView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicComponentView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicComponentView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicComponentView_jstatics
   RETURN Self

METHOD initFields_BasicComponentView() CLASS BasicComponentView
   BasicComponentView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS BasicComponentView
   RETURN " TransformInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicComponentView_1(l_transformInfoInterface) CLASS BasicComponentView
   ::JObject:jinit_JObject_0()
   ::initFields_BasicComponentView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setTransformInfoInterface_1( l_transformInfoInterface )
        ::setTransformDocumentInterface_1( TransformDocumentFactory_jcls():getInstance_0() )
   RETURN Self

    
METHOD getTypeId_0() CLASS BasicComponentView
        RETURN Self:f_NO_TYPE

    
METHOD getTransformDocumentInterface_0() CLASS BasicComponentView
        RETURN Self:f_transformDocumentInterface

    
METHOD setTransformDocumentInterface_1(l_transformDocumentInterface) CLASS BasicComponentView
        Self:f_transformDocumentInterface := l_transformDocumentInterface
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS BasicComponentView
        RETURN Self:f_transformInfoInterface

    
METHOD setTransformInfoInterface_1(l_transformInfoInterface) CLASS BasicComponentView
        Self:f_transformInfoInterface := l_transformInfoInterface
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS BasicComponentView
        RETURN Self:f_transformDocumentInterface:getDoc_0()

    
METHOD getDoc_0() CLASS BasicComponentView
   LOCAL l_document, l_dataNode
        l_document := ::getTransformInfoInterface_0():getDataDocument_0()
        l_dataNode := ::getTransformDocumentInterface_0():getDoc_0():importNode_2( l_document:getFirstChild_0(), .T. )
        IF ( l_dataNode != NIL )
            ::getTransformDocumentInterface_0():getBaseNode_0():appendChild_1( l_dataNode )
        ENDIF
        RETURN ::getTransformDocumentInterface_0():getDoc_0()

    
METHOD view_0() CLASS BasicComponentView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72048, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := BasicTransformer():jinit_BasicTransformer_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72048
            IF ValType( jvcN72048 ) != "C"
                jvcN72048 := JR_Caught( jvcN72048 )
                IF JR_InstanceOf( jvcN72048, "Exception" )
                l_e := jvcN72048
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72048 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



