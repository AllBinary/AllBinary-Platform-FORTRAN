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
! package org.allbinary.business.user.commerce.inventory.item.custom
module CustomItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: CustomItemData
  end type

  character(len=:), allocatable, save :: CustomItemData_jcell_PACKAGE
  logical, save :: CustomItemData_jset_PACKAGE = .false.

contains

  function CustomItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemData)
      jresult => object
    end select
  end function

  function CustomItemData_jstatic_PACKAGE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomItemData_jset_PACKAGE) then
      CustomItemData_jset_PACKAGE = .true.
      CustomItemData_jcell_PACKAGE = 'CUSTOMITEM_PACKAGE'
    end if
    jresult = CustomItemData_jcell_PACKAGE
  end function

  subroutine CustomItemData_jsetstatic_PACKAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomItemData_jset_PACKAGE = .true.
    CustomItemData_jcell_PACKAGE = jvalue
  end subroutine

  function CustomItemData_jnew_0() result(this)
    class(CustomItemData), pointer :: this
    allocate(this)
    this%jclass = 'CustomItemData'
  end function
end module CustomItemData_m

