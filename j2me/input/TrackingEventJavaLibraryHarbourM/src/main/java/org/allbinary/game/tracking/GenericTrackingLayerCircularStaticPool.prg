// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS GenericTrackingLayerCircularStaticPool INHERIT AllBinaryLayerCircularPool
   MESSAGE initFields_GenericTrackingLayerC_429eade93d METHOD jm1()
   MESSAGE jinit_GenericTrackingLayerCircul_279eb21367 METHOD jm2()
ENDCLASS

CREATE CLASS GenericTrackingLayerCircularStaticPool_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GenericTrackingLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericTrackingLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericTrackingLayerCircularStaticPool_jstatics
    ::f_SINGLETON := GenericTrackingLayerCircularStaticPool():jinit_GenericTrackingLayerCircul_279eb21367()
   RETURN Self

METHOD jm1() CLASS GenericTrackingLayerCircularStaticPool
   GenericTrackingLayerCircularStaticPool_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericTrackingLayerCircularStaticPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_GenericTrackingLayerC_429eade93d()
   RETURN Self

    
METHOD getInstance_0() CLASS GenericTrackingLayerCircularStaticPool_jstatics
        RETURN GenericTrackingLayerCircularStaticPool_jcls():f_SINGLETON



