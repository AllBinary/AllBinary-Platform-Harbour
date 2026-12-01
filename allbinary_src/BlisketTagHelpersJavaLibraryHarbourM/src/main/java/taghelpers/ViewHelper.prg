// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ViewHelper INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_componentInterface
   VAR f_NO_TYPE INIT 0
   METHOD initFields_ViewHelper()
   METHOD jifaces()
   METHOD jinit_ViewHelper_2(l_hashMap, l_pageContext)
   METHOD getTypeId_0()
   METHOD view_0()
   METHOD toXmlDoc_0()
   METHOD getViewObject_0()
   METHOD getTransformInfoInterface_0()
   METHOD getTransformDocumentInterface_0()
   METHOD setTransformDocumentInterface_1(l_viewDocumentInterface)
ENDCLASS

CREATE CLASS ViewHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewHelper_jstatics
   RETURN Self

METHOD initFields_ViewHelper() CLASS ViewHelper
   ViewHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_NO_TYPE := 0
   RETURN Self

METHOD jifaces() CLASS ViewHelper
   RETURN " TransformInterface " + ::JObject:jifaces()

    
METHOD jinit_ViewHelper_2(l_hashMap, l_pageContext) CLASS ViewHelper
   ::JObject:jinit_JObject_0()
   ::initFields_ViewHelper()
        Self:f_componentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_hashMap, l_pageContext )
   RETURN Self

    
METHOD getTypeId_0() CLASS ViewHelper
        RETURN Self:f_NO_TYPE

    
METHOD view_0() CLASS ViewHelper
   LOCAL jvrv, jvx := "", jvcN70738, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_componentInterface:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70738
            IF ValType( jvcN70738 ) != "C"
                jvcN70738 := JR_Caught( jvcN70738 )
                IF JR_InstanceOf( jvcN70738, "Exception" )
                l_e := jvcN70738
            l_error := e"Failed to View: "
            IF ( Self:f_componentInterface != NIL )
                l_error := ( JR_Str( l_error ) + JR_GetClass( Self:f_componentInterface ):getName_0() )
            ELSE
                l_error := ( JR_Str( l_error ) + e"Unknown" )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70738 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlDoc_0() CLASS ViewHelper
   LOCAL jvcN71098, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Hmm: " + JR_Str( Self:f_componentInterface:getTransformDocumentInterface_0():getDoc_0() ) ) ) ) )
        RECOVER USING jvcN71098
            IF ValType( jvcN71098 ) != "C"
                jvcN71098 := JR_Caught( jvcN71098 )
                IF JR_InstanceOf( jvcN71098, "Exception" )
                l_e := jvcN71098
            l_error := e"Failed to View: "
            IF ( Self:f_componentInterface != NIL )
                l_error := ( JR_Str( l_error ) + JR_GetClass( Self:f_componentInterface ):getName_0() )
            ELSE
                l_error := ( JR_Str( l_error ) + e"Unknown" )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71098 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getViewObject_0() CLASS ViewHelper
        RETURN Self:f_componentInterface

    
METHOD getTransformInfoInterface_0() CLASS ViewHelper
        RETURN Self:f_componentInterface:getTransformInfoInterface_0()

    
METHOD getTransformDocumentInterface_0() CLASS ViewHelper
        RETURN NIL

    
METHOD setTransformDocumentInterface_1(l_viewDocumentInterface) CLASS ViewHelper
        RETURN NIL



