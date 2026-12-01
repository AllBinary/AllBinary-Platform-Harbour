// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS Advertisements INHERIT JObject
   VAR f_bannerList
   VAR f_pageList
   VAR f_myRandomFactory
   METHOD initFields_Advertisements()
   METHOD jinit_Advertisements_0()
   METHOD addPage_1(l_advertisementProcessorInterface)
   METHOD startRandomPage_0()
   METHOD processRandomPage_0()
   METHOD stopAllPage_0()
   METHOD addBanner_1(l_advertisementProcessorInterface)
   METHOD startAll_0()
   METHOD stopAllBanner_0()
   METHOD getBanner_1(l_index)
   METHOD stopAll_0()
ENDCLASS

CREATE CLASS Advertisements_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Advertisements_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Advertisements_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Advertisements_jstatics
   RETURN Self

METHOD initFields_Advertisements() CLASS Advertisements
   Advertisements_jcls()
    ::f_bannerList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_pageList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_myRandomFactory := MyRandomFactory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_Advertisements_0() CLASS Advertisements
   ::JObject:jinit_JObject_0()
   ::initFields_Advertisements()
   RETURN Self

    
METHOD addPage_1(l_advertisementProcessorInterface) CLASS Advertisements
        IF ( ! Self:f_pageList:contains_1( l_advertisementProcessorInterface ) )
            Self:f_pageList:add_1( l_advertisementProcessorInterface )
        ENDIF
    RETURN NIL

    
METHOD startRandomPage_0() CLASS Advertisements
   LOCAL l_size, l_random, l_advertisementProcessorInterface
        l_size := Self:f_pageList:size_0()
        IF ( l_size > 0 )
            l_random := Self:f_myRandomFactory:getAbsoluteNextInt_1( l_size )
            l_advertisementProcessorInterface := Self:f_pageList:f_objectArray[ l_random + 1 ]
            l_advertisementProcessorInterface:start_0()
        ENDIF
    RETURN NIL

    
METHOD processRandomPage_0() CLASS Advertisements
   LOCAL l_size, l_random, l_advertisementProcessorInterface
        IF LockedUtil_jcls():getInstance_0():isLocked_0()
            l_size := Self:f_pageList:size_0()
            IF ( l_size > 0 )
                l_random := Self:f_myRandomFactory:getAbsoluteNextInt_1( l_size )
                l_advertisementProcessorInterface := Self:f_pageList:f_objectArray[ l_random + 1 ]
                l_advertisementProcessorInterface:process_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD stopAllPage_0() CLASS Advertisements
   LOCAL l_index, l_advertisementProcessorInterface
        l_index := Self:f_pageList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_advertisementProcessorInterface := Self:f_pageList:f_objectArray[ l_index + 1 ]
            l_advertisementProcessorInterface:stop_0()
        ENDDO
    RETURN NIL

    
METHOD addBanner_1(l_advertisementProcessorInterface) CLASS Advertisements
        IF ( ! Self:f_bannerList:contains_1( l_advertisementProcessorInterface ) )
            Self:f_bannerList:add_1( l_advertisementProcessorInterface )
        ENDIF
    RETURN NIL

    
METHOD startAll_0() CLASS Advertisements
   LOCAL l_index, l_advertisementProcessorInterface
        l_index := Self:f_bannerList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_advertisementProcessorInterface := Self:f_bannerList:f_objectArray[ l_index + 1 ]
            l_advertisementProcessorInterface:start_0()
        ENDDO
    RETURN NIL

    
METHOD stopAllBanner_0() CLASS Advertisements
   LOCAL l_index, l_advertisementProcessorInterface
        l_index := Self:f_bannerList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_advertisementProcessorInterface := Self:f_bannerList:f_objectArray[ l_index + 1 ]
            l_advertisementProcessorInterface:stop_0()
        ENDDO
    RETURN NIL

    
METHOD getBanner_1(l_index) CLASS Advertisements
   LOCAL l_advertisementProcessorInterface
        l_advertisementProcessorInterface := Self:f_bannerList:f_objectArray[ l_index + 1 ]
        RETURN l_advertisementProcessorInterface

    
METHOD stopAll_0() CLASS Advertisements
        ::stopAllBanner_0()
        ::stopAllPage_0()
    RETURN NIL



