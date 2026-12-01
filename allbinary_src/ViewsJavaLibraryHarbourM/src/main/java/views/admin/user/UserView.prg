// Generated Code Do Not Modify
// package views.admin.user
#include "hbclass.ch"

CREATE CLASS UserView INHERIT HttpContextView
   VAR f_logUtil
   VAR f_user
   METHOD initFields_UserView()
   METHOD jinit_UserView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS UserView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserView_jstatics
   RETURN Self

METHOD initFields_UserView() CLASS UserView
   UserView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UserView_1(l_transformInfoInterface) CLASS UserView
        ::HttpContextView:jinit_HttpContextView_1( l_transformInfoInterface )
        ::initFields_UserView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS UserView
        ::addDomNodeInterface_1( UserDomNode():jinit_UserDomNode_1( Self:f_user ) )
    RETURN NIL

    
METHOD view_0() CLASS UserView
   LOCAL jvrv, jvx := "", jvcN70230, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpContextView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70230
            IF ValType( jvcN70230 ) != "C"
                jvcN70230 := JR_Caught( jvcN70230 )
                IF JR_InstanceOf( jvcN70230, "Exception" )
                l_e := jvcN70230
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70230 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



