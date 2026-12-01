// Generated Code Do Not Modify
// package tags.generic.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementTag INHERIT StoreValidationTransformTag
   METHOD initFields_AdvertisementTag()
   METHOD jinit_AdvertisementTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS AdvertisementTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementTag_jstatics
   RETURN Self

METHOD initFields_AdvertisementTag() CLASS AdvertisementTag
   AdvertisementTag_jcls()
   RETURN Self

    
METHOD jinit_AdvertisementTag_0() CLASS AdvertisementTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_AdvertisementTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS AdvertisementTag
   LOCAL jvrv, jvx := "", jvcN67382, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Basic Ad View" )
            ::setObjectFile_1( e"views.generic.advertisement.ValidationView" )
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
        RECOVER USING jvcN67382
            IF ValType( jvcN67382 ) != "C"
                jvcN67382 := JR_Caught( jvcN67382 )
                IF JR_InstanceOf( jvcN67382, "Exception" )
                l_e := jvcN67382
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "AdvertisementTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67382 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



