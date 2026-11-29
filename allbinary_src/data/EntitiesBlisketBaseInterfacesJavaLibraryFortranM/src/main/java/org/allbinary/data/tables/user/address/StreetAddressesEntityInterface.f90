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
! package org.allbinary.data.tables.user.address
module StreetAddressesEntityInterface_m
  use JR_m
  use StreetAddress_m
  use BasicDataTableInterface_m
  use Integer_m
  implicit none

  type, extends(BasicDataTableInterface) :: StreetAddressesEntityInterface
  contains
    procedure :: jm_remove_1 => StreetAddressesEntityInterface_jm_remove_1
    procedure :: jm_add_1 => StreetAddressesEntityInterface_jm_add_1
    procedure :: jm_update_1 => StreetAddressesEntityInterface_jm_update_1
    procedure :: jm_getLastId_0 => StreetAddressesEntityInterface_jm_getLastId_0
    procedure :: jm_getDefault_0 => StreetAddressesEntityInterface_jm_getDefault_0
    procedure :: jm_setDefault_1 => StreetAddressesEntityInterface_jm_setDefault_1
  end type


contains

  function StreetAddressesEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StreetAddressesEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StreetAddressesEntityInterface)
      jresult => object
    end select
  end function

  function StreetAddressesEntityInterface_jnew_0() result(this)
    class(StreetAddressesEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'StreetAddressesEntityInterface'
  end function

  recursive subroutine StreetAddressesEntityInterface_jm_remove_1(this, j_index)
    class(StreetAddressesEntityInterface), target :: this
    integer(4), value :: j_index
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.remove'
  end subroutine

  recursive subroutine StreetAddressesEntityInterface_jm_add_1(this, j_address)
    class(StreetAddressesEntityInterface), target :: this
    class(StreetAddress), target, optional :: j_address
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.add'
  end subroutine

  recursive subroutine StreetAddressesEntityInterface_jm_update_1(this, j_address)
    class(StreetAddressesEntityInterface), target :: this
    class(StreetAddress), target, optional :: j_address
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.update'
  end subroutine

  recursive function StreetAddressesEntityInterface_jm_getLastId_0(this) result(jresult)
    class(StreetAddressesEntityInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.getLastId'
  end function

  recursive function StreetAddressesEntityInterface_jm_getDefault_0(this) result(jresult)
    class(StreetAddressesEntityInterface), target :: this
    class(StreetAddress), pointer :: jresult
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.getDefault'
  end function

  recursive subroutine StreetAddressesEntityInterface_jm_setDefault_1(this, j_value)
    class(StreetAddressesEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: StreetAddressesEntityInterface.setDefault'
  end subroutine
end module StreetAddressesEntityInterface_m

