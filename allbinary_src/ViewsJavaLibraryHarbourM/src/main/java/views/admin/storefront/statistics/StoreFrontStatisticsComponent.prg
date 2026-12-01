// Generated Code Do Not Modify
// package views.admin.storefront.statistics
#include "hbclass.ch"

CREATE CLASS StoreFrontStatisticsComponent INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_newStoreFrontInterface
   VAR f_domNodeInterface
   MESSAGE initFields_StoreFrontStatisticsComponent METHOD jm1()
   MESSAGE jinit_StoreFrontStatisticsComponent_1 METHOD jm2(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS StoreFrontStatisticsComponent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontStatisticsComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontStatisticsComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontStatisticsComponent_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontStatisticsComponent
   StoreFrontStatisticsComponent_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS StoreFrontStatisticsComponent
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_StoreFrontStatisticsComponent()
        Self:f_newStoreFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_transformInfoInterface:getStoreName_0() )
        Self:f_domNodeInterface := RealTimeStoreFrontStatisticsView():jinit_RealTimeStoreFrontStatisticsView_2( RealTimeStoreFrontStatistics():jinit_RealTimeStoreFrontStatistics_1( Self:f_newStoreFrontInterface ), ::getWeblisketSession_0():getRole_0() )
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS StoreFrontStatisticsComponent
        ::addDomNodeInterface_1( Self:f_domNodeInterface )
    RETURN NIL

    
METHOD view_0() CLASS StoreFrontStatisticsComponent
   LOCAL jvrv, jvx := "", jvcN71413, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71413
            IF ValType( jvcN71413 ) != "C"
                jvcN71413 := JR_Caught( jvcN71413 )
                IF JR_InstanceOf( jvcN71413, "Exception" )
                l_e := jvcN71413
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71413 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



