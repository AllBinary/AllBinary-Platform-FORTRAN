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
module AdvertisementsInterface_m
  use JR_m
  use AdvertisementInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementsInterface
  contains
    procedure :: jm_add_1 => AdvertisementsInterface_jm_add_1
    procedure :: jm_get_1 => AdvertisementsInterface_jm_get_1
    procedure :: jm_getCurrentPageNum_0 => AdvertisementsInterface_jm_getCurrentPageNum_0
    procedure :: jm_getErrorDescription_0 => AdvertisementsInterface_jm_getErrorDescription_0
    procedure :: jm_getErrorNum_0 => AdvertisementsInterface_jm_getErrorNum_0
    procedure :: jm_getNumberOfPosters_0 => AdvertisementsInterface_jm_getNumberOfPosters_0
    procedure :: jm_getNumberOfProductsInPage_0 => AdvertisementsInterface_jm_getNumberOfProductsInPage_0
    procedure :: jm_getStatusCode_0 => AdvertisementsInterface_jm_getStatusCode_0
    procedure :: jm_getTotalNumberOfProducts_0 => AdvertisementsInterface_jm_getTotalNumberOfProducts_0
    procedure :: jm_isSearchValid_0 => AdvertisementsInterface_jm_isSearchValid_0
    procedure :: jm_setCurrentPageNum_1 => AdvertisementsInterface_jm_setCurrentPageNum_1
    procedure :: jm_setErrorDescription_1 => AdvertisementsInterface_jm_setErrorDescription_1
    procedure :: jm_setErrorNum_1 => AdvertisementsInterface_jm_setErrorNum_1
    procedure :: jm_setNumberOfProductsInPage_1 => AdvertisementsInterface_jm_setNumberOfProductsInPage_1
    procedure :: jm_setStatusCode_1 => AdvertisementsInterface_jm_setStatusCode_1
    procedure :: jm_setTotalNumberOfProducts_1 => AdvertisementsInterface_jm_setTotalNumberOfProducts_1
    procedure :: jm_toString_0 => AdvertisementsInterface_jm_toString_0
  end type


contains

  function AdvertisementsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementsInterface)
      jresult => object
    end select
  end function

  function AdvertisementsInterface_jnew_0() result(this)
    class(AdvertisementsInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementsInterface'
  end function

  recursive subroutine AdvertisementsInterface_jm_add_1(this, j_advertisementInterface)
    class(AdvertisementsInterface), target :: this
    class(AdvertisementInterface), target, optional :: j_advertisementInterface
    error stop 'AbstractMethodError: AdvertisementsInterface.add'
  end subroutine

  recursive function AdvertisementsInterface_jm_get_1(this, j_index) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4), value :: j_index
    class(AdvertisementInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.get'
  end function

  recursive function AdvertisementsInterface_jm_getCurrentPageNum_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getCurrentPageNum'
  end function

  recursive function AdvertisementsInterface_jm_getErrorDescription_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getErrorDescription'
  end function

  recursive function AdvertisementsInterface_jm_getErrorNum_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getErrorNum'
  end function

  recursive function AdvertisementsInterface_jm_getNumberOfPosters_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getNumberOfPosters'
  end function

  recursive function AdvertisementsInterface_jm_getNumberOfProductsInPage_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getNumberOfProductsInPage'
  end function

  recursive function AdvertisementsInterface_jm_getStatusCode_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getStatusCode'
  end function

  recursive function AdvertisementsInterface_jm_getTotalNumberOfProducts_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.getTotalNumberOfProducts'
  end function

  recursive function AdvertisementsInterface_jm_isSearchValid_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.isSearchValid'
  end function

  recursive subroutine AdvertisementsInterface_jm_setCurrentPageNum_1(this, j_currentPageNum)
    class(AdvertisementsInterface), target :: this
    integer(4), value :: j_currentPageNum
    error stop 'AbstractMethodError: AdvertisementsInterface.setCurrentPageNum'
  end subroutine

  recursive subroutine AdvertisementsInterface_jm_setErrorDescription_1(this, j_errorDescription)
    class(AdvertisementsInterface), target :: this
    character(len=*), intent(in) :: j_errorDescription
    error stop 'AbstractMethodError: AdvertisementsInterface.setErrorDescription'
  end subroutine

  recursive subroutine AdvertisementsInterface_jm_setErrorNum_1(this, j_errorNum)
    class(AdvertisementsInterface), target :: this
    character(len=*), intent(in) :: j_errorNum
    error stop 'AbstractMethodError: AdvertisementsInterface.setErrorNum'
  end subroutine

  recursive subroutine AdvertisementsInterface_jm_setNumberOfProductsInPage_1(this, j_numberOfProductsInPage)
    class(AdvertisementsInterface), target :: this
    integer(4), value :: j_numberOfProductsInPage
    error stop 'AbstractMethodError: AdvertisementsInterface.setNumberOfProductsInPage'
  end subroutine

  recursive subroutine AdvertisementsInterface_jm_setStatusCode_1(this, j_statusCode)
    class(AdvertisementsInterface), target :: this
    integer(4), value :: j_statusCode
    error stop 'AbstractMethodError: AdvertisementsInterface.setStatusCode'
  end subroutine

  recursive subroutine AdvertisementsInterface_jm_setTotalNumberOfProducts_1(this, j_totalNumberOfProducts)
    class(AdvertisementsInterface), target :: this
    integer(4), value :: j_totalNumberOfProducts
    error stop 'AbstractMethodError: AdvertisementsInterface.setTotalNumberOfProducts'
  end subroutine

  recursive function AdvertisementsInterface_jm_toString_0(this) result(jresult)
    class(AdvertisementsInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementsInterface.toString'
  end function
end module AdvertisementsInterface_m

