// Generated Code Do Not Modify
// package tags.generic.order
#include "hbclass.ch"

CREATE CLASS OrderTag INHERIT StoreValidationTransformTag
   METHOD initFields_OrderTag()
   METHOD jinit_OrderTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS OrderTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderTag_jstatics
   RETURN Self

METHOD initFields_OrderTag() CLASS OrderTag
   OrderTag_jcls()
   RETURN Self

    
METHOD jinit_OrderTag_0() CLASS OrderTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_OrderTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS OrderTag
   LOCAL jvrv, jvx := "", jvcN67431, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Basic Order View" )
            ::setObjectFile_1( e"views.generic.order.ValidationView" )
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67431
            IF ValType( jvcN67431 ) != "C"
                jvcN67431 := JR_Caught( jvcN67431 )
                IF JR_InstanceOf( jvcN67431, "Exception" )
                l_e := jvcN67431
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67431 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



