// Generated Code Do Not Modify
// package views.admin.storefront.statistics
#include "hbclass.ch"

CREATE CLASS ValidationStoreFrontStatisticsView INHERIT StoreFrontStatisticsComponent
   VAR f_logUtil
   VAR f_newStoreFrontInterface
   MESSAGE initFields_ValidationStoreFrontS_80fa6eb05a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ValidationStoreFrontStatisticsView_1 METHOD jm2(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS ValidationStoreFrontStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationStoreFrontStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationStoreFrontStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationStoreFrontStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS ValidationStoreFrontStatisticsView
   ValidationStoreFrontStatisticsView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ValidationStoreFrontStatisticsView
   RETURN " ValidationComponentInterface " + ::StoreFrontStatisticsComponent:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS ValidationStoreFrontStatisticsView
        ::StoreFrontStatisticsComponent:jinit_StoreFrontStatisticsComponent_1( l_transformInfoInterface )
        ::initFields_ValidationStoreFrontS_80fa6eb05a()
   RETURN Self

    
METHOD isValid_0() CLASS ValidationStoreFrontStatisticsView
   LOCAL l_valid, jvrv, jvx := "", jvcN70631, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70631
            IF ValType( jvcN70631 ) != "C"
                jvcN70631 := JR_Caught( jvcN70631 )
                IF JR_InstanceOf( jvcN70631, "Exception" )
                l_e := jvcN70631
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70631 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationStoreFrontStatisticsView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70901, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Never" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70901
            IF ValType( jvcN70901 ) != "C"
                jvcN70901 := JR_Caught( jvcN70901 )
                IF JR_InstanceOf( jvcN70901, "Exception" )
                l_e := jvcN70901
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70901 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ValidationStoreFrontStatisticsView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationStoreFrontStatisticsView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS ValidationStoreFrontStatisticsView
        RETURN ::StoreFrontStatisticsComponent:getTransformInfoInterface_0()



