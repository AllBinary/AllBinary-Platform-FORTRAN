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
! package org.allbinary.data.tables.advertisement
module AdvertisementsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: AdvertisementsEntityInterface
  contains
    procedure :: jm_delete_1 => AdvertisementsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => AdvertisementsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => AdvertisementsEntityInterface_jm_update_1
  end type


contains

  function AdvertisementsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementsEntityInterface)
      jresult => object
    end select
  end function

  function AdvertisementsEntityInterface_jnew_0() result(this)
    class(AdvertisementsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementsEntityInterface'
  end function

  recursive subroutine AdvertisementsEntityInterface_jm_delete_1(this, j_value)
    class(AdvertisementsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: AdvertisementsEntityInterface.delete'
  end subroutine

  recursive subroutine AdvertisementsEntityInterface_jm_insert_1(this, j_values)
    class(AdvertisementsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: AdvertisementsEntityInterface.insert'
  end subroutine

  recursive subroutine AdvertisementsEntityInterface_jm_update_1(this, j_updatedValues)
    class(AdvertisementsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: AdvertisementsEntityInterface.update'
  end subroutine
end module AdvertisementsEntityInterface_m

