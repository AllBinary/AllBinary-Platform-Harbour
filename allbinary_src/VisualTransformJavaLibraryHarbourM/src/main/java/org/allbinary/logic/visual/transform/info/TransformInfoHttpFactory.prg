// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpFactory INHERIT JObject
   METHOD initFields_TransformInfoHttpFactory()
   METHOD jinit_TransformInfoHttpFactory_0()
ENDCLASS

CREATE CLASS TransformInfoHttpFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_propertiesHashMap, l_pageContext)
ENDCLASS

FUNCTION TransformInfoHttpFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpFactory_jstatics
   RETURN Self

METHOD initFields_TransformInfoHttpFactory() CLASS TransformInfoHttpFactory
   TransformInfoHttpFactory_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoHttpFactory_0() CLASS TransformInfoHttpFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoHttpFactory()
   RETURN Self

    
METHOD getInstance_2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpFactory_jstatics
   LOCAL l_logUtil, l_weblisketSession, l_storeFrontInterface, jvrv, jvx := "", jvcN71638, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_propertiesHashMap, l_pageContext )
            IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_weblisketSession:getStoreName_0() ) )
                l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_weblisketSession:getStoreName_0() )
                IF ( l_storeFrontInterface != NIL )
                    jvrv := TransformInfoHttpStore():jinit_TransformInfoHttpStore_3( l_storeFrontInterface, l_propertiesHashMap, l_pageContext )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No StoreFront with: " + l_weblisketSession:getStoreName_0() ) ) ) )
                ENDIF
            ELSE
                jvrv := TransformInfoHttpContext():jinit_TransformInfoHttpContext_2( l_propertiesHashMap, l_pageContext )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN71638
            IF ValType( jvcN71638 ) != "C"
                jvcN71638 := JR_Caught( jvcN71638 )
                IF JR_InstanceOf( jvcN71638, "Exception" )
                l_e := jvcN71638
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"TransformInfoFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71638 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



