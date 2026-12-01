// Generated Code Do Not Modify
// package org.allbinary.media.image.cache
#include "hbclass.ch"

CREATE CLASS BufferedImagePoolSingleton INHERIT JObject
   MESSAGE initFields_BufferedImagePoolSingleton METHOD jm1()
   METHOD jinit_BufferedImagePoolSingleton_0()
ENDCLASS

CREATE CLASS BufferedImagePoolSingleton_jstatics
   VAR f_poolInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BufferedImagePoolSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedImagePoolSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedImagePoolSingleton_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN67870, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"BufferedImagePoolSingleton"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            BufferedImagePoolSingleton_jcls():f_poolInterface := PoolInterfaceFactory_jcls():getInstance_3( BufferedImageCacheableFactory():jinit_BufferedImageCacheableFactory_0(), PoolTypeFactory_jcls():getInstance_0():f_VECTOR_POOL, CachePolicyFactory_jcls():getInstance_0():f_MAX_TIME_THOUSAND_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN67870
            IF ValType( jvcN67870 ) != "C"
                jvcN67870 := JR_Caught( jvcN67870 )
                IF JR_InstanceOf( jvcN67870, "Exception" )
                l_e := jvcN67870
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN67870 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD jm1() CLASS BufferedImagePoolSingleton
   BufferedImagePoolSingleton_jcls()
   RETURN Self

    
    
METHOD jinit_BufferedImagePoolSingleton_0() CLASS BufferedImagePoolSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_BufferedImagePoolSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS BufferedImagePoolSingleton_jstatics
        RETURN BufferedImagePoolSingleton_jcls():f_poolInterface



