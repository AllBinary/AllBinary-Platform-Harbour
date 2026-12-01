// Generated Code Do Not Modify
// package views.generic.user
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
        ::UsersView:jinit_UsersView_1( l_transformInfoInterface )
        ::initFields_UsersValidationView()
        Self:f_userVector := UserEntityFactory_jcls():getInstance_0():getCustomers_0()
   RETURN Self

    
METHOD isValid_0() CLASS UsersValidationView
   LOCAL jvrv, jvx := "", jvcN70916, l_e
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
        RECOVER USING jvcN70916
            IF ValType( jvcN70916 ) != "C"
                jvcN70916 := JR_Caught( jvcN70916 )
                IF JR_InstanceOf( jvcN70916, "Exception" )
                l_e := jvcN70916
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70916 )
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
   LOCAL jvrv, jvx := "", jvcN71217, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := e"No Users"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71217
            IF ValType( jvcN71217 ) != "C"
                jvcN71217 := JR_Caught( jvcN71217 )
                IF JR_InstanceOf( jvcN71217, "Exception" )
                l_e := jvcN71217
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71217 )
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



