// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.generic.page
#include "hbclass.ch"

CREATE CLASS PageView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_PageView()
   METHOD jinit_PageView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS PageView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PageView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PageView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PageView_jstatics
   RETURN Self

METHOD initFields_PageView() CLASS PageView
   PageView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PageView_1(l_transformInfoInterface) CLASS PageView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_PageView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD view_0() CLASS PageView
   LOCAL jvrv, jvx := "", jvcN69650, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69650
            IF ValType( jvcN69650 ) != "C"
                jvcN69650 := JR_Caught( jvcN69650 )
                IF JR_InstanceOf( jvcN69650, "Exception" )
                l_e := jvcN69650
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69650 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



