// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS UserTag INHERIT TableTag
   VAR f_role
   VAR f_enable
   METHOD initFields_UserTag()
   METHOD jinit_UserTag_0()
   METHOD setRole_1(l_value)
   METHOD setEnable_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS UserTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserTag_jstatics
   RETURN Self

METHOD initFields_UserTag() CLASS UserTag
   UserTag_jcls()
   RETURN Self

    
METHOD jinit_UserTag_0() CLASS UserTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_UserTag()
        ::setTagHelperFactory_1( UserHelperFactory():jinit_UserHelperFactory_0() )
        ::setTagRequestHelperFactory_1( UserHelperFactory():jinit_UserHelperFactory_0() )
   RETURN Self

    
METHOD setRole_1(l_value) CLASS UserTag
        Self:f_role := l_value
        ::getPropertiesHashMap_0():put_2( UserRoleData_jcls():f_NAME, Self:f_role )
    RETURN NIL

    
METHOD setEnable_1(l_value) CLASS UserTag
        Self:f_enable := l_value
        ::getPropertiesHashMap_0():put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enable )
    RETURN NIL

    
METHOD doStartTag_0() CLASS UserTag
   LOCAL jvrv, jvx := "", jvcN67546, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                jvrv := ::TableTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := JR_GetStatic( "UserTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67546
            IF ValType( jvcN67546 ) != "C"
                jvcN67546 := JR_Caught( jvcN67546 )
                IF JR_InstanceOf( jvcN67546, "Exception" )
                l_e := jvcN67546
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "UserTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67546 )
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



