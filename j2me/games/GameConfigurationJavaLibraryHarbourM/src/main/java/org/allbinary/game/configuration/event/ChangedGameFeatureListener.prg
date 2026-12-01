// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS ChangedGameFeatureListener INHERIT BaseChangedGameFeatureListener
   MESSAGE initFields_ChangedGameFeatureListener METHOD jm1()
   METHOD jinit_ChangedGameFeatureListener_0()
   METHOD isChangedGameConfiguration_1(l_gameConfiguration)
ENDCLASS

CREATE CLASS ChangedGameFeatureListener_jstatics
   VAR f_gameFeatureListener
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ChangedGameFeatureListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChangedGameFeatureListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChangedGameFeatureListener_jstatics
    ::f_gameFeatureListener := ChangedGameFeatureListener():jinit_ChangedGameFeatureListener_0()
   RETURN Self

METHOD jm1() CLASS ChangedGameFeatureListener
   ChangedGameFeatureListener_jcls()
   RETURN Self

METHOD jinit_ChangedGameFeatureListener_0() CLASS ChangedGameFeatureListener
   ::BaseChangedGameFeatureListener:jinit_BaseChangedGameFeatureListener_0()
   ::initFields_ChangedGameFeatureListener()
   RETURN Self

    
METHOD getInstance_0() CLASS ChangedGameFeatureListener_jstatics
        RETURN ChangedGameFeatureListener_jcls():f_gameFeatureListener

    
METHOD isChangedGameConfiguration_1(l_gameConfiguration) CLASS ChangedGameFeatureListener
        RETURN Self:f_list:contains_1( l_gameConfiguration )



