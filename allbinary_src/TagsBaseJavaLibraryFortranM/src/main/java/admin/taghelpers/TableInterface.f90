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
! package admin.taghelpers
module TableInterface_m
  use JR_m
  use BasicTableInterface_m
  use ModifyTableInterface_m
  implicit none

  type, extends(BasicTableInterface) :: TableInterface
  end type


contains

  function TableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TableInterface)
      jresult => object
    end select
  end function

  function TableInterface_jnew_0() result(this)
    class(TableInterface), pointer :: this
    allocate(this)
    this%jclass = 'TableInterface'
  end function
end module TableInterface_m

