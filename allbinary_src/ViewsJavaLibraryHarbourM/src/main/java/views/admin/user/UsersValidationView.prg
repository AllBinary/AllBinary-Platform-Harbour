// Generated Code Do Not Modify
// package views.admin.user
#include "hbclass.ch"

CREATE CLASS UsersValidationView INHERIT UsersView
   VAR f_logUtil
   METHOD initFields_UsersValidationView()
   METHOD jifaces()
   METHOD jinit_UsersValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UsersValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UsersValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsersValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsersValidationView_jstatics
   RETURN Self

METHOD initFields_UsersValidationView() CLASS UsersValidationView
   UsersValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UsersValidationView
   RETURN " ValidationComponentInterface " + ::UsersView:jifaces()

    
METHOD jinit_UsersValidationView_1(l_transformInfoInterface) CLASS UsersValidationView
   LOCAL l_httpTransformInfoInterface, l_role, l_userRole
        ::UsersView:jinit_UsersView_1( l_transformInfoInterface )
        ::initFields_UsersValidationView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        l_role := l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( UserRoleData_jcls():f_NAME:toString_0() )
        l_userRole := UserRoleB_jcls():getRole_1( l_role )
        Self:f_userVector := UserEntityFactory_jcls():getInstance_0():getUsersWithRole_1( l_userRole )
   RETURN Self

    
METHOD isValid_0() CLASS UsersValidationView
   LOCAL jvrv, jvx := "", jvcN71458, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_userVector:size_0() > 0 )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN71458
            IF ValType( jvcN71458 ) != "C"
                jvcN71458 := JR_Caught( jvcN71458 )
                IF JR_InstanceOf( jvcN71458, "Exception" )
                l_e := jvcN71458
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71458 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS UsersValidationView
   LOCAL jvrv, jvx := "", jvcN71759, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := e"No Users"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71759
            IF ValType( jvcN71759 ) != "C"
                jvcN71759 := JR_Caught( jvcN71759 )
                IF JR_InstanceOf( jvcN71759, "Exception" )
                l_e := jvcN71759
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71759 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS UsersValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UsersValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UsersValidationView
        RETURN ::UsersView:getTransformInfoInterface_0()



