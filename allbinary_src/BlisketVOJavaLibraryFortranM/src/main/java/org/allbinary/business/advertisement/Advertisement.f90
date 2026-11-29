!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.business.advertisement
module Advertisement_m
  use JR_m
  use AdvertisementImageInterface_m
  use AdvertisementProductInterface_m
  use AdvertisementThumbnailInterface_m
  use Money_m
  use DisplayInBrowserContraintsInterface_m
  use AdvertisementInterface_m
  implicit none

  type, extends(AdvertisementInterface) :: Advertisement
    character(len=:), allocatable :: f_artist
    character(len=:), allocatable :: f_artistLink
    character(len=:), allocatable :: f_title
    character(len=:), allocatable :: f_dateAdded
    character(len=:), allocatable :: f_directory
    character(len=:), allocatable :: f_framedLink
    integer(4) :: f_rank = 0
    class(Money), pointer :: f_listPrice => null()
    class(Money), pointer :: f_ourPrice => null()
    class(AdvertisementImageInterface), pointer :: f_image => null()
    class(AdvertisementProductInterface), pointer :: f_product => null()
    class(AdvertisementThumbnailInterface), pointer :: f_thumbnail => null()
    class(DisplayInBrowserContraintsInterface), pointer :: f_displayInBrowserContraintsInterface => null()
  contains
    procedure :: jm_getArtist_0 => Advertisement_jm_getArtist_0
    procedure :: jm_setArtist_1 => Advertisement_jm_setArtist_1
    procedure :: jm_getArtistLink_0 => Advertisement_jm_getArtistLink_0
    procedure :: jm_setArtistLink_1 => Advertisement_jm_setArtistLink_1
    procedure :: jm_getTitle_0 => Advertisement_jm_getTitle_0
    procedure :: jm_setTitle_1 => Advertisement_jm_setTitle_1
    procedure :: jm_getDateAdded_0 => Advertisement_jm_getDateAdded_0
    procedure :: jm_setDateAdded_1 => Advertisement_jm_setDateAdded_1
    procedure :: jm_getDirectory_0 => Advertisement_jm_getDirectory_0
    procedure :: jm_setDirectory_1 => Advertisement_jm_setDirectory_1
    procedure :: jm_getFramedLink_0 => Advertisement_jm_getFramedLink_0
    procedure :: jm_setFramedLink_1 => Advertisement_jm_setFramedLink_1
    procedure :: jm_getListPrice_0 => Advertisement_jm_getListPrice_0
    procedure :: jm_setListPrice_1 => Advertisement_jm_setListPrice_1
    procedure :: jm_getOurPrice_0 => Advertisement_jm_getOurPrice_0
    procedure :: jm_setOurPrice_1 => Advertisement_jm_setOurPrice_1
    procedure :: jm_getRank_0 => Advertisement_jm_getRank_0
    procedure :: jm_setRank_1 => Advertisement_jm_setRank_1
    procedure :: jm_getImage_0 => Advertisement_jm_getImage_0
    procedure :: jm_setImage_1 => Advertisement_jm_setImage_1
    procedure :: jm_getProduct_0 => Advertisement_jm_getProduct_0
    procedure :: jm_setProduct_1 => Advertisement_jm_setProduct_1
    procedure :: jm_getThumbnail_0 => Advertisement_jm_getThumbnail_0
    procedure :: jm_setThumbnail_1 => Advertisement_jm_setThumbnail_1
    procedure :: jm_getDisplayInBrowserContraintsInterface_0 => Advertisement_jm_getDisplayInBrowserContraintsInterface_0
  end type


