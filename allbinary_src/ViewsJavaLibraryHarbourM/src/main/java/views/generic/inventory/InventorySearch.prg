// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventorySearch INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_basicItemData
   VAR f_searchRequest
   METHOD initFields_InventorySearch()
   METHOD jifaces()
   METHOD jinit_InventorySearch_1(l_searchRequest)
   METHOD searchSingleStaticPage_0()
   METHOD searchSingleDynamicPage_0()
   METHOD search_0()
   METHOD getProduct_1(l_product)
ENDCLASS

CREATE CLASS InventorySearch_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventorySearch_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventorySearch_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventorySearch_jstatics
   RETURN Self

METHOD initFields_InventorySearch() CLASS InventorySearch
   InventorySearch_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InventorySearch
   RETURN " InventoryViewSearchInterface " + ::JObject:jifaces()

    
METHOD jinit_InventorySearch_1(l_searchRequest) CLASS InventorySearch
        ::JObject:jinit_JObject_0(  )
        ::initFields_InventorySearch()
        Self:f_searchRequest := l_searchRequest
   RETURN Self

    
METHOD searchSingleStaticPage_0() CLASS InventorySearch
   LOCAL l_storeFront, l_searchParams, l_columnValueHashMap, l_file, jvrv, jvx := "", l_stringBuffer, l_filePath, jvcN74798, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFront := Self:f_searchRequest:getStoreFront_0()
            l_searchParams := Self:f_searchRequest:getParams_0()
            l_columnValueHashMap := l_searchParams:get_0()
            l_file := StaticPagesEntity():jinit_StaticPagesEntity_0():getFile_2( l_storeFront:getName_0(), Replace():jinit_Replace_2( e"-", CommonSeps_jcls():getInstance_0():f_SPACE ):all_1( l_columnValueHashMap:get_1( ::f_basicItemData:f_KEYWORDS ) ) )
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_file )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( l_storeFront:getCurrentHostName_0() )
                l_stringBuffer:append_1( l_storeFront:getCurrentHostNamePath_0() )
                l_stringBuffer:append_1( l_storeFront:getStaticPath_0() )
                l_stringBuffer:append_1( l_file )
                l_stringBuffer:append_1( Self:f_searchRequest:getParams_0():getEndPage_0() )
                l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
                l_stringBuffer:append_1( InputOutputTypeData_jcls():getInstance_0():f_DEFAULT )
                l_filePath := Replace():jinit_Replace_2( CommonSeps_jcls():getInstance_0():f_SPACE, e"%20" ):all_1( l_stringBuffer:toString_0() )
                jvrv := l_filePath
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN74798
            IF ValType( jvcN74798 ) != "C"
                jvcN74798 := JR_Caught( jvcN74798 )
                IF JR_InstanceOf( jvcN74798, "Exception" )
                l_e := jvcN74798
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"searchSingleStaticPage", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Failed retrieve Single Product Page Static" ) ) )
                ELSE
                    Break( jvcN74798 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD searchSingleDynamicPage_0() CLASS InventorySearch
   LOCAL l_str, jvrv, jvx := "", jvcN75833, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_str := ::search_0()
            jvrv := l_str[ Self:f_searchRequest:getParams_0():getStartPageInt_0():intValue_0() + 1 ]
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75833
            IF ValType( jvcN75833 ) != "C"
                jvcN75833 := JR_Caught( jvcN75833 )
                IF JR_InstanceOf( jvcN75833, "Exception" )
                l_e := jvcN75833
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"searchSingleDynamicPage", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Failed retrieve Single Product Page Dynamically" ) ) )
                ELSE
                    Break( jvcN75833 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD search_0() CLASS InventorySearch
   LOCAL l_abeClientInformation, l_inventorySearchUtil, l_vector
        l_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
        l_inventorySearchUtil := InventorySearchUtil_jcls():getInstance_0()
        l_vector := l_inventorySearchUtil:getBasicItemIdColumn_1( Self:f_searchRequest )
        RETURN l_inventorySearchUtil:search_3( l_abeClientInformation, ::f_searchRequest, l_vector )

    
METHOD getProduct_1(l_product) CLASS InventorySearch
   LOCAL l_abeClientInformation
        l_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
        RETURN InventorySearchProductUtil_jcls():getInstance_0():getProduct_3( l_abeClientInformation, Self:f_searchRequest, l_product )



