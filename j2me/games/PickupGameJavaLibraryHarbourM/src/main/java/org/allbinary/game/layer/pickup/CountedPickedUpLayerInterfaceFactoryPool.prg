// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS CountedPickedUpLayerInterfaceFactoryPool INHERIT JObject
   VAR f_list
   MESSAGE initFields_CountedPickedUpLayerI_44469d68a6 METHOD jm1()
   MESSAGE jinit_CountedPickedUpLayerInterf_b17847d250 METHOD jm2()
   METHOD getList_0()
ENDCLASS

CREATE CLASS CountedPickedUpLayerInterfaceFactoryPool_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD init_0()
ENDCLASS

FUNCTION CountedPickedUpLayerInterfaceFactoryPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CountedPickedUpLayerInterfaceFactoryPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CountedPickedUpLayerInterfaceFactoryPool_jstatics
    ::f_SINGLETON := CountedPickedUpLayerInterfaceFactoryPool():jinit_CountedPickedUpLayerInterf_b17847d250()
   RETURN Self

METHOD jm1() CLASS CountedPickedUpLayerInterfaceFactoryPool
   CountedPickedUpLayerInterfaceFactoryPool_jcls()
   RETURN Self

    
METHOD jm2() CLASS CountedPickedUpLayerInterfaceFactoryPool
   ::JObject:jinit_JObject_0()
   ::initFields_CountedPickedUpLayerI_44469d68a6()
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getList_0() CLASS CountedPickedUpLayerInterfaceFactoryPool
        RETURN Self:f_list

    
METHOD getInstance_0() CLASS CountedPickedUpLayerInterfaceFactoryPool_jstatics
        RETURN CountedPickedUpLayerInterfaceFactoryPool_jcls():f_SINGLETON

    
METHOD init_0() CLASS CountedPickedUpLayerInterfaceFactoryPool_jstatics
        CountedPickedUpLayerInterfaceFactoryPool_jcls():f_SINGLETON := CountedPickedUpLayerInterfaceFactoryPool():jinit_CountedPickedUpLayerInterf_b17847d250()
    RETURN NIL



