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
! package org.allbinary.data.tables.context.module.storefronts
module StoreFrontsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: StoreFrontsEntityInterface
  contains
    procedure :: jm_getStoreFrontInterface_1 => StoreFrontsEntityInterface_jm_getStoreFrontInterface_1
    procedure :: jm_getStoreFrontNames_0 => StoreFrontsEntityInterface_jm_getStoreFrontNames_0
    procedure :: jm_delete_1 => StoreFrontsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => StoreFrontsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => StoreFrontsEntityInterface_jm_update_1
  end type


contains

  function StoreFrontsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsEntityInterface)
      jresult => object
    end select
  end function

  function StoreFrontsEntityInterface_jnew_0() result(this)
    class(StoreFrontsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontsEntityInterface'
  end function

  recursive function StoreFrontsEntityInterface_jm_getStoreFrontInterface_1(this, j_name) result(jresult)
    class(StoreFrontsEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    class(StoreFrontInterface), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontsEntityInterface.getStoreFrontInterface'
  end function

  recursive function StoreFrontsEntityInterface_jm_getStoreFrontNames_0(this) result(jresult)
    class(StoreFrontsEntityInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: StoreFrontsEntityInterface.getStoreFrontNames'
  end function

  recursive subroutine StoreFrontsEntityInterface_jm_delete_1(this, j_value)
    class(StoreFrontsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StoreFrontsEntityInterface.delete'
  end subroutine

  recursive subroutine StoreFrontsEntityInterface_jm_insert_1(this, j_values)
    class(StoreFrontsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: StoreFrontsEntityInterface.insert'
  end subroutine

  recursive subroutine StoreFrontsEntityInterface_jm_update_1(this, j_updatedValues)
    class(StoreFrontsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: StoreFrontsEntityInterface.update'
  end subroutine
end module StoreFrontsEntityInterface_m

