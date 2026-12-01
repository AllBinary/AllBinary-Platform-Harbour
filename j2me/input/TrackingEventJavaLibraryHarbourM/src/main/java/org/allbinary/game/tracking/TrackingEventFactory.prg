// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS TrackingEventFactory INHERIT JObject
   METHOD initFields_TrackingEventFactory()
   METHOD jifaces()
   METHOD jinit_TrackingEventFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS TrackingEventFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrackingEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackingEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackingEventFactory_jstatics
   RETURN Self

METHOD initFields_TrackingEventFactory() CLASS TrackingEventFactory
   TrackingEventFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TrackingEventFactory
   RETURN " AllBinaryEventObjectFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_TrackingEventFactory_0() CLASS TrackingEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TrackingEventFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackingEventFactory
        RETURN TrackingEvent():jinit_TrackingEvent_1( TrackingEventHandler_jcls():getInstance_0() )



