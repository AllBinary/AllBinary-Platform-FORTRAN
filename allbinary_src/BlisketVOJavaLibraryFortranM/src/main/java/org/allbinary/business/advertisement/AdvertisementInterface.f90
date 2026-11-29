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
module AdvertisementInterface_m
  use JR_m
  use AdvertisementImageInterface_m
  use AdvertisementProductInterface_m
  use AdvertisementThumbnailInterface_m
  use Money_m
  use DisplayInBrowserContraintsInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementInterface
  contains
    procedure :: jm_getArtist_0 => AdvertisementInterface_jm_getArtist_0
    procedure :: jm_getArtistLink_0 => AdvertisementInterface_jm_getArtistLink_0
    procedure :: jm_getTitle_0 => AdvertisementInterface_jm_getTitle_0
    procedure :: jm_getDateAdded_0 => AdvertisementInterface_jm_getDateAdded_0
    procedure :: jm_getDirectory_0 => AdvertisementInterface_jm_getDirectory_0
    procedure :: jm_getFramedLink_0 => AdvertisementInterface_jm_getFramedLink_0
    procedure :: jm_getListPrice_0 => AdvertisementInterface_jm_getListPrice_0
    procedure :: jm_getOurPrice_0 => AdvertisementInterface_jm_getOurPrice_0
    procedure :: jm_getRank_0 => AdvertisementInterface_jm_getRank_0
    procedure :: jm_getImage_0 => AdvertisementInterface_jm_getImage_0
    procedure :: jm_getProduct_0 => AdvertisementInterface_jm_getProduct_0
    procedure :: jm_getThumbnail_0 => AdvertisementInterface_jm_getThumbnail_0
    procedure :: jm_getDisplayInBrowserContraintsInterface_0 => AdvertisementInterface_jm_getDisplayInBrowserContraint_4ef2245f
    procedure :: jm_setArtist_1 => AdvertisementInterface_jm_setArtist_1
    procedure :: jm_setArtistLink_1 => AdvertisementInterface_jm_setArtistLink_1
    procedure :: jm_setTitle_1 => AdvertisementInterface_jm_setTitle_1
    procedure :: jm_setDateAdded_1 => AdvertisementInterface_jm_setDateAdded_1
    procedure :: jm_setDirectory_1 => AdvertisementInterface_jm_setDirectory_1
    procedure :: jm_setFramedLink_1 => AdvertisementInterface_jm_setFramedLink_1
    procedure :: jm_setRank_1 => AdvertisementInterface_jm_setRank_1
    procedure :: jm_setImage_1 => AdvertisementInterface_jm_setImage_1
    procedure :: jm_setProduct_1 => AdvertisementInterface_jm_setProduct_1
    procedure :: jm_setThumbnail_1 => AdvertisementInterface_jm_setThumbnail_1
  end type


contains

  function AdvertisementInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementInterface)
      jresult => object
    end select
  end function

  function AdvertisementInterface_jnew_0() result(this)
    class(AdvertisementInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementInterface'
  end function

  recursive function AdvertisementInterface_jm_getArtist_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getArtist'
  end function

  recursive function AdvertisementInterface_jm_getArtistLink_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getArtistLink'
  end function

  recursive function AdvertisementInterface_jm_getTitle_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getTitle'
  end function

  recursive function AdvertisementInterface_jm_getDateAdded_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getDateAdded'
  end function

  recursive function AdvertisementInterface_jm_getDirectory_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getDirectory'
  end function

  recursive function AdvertisementInterface_jm_getFramedLink_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getFramedLink'
  end function

  recursive function AdvertisementInterface_jm_getListPrice_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getListPrice'
  end function

  recursive function AdvertisementInterface_jm_getOurPrice_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getOurPrice'
  end function

  recursive function AdvertisementInterface_jm_getRank_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getRank'
  end function

  recursive function AdvertisementInterface_jm_getImage_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(AdvertisementImageInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getImage'
  end function

  recursive function AdvertisementInterface_jm_getProduct_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(AdvertisementProductInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getProduct'
  end function

  recursive function AdvertisementInterface_jm_getThumbnail_0(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(AdvertisementThumbnailInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getThumbnail'
  end function

  recursive function AdvertisementInterface_jm_getDisplayInBrowserContraint_4ef2245f(this) result(jresult)
    class(AdvertisementInterface), target :: this
    class(DisplayInBrowserContraintsInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementInterface.getDisplayInBrowserContraintsInterface'
  end function

  recursive subroutine AdvertisementInterface_jm_setArtist_1(this, j_artist)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_artist
    error stop 'AbstractMethodError: AdvertisementInterface.setArtist'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setArtistLink_1(this, j_artistLink)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_artistLink
    error stop 'AbstractMethodError: AdvertisementInterface.setArtistLink'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setTitle_1(this, j_title)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_title
    error stop 'AbstractMethodError: AdvertisementInterface.setTitle'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setDateAdded_1(this, j_dateAdded)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_dateAdded
    error stop 'AbstractMethodError: AdvertisementInterface.setDateAdded'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setDirectory_1(this, j_directory)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_directory
    error stop 'AbstractMethodError: AdvertisementInterface.setDirectory'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setFramedLink_1(this, j_framedLink)
    class(AdvertisementInterface), target :: this
    character(len=*), intent(in) :: j_framedLink
    error stop 'AbstractMethodError: AdvertisementInterface.setFramedLink'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setRank_1(this, j_rank)
    class(AdvertisementInterface), target :: this
    integer(4), value :: j_rank
    error stop 'AbstractMethodError: AdvertisementInterface.setRank'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setImage_1(this, j_AdvertisementImageInterface)
    class(AdvertisementInterface), target :: this
    class(AdvertisementImageInterface), target, optional :: j_AdvertisementImageInterface
    error stop 'AbstractMethodError: AdvertisementInterface.setImage'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setProduct_1(this, j_AdvertisementProductInterface)
    class(AdvertisementInterface), target :: this
    class(AdvertisementProductInterface), target, optional :: j_AdvertisementProductInterface
    error stop 'AbstractMethodError: AdvertisementInterface.setProduct'
  end subroutine

  recursive subroutine AdvertisementInterface_jm_setThumbnail_1(this, j_AdvertisementThumbnailInterface)
    class(AdvertisementInterface), target :: this
    class(AdvertisementThumbnailInterface), target, optional :: j_AdvertisementThumbnailInterface
    error stop 'AbstractMethodError: AdvertisementInterface.setThumbnail'
  end subroutine
end module AdvertisementInterface_m

