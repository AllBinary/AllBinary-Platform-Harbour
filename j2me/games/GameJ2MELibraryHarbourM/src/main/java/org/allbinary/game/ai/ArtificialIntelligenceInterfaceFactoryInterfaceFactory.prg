// Generated Code Do Not Modify
// package org.allbinary.game.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceInterfaceF_343c86c7c0 INHERIT JObject
   VAR f_list
   MESSAGE initFields_ArtificialIntelligenc_e3b7c6576c METHOD jm1()
   MESSAGE jinit_ArtificialIntelligenceInte_a896171fd6 METHOD jm2()
   METHOD clear_0()
   MESSAGE getInstanceFromCollection_1 METHOD jm3(l_hashtable)
   METHOD add_1(l_artificialIntelligenceInterfac_091aa2c577)
ENDCLASS

CREATE CLASS ArtificialIntelligenceInterfaceF_343c86c7c0_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION ArtificialIntelligenceInterfaceF_343c86c7c0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceInterfaceF_343c86c7c0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceInterfaceF_343c86c7c0_jstatics
    ::f_SINGLETON := ArtificialIntelligenceInterfaceF_343c86c7c0():jinit_ArtificialIntelligenceInte_a896171fd6()
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceInterfaceF_343c86c7c0
   ArtificialIntelligenceInterfaceF_343c86c7c0_jcls()
    ::f_list := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
   RETURN Self

METHOD jm2() CLASS ArtificialIntelligenceInterfaceF_343c86c7c0
   ::JObject:jinit_JObject_0()
   ::initFields_ArtificialIntelligenc_e3b7c6576c()
   RETURN Self

    
METHOD clear_0() CLASS ArtificialIntelligenceInterfaceF_343c86c7c0
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    RETURN NIL

    
METHOD jm1() CLASS ArtificialIntelligenceInterfaceF_343c86c7c0_jstatics
        RETURN ArtificialIntelligenceInterfaceF_343c86c7c0_jcls():f_SINGLETON

    
METHOD jm3(l_hashtable) CLASS ArtificialIntelligenceInterfaceF_343c86c7c0
   LOCAL l_typeInteger, l_type, l_artificialIntelligenceInterfac_091aa2c577
        l_typeInteger := l_hashtable:get_1( BasicAI_jcls():f_ID )
        l_type := l_typeInteger:intValue_0()
        l_artificialIntelligenceInterfac_091aa2c577 := Self:f_list:f_objectArray[ JR_I32( l_type - 1 ) + 1 ]
        RETURN l_artificialIntelligenceInterfac_091aa2c577

    
METHOD add_1(l_artificialIntelligenceInterfac_091aa2c577) CLASS ArtificialIntelligenceInterfaceF_343c86c7c0
        Self:f_list:add_1( l_artificialIntelligenceInterfac_091aa2c577 )
    RETURN NIL