contains

  function Advertisement_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Advertisement), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Advertisement)
      jresult => object
    end select
  end function

  recursive function Advertisement_jnew_0() result(this)
    class(Advertisement), pointer :: this
    allocate(this)
    this%jclass = 'Advertisement'
    this%f_artist = ''
    this%f_artistLink = ''
    this%f_title = ''
    this%f_dateAdded = ''
    this%f_directory = ''
    this%f_framedLink = ''
    
    
    
    
    
    
    
    
    
    
    
    
    
        this%f_displayInBrowserContraintsInterface => null()
  end function

  recursive function Advertisement_jm_getArtist_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_artist
        return
  end function

  recursive subroutine Advertisement_jm_setArtist_1(this, j_artist)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_artist
        this%f_artist = j_artist
  end subroutine

  recursive function Advertisement_jm_getArtistLink_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_artistLink
        return
  end function

  recursive subroutine Advertisement_jm_setArtistLink_1(this, j_artistLink)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_artistLink
        this%f_artistLink = j_artistLink
  end subroutine

  recursive function Advertisement_jm_getTitle_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_title
        return
  end function

  recursive subroutine Advertisement_jm_setTitle_1(this, j_title)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_title
        this%f_title = j_title
  end subroutine

  recursive function Advertisement_jm_getDateAdded_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_dateAdded
        return
  end function

  recursive subroutine Advertisement_jm_setDateAdded_1(this, j_dateAdded)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_dateAdded
        this%f_dateAdded = j_dateAdded
  end subroutine

  recursive function Advertisement_jm_getDirectory_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_directory
        return
  end function

  recursive subroutine Advertisement_jm_setDirectory_1(this, j_directory)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_directory
        this%f_directory = j_directory
  end subroutine

  recursive function Advertisement_jm_getFramedLink_0(this) result(jresult)
    class(Advertisement), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_framedLink
        return
  end function

  recursive subroutine Advertisement_jm_setFramedLink_1(this, j_framedLink)
    class(Advertisement), target :: this
    character(len=*), intent(in) :: j_framedLink
        this%f_framedLink = j_framedLink
  end subroutine

  recursive function Advertisement_jm_getListPrice_0(this) result(jresult)
    class(Advertisement), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_listPrice
        return
  end function

  recursive subroutine Advertisement_jm_setListPrice_1(this, j_listPrice)
    class(Advertisement), target :: this
    class(Money), target, optional :: j_listPrice
        this%f_listPrice => j_listPrice
  end subroutine

  recursive function Advertisement_jm_getOurPrice_0(this) result(jresult)
    class(Advertisement), target :: this
    class(Money), pointer :: jresult
        jresult => this%f_ourPrice
        return
  end function

  recursive subroutine Advertisement_jm_setOurPrice_1(this, j_ourPrice)
    class(Advertisement), target :: this
    class(Money), target, optional :: j_ourPrice
        this%f_ourPrice => j_ourPrice
  end subroutine

  recursive function Advertisement_jm_getRank_0(this) result(jresult)
    class(Advertisement), target :: this
    integer(4) :: jresult
        jresult = this%f_rank
        return
  end function

  recursive subroutine Advertisement_jm_setRank_1(this, j_rank)
    class(Advertisement), target :: this
    integer(4), value :: j_rank
        this%f_rank = j_rank
  end subroutine

  recursive function Advertisement_jm_getImage_0(this) result(jresult)
    class(Advertisement), target :: this
    class(AdvertisementImageInterface), pointer :: jresult
        jresult => this%f_image
        return
  end function

  recursive subroutine Advertisement_jm_setImage_1(this, j_AdvertisementImageInterface)
    class(Advertisement), target :: this
    class(AdvertisementImageInterface), target, optional :: j_AdvertisementImageInterface
        this%f_image => j_AdvertisementImageInterface
  end subroutine

  recursive function Advertisement_jm_getProduct_0(this) result(jresult)
    class(Advertisement), target :: this
    class(AdvertisementProductInterface), pointer :: jresult
        jresult => this%f_product
        return
  end function

  recursive subroutine Advertisement_jm_setProduct_1(this, j_AdvertisementProductInterface)
    class(Advertisement), target :: this
    class(AdvertisementProductInterface), target, optional :: j_AdvertisementProductInterface
        this%f_product => j_AdvertisementProductInterface
  end subroutine

  recursive function Advertisement_jm_getThumbnail_0(this) result(jresult)
    class(Advertisement), target :: this
    class(AdvertisementThumbnailInterface), pointer :: jresult
        jresult => this%f_thumbnail
        return
  end function

  recursive subroutine Advertisement_jm_setThumbnail_1(this, j_AdvertisementThumbnailInterface)
    class(Advertisement), target :: this
    class(AdvertisementThumbnailInterface), target, optional :: j_AdvertisementThumbnailInterface
        this%f_thumbnail => j_AdvertisementThumbnailInterface
  end subroutine

  recursive function Advertisement_jm_getDisplayInBrowserContraintsInterface_0(this) result(jresult)
    class(Advertisement), target :: this
    class(DisplayInBrowserContraintsInterface), pointer :: jresult
        jresult => this%f_displayInBrowserContraintsInterface
        return
  end function
end module Advertisement_m

