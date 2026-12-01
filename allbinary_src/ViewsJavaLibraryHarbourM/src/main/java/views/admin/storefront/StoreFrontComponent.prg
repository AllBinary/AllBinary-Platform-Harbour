// Generated Code Do Not Modify
// package views.admin.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontComponent INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_newStoreFrontInterface
   METHOD initFields_StoreFrontComponent()
   METHOD jinit_StoreFrontComponent_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS StoreFrontComponent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontComponent_jstatics
   RETURN Self

METHOD initFields_StoreFrontComponent() CLASS StoreFrontComponent
   StoreFrontComponent_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontComponent_1(l_transformInfoInterface) CLASS StoreFrontComponent
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_StoreFrontComponent()
        Self:f_newStoreFrontInterface := StoreFront():jinit_StoreFront_1( ::getPageContext_0():getRequest_0() )
        IF ( Self:f_newStoreFrontInterface:getName_0() == NIL )
            Self:f_newStoreFrontInterface:setName_1( ::getWeblisketSession_0():getStoreName_0() )
        ENDIF
   RETURN Self

    
METHOD view_0() CLASS StoreFrontComponent
   LOCAL jvrv, jvx := "", jvcN71122, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71122
            IF ValType( jvcN71122 ) != "C"
                jvcN71122 := JR_Caught( jvcN71122 )
                IF JR_InstanceOf( jvcN71122, "Exception" )
                l_e := jvcN71122
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71122 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



