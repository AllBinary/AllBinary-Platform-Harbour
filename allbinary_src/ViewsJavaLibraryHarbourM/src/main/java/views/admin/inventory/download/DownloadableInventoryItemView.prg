// Generated Code Do Not Modify
// package views.admin.inventory.download
#include "hbclass.ch"

CREATE CLASS DownloadableInventoryItemView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_id
   VAR f_itemInterface
   VAR f_downloadableItem
   VAR f_requestHashMap
   MESSAGE initFields_DownloadableInventoryItemView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DownloadableInventoryItemView_1 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_DownloadableInventoryItemView_2 METHOD jm3(l_transformInfoInterface, l_empty)
   METHOD getTypeId_0()
   METHOD getFormData_0()
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
   METHOD processFile_1(l_fileItem)
   METHOD unzip_1(l_fileItem)
   METHOD getItemFilePath_0()
   METHOD setRequestHashMap_1(l_requestHashMap)
   METHOD getRequestHashMap_0()
   METHOD getDownloadableItem_0()
ENDCLASS

CREATE CLASS DownloadableInventoryItemView_jstatics
   VAR f_TYPE_ID INIT 11
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadableInventoryItemView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadableInventoryItemView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadableInventoryItemView_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadableInventoryItemView
   DownloadableInventoryItemView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DownloadableInventoryItemView
   RETURN " RequestMapInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS DownloadableInventoryItemView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_DownloadableInventoryItemView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_empty) CLASS DownloadableInventoryItemView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_DownloadableInventoryItemView()
        Self:f_request := ::getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getTypeId_0() CLASS DownloadableInventoryItemView
        RETURN DownloadableInventoryItemView_jcls():f_TYPE_ID

    
METHOD getFormData_0() CLASS DownloadableInventoryItemView
        ::setRequestHashMap_1( MultipartRequestParams():jinit_MultipartRequestParams_1( Self:f_request ):toHashMap_0() )
        Self:f_id := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_ID )
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS DownloadableInventoryItemView
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        IF ( Self:f_downloadableItem != NIL )
            l_vector:add_1( DownloadableItemView():jinit_DownloadableItemView_1( Self:f_downloadableItem ) )
        ENDIF
        ::addDomNodeInterface_1( BasicItemView():jinit_BasicItemView_2( Self:f_itemInterface, l_vector ) )
    RETURN NIL

    
METHOD view_0() CLASS DownloadableInventoryItemView
   LOCAL jvrv, jvx := "", jvcN77163, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77163
            IF ValType( jvcN77163 ) != "C"
                jvcN77163 := JR_Caught( jvcN77163 )
                IF JR_InstanceOf( jvcN77163, "Exception" )
                l_e := jvcN77163
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77163 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD processFile_1(l_fileItem) CLASS DownloadableInventoryItemView
   LOCAL l_fileName, l_fullPath, l_itemResourceFile, l_stringBuffer, l_file, l_byteArray
        l_fileName := l_fileItem:getName_0()
        l_fullPath := ::getItemFilePath_0()
        l_itemResourceFile := AbFile_jcls():createAbFile_1( l_fullPath )
        l_itemResourceFile:mkdir_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_fullPath )
        l_stringBuffer:append_1( l_fileName )
        Self:f_logUtil:putF_3( ( e"FileName: " + l_fileName ), Self, e"processFile()" )
        l_file := AbFile_jcls():createAbFile_1( l_stringBuffer:toString_0() )
        Self:f_logUtil:putF_3( l_file:getPath_0(), Self, e"processFiles()" )
        l_file:createNewFile_0()
        l_byteArray := l_fileItem:get_0()
        FileUtil_jcls():getInstance_0():write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray ), l_file )
    RETURN NIL

    
METHOD unzip_1(l_fileItem) CLASS DownloadableInventoryItemView
   LOCAL l_fileName, l_fullPath, l_stringBuffer, l_file
        l_fileName := l_fileItem:getName_0()
        l_fullPath := ::getItemFilePath_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_fullPath )
        l_stringBuffer:append_1( l_fileName )
        Self:f_logUtil:putF_3( ( e"FileName: " + l_fileName ), Self, e"unzip()" )
        l_file := AbFile_jcls():createAbFile_1( l_stringBuffer:toString_0() )
        Self:f_logUtil:putF_3( l_file:getPath_0(), Self, e"unzip()" )
        ZipFileUtil_jcls():getInstance_0():unzip_3( l_fullPath, l_file, l_fileName )
    RETURN NIL

    
METHOD getItemFilePath_0() CLASS DownloadableInventoryItemView
   LOCAL l_storeFrontInterface, l_filePathData, l_stringBuffer
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
        l_filePathData := FilePathData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
        l_stringBuffer:append_1( l_storeFrontInterface:getCurrentHostNamePath_0() )
        l_stringBuffer:append_1( Self:f_itemInterface:getCategory_0() )
        l_stringBuffer:appendchar_1( l_filePathData:f_SEPARATORCHAR )
        l_stringBuffer:append_1( Self:f_itemInterface:getId_0() )
        l_stringBuffer:appendchar_1( l_filePathData:f_SEPARATORCHAR )
        l_stringBuffer:append_1( Self:f_downloadableItem:getId_0() )
        l_stringBuffer:appendchar_1( l_filePathData:f_SEPARATORCHAR )
        RETURN l_stringBuffer:toString_0()

    
METHOD setRequestHashMap_1(l_requestHashMap) CLASS DownloadableInventoryItemView
        Self:f_requestHashMap := l_requestHashMap
    RETURN NIL

    
METHOD getRequestHashMap_0() CLASS DownloadableInventoryItemView
        RETURN Self:f_requestHashMap

    
METHOD getDownloadableItem_0() CLASS DownloadableInventoryItemView
        RETURN Self:f_downloadableItem



