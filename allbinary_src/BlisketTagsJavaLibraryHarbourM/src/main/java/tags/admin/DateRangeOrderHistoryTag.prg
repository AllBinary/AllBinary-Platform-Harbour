// Generated Code Do Not Modify
// package tags.admin
#include "hbclass.ch"

CREATE CLASS DateRangeOrderHistoryTag INHERIT StoreValidationTransformTag
   VAR f_logUtil
   VAR f_status
   METHOD initFields_DateRangeOrderHistoryTag()
   METHOD jinit_DateRangeOrderHistoryTag_0()
   METHOD setStatus_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS DateRangeOrderHistoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DateRangeOrderHistoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DateRangeOrderHistoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DateRangeOrderHistoryTag_jstatics
   RETURN Self

METHOD initFields_DateRangeOrderHistoryTag() CLASS DateRangeOrderHistoryTag
   DateRangeOrderHistoryTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DateRangeOrderHistoryTag_0() CLASS DateRangeOrderHistoryTag
        ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0(  )
        ::initFields_DateRangeOrderHistoryTag()
   RETURN Self

    
METHOD setStatus_1(l_value) CLASS DateRangeOrderHistoryTag
        Self:f_status := l_value
    RETURN NIL

    
METHOD doStartTag_0() CLASS DateRangeOrderHistoryTag
   LOCAL jvrv, jvx := "", jvcN69296, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( e"Tag Start", Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            ::setName_1( e"Range Order History View" )
            ::setObjectFile_1( e"views.admin.orderhistory.DateRangeOrderHistoryView" )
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
        RECOVER USING jvcN69296
            IF ValType( jvcN69296 ) != "C"
                jvcN69296 := JR_Caught( jvcN69296 )
                IF JR_InstanceOf( jvcN69296, "Exception" )
                l_e := jvcN69296
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "DateRangeOrderHistoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN69296 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



