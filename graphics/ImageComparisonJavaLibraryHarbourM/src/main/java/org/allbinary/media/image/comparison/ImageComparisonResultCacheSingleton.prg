// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonResultCacheSingleton INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ImageComparisonResult_2e6a7debb9 METHOD jm1()
   MESSAGE jinit_ImageComparisonResultCacheSingleton_0 METHOD jm2()
ENDCLASS

CREATE CLASS ImageComparisonResultCacheSingleton_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageComparisonResultCacheSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonResultCacheSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonResultCacheSingleton_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN67908, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"ImageComparisonCacheSingleton"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            ImageComparisonResultCacheSingleton_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_ONE_MINUTE_FIVE_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN67908
            IF ValType( jvcN67908 ) != "C"
                jvcN67908 := JR_Caught( jvcN67908 )
                IF JR_InstanceOf( jvcN67908, "Exception" )
                l_e := jvcN67908
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN67908 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD jm1() CLASS ImageComparisonResultCacheSingleton
   ImageComparisonResultCacheSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jm2() CLASS ImageComparisonResultCacheSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparisonResult_2e6a7debb9()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageComparisonResultCacheSingleton_jstatics
        RETURN ImageComparisonResultCacheSingleton_jcls():f_cacheInterface



