// Generated Code Do Not Modify
// package views.generic.user
#include "hbclass.ch"

CREATE CLASS NewUserView INHERIT UserView
   VAR f_logUtil
   METHOD initFields_NewUserView()
   METHOD jifaces()
   METHOD jinit_NewUserView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewUserView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewUserView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewUserView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewUserView_jstatics
   RETURN Self

METHOD initFields_NewUserView() CLASS NewUserView
   NewUserView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewUserView
   RETURN " ValidationComponentInterface " + ::UserView:jifaces()

    
METHOD jinit_NewUserView_1(l_transformInfoInterface) CLASS NewUserView
        ::UserView:jinit_UserView_1( l_transformInfoInterface )
        ::initFields_NewUserView()
        Self:f_user := NewUserFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD isValid_0() CLASS NewUserView
   LOCAL jvrv, jvx := "", jvcN70525, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70525
            IF ValType( jvcN70525 ) != "C"
                jvcN70525 := JR_Caught( jvcN70525 )
                IF JR_InstanceOf( jvcN70525, "Exception" )
                l_e := jvcN70525
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70525 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewUserView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70760, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Please Contact Administrator" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70760
            IF ValType( jvcN70760 ) != "C"
                jvcN70760 := JR_Caught( jvcN70760 )
                IF JR_InstanceOf( jvcN70760, "Exception" )
                l_e := jvcN70760
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70760 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewUserView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewUserView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS NewUserView
        RETURN ::UserView:getTransformInfoInterface_0()



