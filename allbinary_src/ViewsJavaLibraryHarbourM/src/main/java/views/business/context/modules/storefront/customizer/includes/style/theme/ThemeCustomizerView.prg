// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.theme
#include "hbclass.ch"

CREATE CLASS ThemeCustomizerView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_validationInterface
   METHOD initFields_ThemeCustomizerView()
   METHOD jinit_ThemeCustomizerView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS ThemeCustomizerView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemeCustomizerView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemeCustomizerView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemeCustomizerView_jstatics
   RETURN Self

METHOD initFields_ThemeCustomizerView() CLASS ThemeCustomizerView
   ThemeCustomizerView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ThemeCustomizerView_1(l_transformInfoInterface) CLASS ThemeCustomizerView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_ThemeCustomizerView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS ThemeCustomizerView
        ::addDomNodeInterface_1( Self:f_validationInterface )
    RETURN NIL

    
METHOD view_0() CLASS ThemeCustomizerView
   LOCAL jvrv, jvx := "", jvcN69796, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69796
            IF ValType( jvcN69796 ) != "C"
                jvcN69796 := JR_Caught( jvcN69796 )
                IF JR_InstanceOf( jvcN69796, "Exception" )
                l_e := jvcN69796
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69796 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



