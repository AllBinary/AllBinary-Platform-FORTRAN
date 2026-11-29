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
! package org.allbinary.data.tables.advertisement.areas
module AdvertisementAreasEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use AdvertisementAreaInterface_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: AdvertisementAreasEntityInterface
  contains
    procedure :: jm_get_1 => AdvertisementAreasEntityInterface_jm_get_1
    procedure :: jm_get_2 => AdvertisementAreasEntityInterface_jm_get_2
    procedure :: jm_delete_1 => AdvertisementAreasEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => AdvertisementAreasEntityInterface_jm_insert_1
    procedure :: jm_update_1 => AdvertisementAreasEntityInterface_jm_update_1
  end type


contains

  function AdvertisementAreasEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreasEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreasEntityInterface)
      jresult => object
    end select
  end function

  function AdvertisementAreasEntityInterface_jnew_0() result(this)
    class(AdvertisementAreasEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementAreasEntityInterface'
  end function

  recursive function AdvertisementAreasEntityInterface_jm_get_1(this, j_storeName) result(jresult)
    class(AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementAreasEntityInterface.get'
  end function

  recursive function AdvertisementAreasEntityInterface_jm_get_2(this, j_storeName, j_advertisementAreaName) result(jresult)
    class(AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=*), intent(in) :: j_advertisementAreaName
    class(AdvertisementAreaInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementAreasEntityInterface.get'
  end function

  recursive subroutine AdvertisementAreasEntityInterface_jm_delete_1(this, j_value)
    class(AdvertisementAreasEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: AdvertisementAreasEntityInterface.delete'
  end subroutine

  recursive subroutine AdvertisementAreasEntityInterface_jm_insert_1(this, j_values)
    class(AdvertisementAreasEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: AdvertisementAreasEntityInterface.insert'
  end subroutine

  recursive subroutine AdvertisementAreasEntityInterface_jm_update_1(this, j_updatedValues)
    class(AdvertisementAreasEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: AdvertisementAreasEntityInterface.update'
  end subroutine
end module AdvertisementAreasEntityInterface_m

