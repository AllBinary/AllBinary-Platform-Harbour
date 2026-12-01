// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS ConstrainedMotionRectanglesResul_ec7672f274 INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ConstrainedMotionRect_1cfdd2b320 METHOD jm1()
   MESSAGE jinit_ConstrainedMotionRectangle_5c3e4ddd4a METHOD jm2()
ENDCLASS

CREATE CLASS ConstrainedMotionRectanglesResul_ec7672f274_jstatics
   VAR f_cacheInterface
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION ConstrainedMotionRectanglesResul_ec7672f274_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConstrainedMotionRectanglesResul_ec7672f274_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConstrainedMotionRectanglesResul_ec7672f274_jstatics
   LOCAL l_logUtil, l_commonStrings, l_STATIC_BLOCK, l_instance, jvcN67913, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_STATIC_BLOCK := e"Static Block"
        l_instance := e"MotionRectanglesResultsCacheSingleton"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_logUtil:putF_3( l_commonStrings:f_START, l_instance, l_STATIC_BLOCK )
            ConstrainedMotionRectanglesResul_ec7672f274_jcls():f_cacheInterface := CacheInterfaceFactory_jcls():getInstance_2( CacheTypeFactory_jcls():getInstance_0():f_CACHE, CachePolicyFactory_jcls():getInstance_0():f_ONE_MINUTE_FIVE_MAX )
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

METHOD jm1() CLASS ConstrainedMotionRectanglesResul_ec7672f274
   ConstrainedMotionRectanglesResul_ec7672f274_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
    
METHOD jm2() CLASS ConstrainedMotionRectanglesResul_ec7672f274
   ::JObject:jinit_JObject_0()
   ::initFields_ConstrainedMotionRect_1cfdd2b320()
   RETURN Self

    
METHOD jm1() CLASS ConstrainedMotionRectanglesResul_ec7672f274_jstatics
        RETURN ConstrainedMotionRectanglesResul_ec7672f274_jcls():f_cacheInterface



