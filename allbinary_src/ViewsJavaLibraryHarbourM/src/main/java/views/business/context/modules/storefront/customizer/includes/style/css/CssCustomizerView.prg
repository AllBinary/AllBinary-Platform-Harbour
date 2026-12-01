// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.css
#include "hbclass.ch"

CREATE CLASS CssCustomizerView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_styleValidationInterface
   METHOD initFields_CssCustomizerView()
   METHOD jinit_CssCustomizerView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS CssCustomizerView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssCustomizerView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssCustomizerView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssCustomizerView_jstatics
   RETURN Self

METHOD initFields_CssCustomizerView() CLASS CssCustomizerView
   CssCustomizerView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CssCustomizerView_1(l_transformInfoInterface) CLASS CssCustomizerView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_CssCustomizerView()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS CssCustomizerView
        ::addDomNodeInterface_1( Self:f_styleValidationInterface )
    RETURN NIL

    
METHOD view_0() CLASS CssCustomizerView
   LOCAL jvrv, jvx := "", jvcN69805, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69805
            IF ValType( jvcN69805 ) != "C"
                jvcN69805 := JR_Caught( jvcN69805 )
                IF JR_InstanceOf( jvcN69805, "Exception" )
                l_e := jvcN69805
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69805 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



