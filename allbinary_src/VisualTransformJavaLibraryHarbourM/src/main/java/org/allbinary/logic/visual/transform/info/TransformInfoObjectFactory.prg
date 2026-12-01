// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_TransformInfoObjectFactory METHOD jm1()
   METHOD jinit_TransformInfoObjectFactory_0()
   METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface)
ENDCLASS

CREATE CLASS TransformInfoObjectFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoObjectFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectFactory_jstatics
    ::f_instance := TransformInfoObjectFactory():jinit_TransformInfoObjectFactory_0()
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectFactory
   TransformInfoObjectFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoObjectFactory_jstatics
        RETURN TransformInfoObjectFactory_jcls():f_instance

    
METHOD jinit_TransformInfoObjectFactory_0() CLASS TransformInfoObjectFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectFactory()
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformInfoObjectFactory
   LOCAL l_commonStrings, l_params, l_classes, l_anyType, l_stringBuffer, jvrv, jvx := "", jvcN70151, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:putF_3( ( e"Creating View: " + l_transformInfoInterface:getName_0() ), Self, l_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_params := JR_NewArray( 1, NIL )
            l_classes := JR_NewArray( 1, NIL )
            l_classes[ 1 ] := JR_ClassOf( "TransformInfoInterface" )
            l_params[ 1 ] := l_transformInfoInterface
            l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_transformInfoInterface:getObjectFile_0(), l_classes, l_params )
            IF ( l_anyType == NIL )
                IF ( l_transformInfoInterface != NIL )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"\nNo Such View Name: " )
                    l_stringBuffer:append_1( l_transformInfoInterface:getName_0() )
                    l_stringBuffer:append_1( e"\nNo Such View Object: " )
                    l_stringBuffer:append_1( l_transformInfoInterface:getObjectFile_0() )
                    Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such View Object since transformInfo is null" ) ) )
                ENDIF
            ENDIF
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70151
            IF ValType( jvcN70151 ) != "C"
                jvcN70151 := JR_Caught( jvcN70151 )
                IF JR_InstanceOf( jvcN70151, "LicensingException" )
                l_e := jvcN70151
            l_error := e"Failed To Get Instance: "
            IF ( l_transformInfoInterface != NIL )
                l_error := ( l_error + l_transformInfoInterface:getName_0() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_error, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70151, "Exception" )
                l_e := jvcN70151
            l_error := e"Failed To Get Instance: "
            IF ( l_transformInfoInterface != NIL )
                l_error := ( l_error + l_transformInfoInterface:getName_0() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_error, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70151 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



