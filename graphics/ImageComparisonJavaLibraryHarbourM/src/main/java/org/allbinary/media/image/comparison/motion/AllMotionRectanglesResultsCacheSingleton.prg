// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS AllMotionRectanglesResultsCacheSingleton INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_AllMotionRectanglesRe_79b8d821b5 METHOD jm1()
   MESSAGE jinit_AllMotionRectanglesResults_5346b8839f METHOD jm2()
ENDCLASS

CREATE CLASS AllMotionRectanglesResultsCacheSingleton_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AllMotionRectanglesResultsCacheSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllMotionRectanglesResultsCacheSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllMotionRectanglesResultsCacheSingleton_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN67913, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"MotionRectanglesResultsCacheSingleton"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            AllMotionRectanglesResultsCacheSingleton_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_ONE_MINUTE_FIVE_MAX )
            l_logUtil:putF_3( l_commonStrings:f_END, l_instance, l_STATIC_BLOCK )
        RECOVER USING jvcN67913
            IF ValType( jvcN67913 ) != "C"
                jvcN67913 := JR_Caught( jvcN67913 )
                IF JR_InstanceOf( jvcN67913, "Exception" )
                l_e := jvcN67913
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_instance, l_STATIC_BLOCK, l_e )
                ELSE
                    Break( jvcN67913 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

METHOD jm1() CLASS AllMotionRectanglesResultsCacheSingleton
   AllMotionRectanglesResultsCacheSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jm2() CLASS AllMotionRectanglesResultsCacheSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_AllMotionRectanglesRe_79b8d821b5()
   RETURN Self

    
METHOD getInstance_0() CLASS AllMotionRectanglesResultsCacheSingleton_jstatics
        RETURN AllMotionRectanglesResultsCacheSingleton_jcls():f_cacheInterface



