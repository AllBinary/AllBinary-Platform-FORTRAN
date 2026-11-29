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
! package org.allbinary.business.user.commerce.inventory.item
module ItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ItemData
  end type

  character(len=:), allocatable, save :: ItemData_jcell_ITEM
  logical, save :: ItemData_jset_ITEM = .false.

contains

  function ItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ItemData)
      jresult => object
    end select
  end function

  function ItemData_jstatic_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ItemData_jset_ITEM) then
      ItemData_jset_ITEM = .true.
      ItemData_jcell_ITEM = 'ITEM'
    end if
    jresult = ItemData_jcell_ITEM
  end function

  subroutine ItemData_jsetstatic_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    ItemData_jset_ITEM = .true.
    ItemData_jcell_ITEM = jvalue
  end subroutine

  function ItemData_jnew_0() result(this)
    class(ItemData), pointer :: this
    allocate(this)
    this%jclass = 'ItemData'
  end function
end module ItemData_m

