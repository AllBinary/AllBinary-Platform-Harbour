// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include "hbclass.ch"

CREATE CLASS Advertisement INHERIT JObject
   VAR f_artist
   VAR f_artistLink
   VAR f_title
   VAR f_dateAdded
   VAR f_directory
   VAR f_framedLink
   VAR f_rank INIT 0
   VAR f_listPrice
   VAR f_ourPrice
   VAR f_image
   VAR f_product
   VAR f_thumbnail
   VAR f_displayInBrowserContraintsInterface
   METHOD initFields_Advertisement()
   METHOD jifaces()
   METHOD jinit_Advertisement_0()
   METHOD getArtist_0()
   METHOD setArtist_1(l_artist)
   METHOD getArtistLink_0()
   METHOD setArtistLink_1(l_artistLink)
   METHOD getTitle_0()
   METHOD setTitle_1(l_title)
   METHOD getDateAdded_0()
   METHOD setDateAdded_1(l_dateAdded)
   METHOD getDirectory_0()
   METHOD setDirectory_1(l_directory)
   METHOD getFramedLink_0()
   METHOD setFramedLink_1(l_framedLink)
   METHOD getListPrice_0()
   METHOD setListPrice_1(l_listPrice)
   METHOD getOurPrice_0()
   METHOD setOurPrice_1(l_ourPrice)
   METHOD getRank_0()
   METHOD setRank_1(l_rank)
   METHOD getImage_0()
   METHOD setImage_1(l_image)
   METHOD getProduct_0()
   METHOD setProduct_1(l_product)
   METHOD getThumbnail_0()
   METHOD setThumbnail_1(l_thumbnail)
   METHOD getDisplayInBrowserContraintsInterface_0()
ENDCLASS

CREATE CLASS Advertisement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Advertisement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Advertisement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Advertisement_jstatics
   RETURN Self

METHOD initFields_Advertisement() CLASS Advertisement
   Advertisement_jcls()
   RETURN Self

METHOD jifaces() CLASS Advertisement
   RETURN " AdvertisementInterface " + ::JObject:jifaces()

    
METHOD jinit_Advertisement_0() CLASS Advertisement
   ::JObject:jinit_JObject_0()
   ::initFields_Advertisement()
        Self:f_displayInBrowserContraintsInterface := NIL
   RETURN Self

    
METHOD getArtist_0() CLASS Advertisement
        RETURN Self:f_artist

    
METHOD setArtist_1(l_artist) CLASS Advertisement
        Self:f_artist := l_artist
    RETURN NIL

    
METHOD getArtistLink_0() CLASS Advertisement
        RETURN Self:f_artistLink

    
METHOD setArtistLink_1(l_artistLink) CLASS Advertisement
        Self:f_artistLink := l_artistLink
    RETURN NIL

    
METHOD getTitle_0() CLASS Advertisement
        RETURN Self:f_title

    
METHOD setTitle_1(l_title) CLASS Advertisement
        Self:f_title := l_title
    RETURN NIL

    
METHOD getDateAdded_0() CLASS Advertisement
        RETURN Self:f_dateAdded

    
METHOD setDateAdded_1(l_dateAdded) CLASS Advertisement
        Self:f_dateAdded := l_dateAdded
    RETURN NIL

    
METHOD getDirectory_0() CLASS Advertisement
        RETURN Self:f_directory

    
METHOD setDirectory_1(l_directory) CLASS Advertisement
        Self:f_directory := l_directory
    RETURN NIL

    
METHOD getFramedLink_0() CLASS Advertisement
        RETURN Self:f_framedLink

    
METHOD setFramedLink_1(l_framedLink) CLASS Advertisement
        Self:f_framedLink := l_framedLink
    RETURN NIL

    
METHOD getListPrice_0() CLASS Advertisement
        RETURN Self:f_listPrice

    
METHOD setListPrice_1(l_listPrice) CLASS Advertisement
        Self:f_listPrice := l_listPrice
    RETURN NIL

    
METHOD getOurPrice_0() CLASS Advertisement
        RETURN Self:f_ourPrice

    
METHOD setOurPrice_1(l_ourPrice) CLASS Advertisement
        Self:f_ourPrice := l_ourPrice
    RETURN NIL

    
METHOD getRank_0() CLASS Advertisement
        RETURN Self:f_rank

    
METHOD setRank_1(l_rank) CLASS Advertisement
        Self:f_rank := l_rank
    RETURN NIL

    
METHOD getImage_0() CLASS Advertisement
        RETURN Self:f_image

    
METHOD setImage_1(l_image) CLASS Advertisement
        Self:f_image := l_image
    RETURN NIL

    
METHOD getProduct_0() CLASS Advertisement
        RETURN Self:f_product

    
METHOD setProduct_1(l_product) CLASS Advertisement
        Self:f_product := l_product
    RETURN NIL

    
METHOD getThumbnail_0() CLASS Advertisement
        RETURN Self:f_thumbnail

    
METHOD setThumbnail_1(l_thumbnail) CLASS Advertisement
        Self:f_thumbnail := l_thumbnail
    RETURN NIL

    
METHOD getDisplayInBrowserContraintsInterface_0() CLASS Advertisement
        RETURN Self:f_displayInBrowserContraintsInterface



