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
! package org.allbinary.data.tables.log
module LogTableEntityInterface_m
  use JR_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: LogTableEntityInterface
  contains
    procedure :: jm_deleteWhere_2 => LogTableEntityInterface_jm_deleteWhere_2
    procedure :: jm_insert_1 => LogTableEntityInterface_jm_insert_1
  end type


contains

  function LogTableEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogTableEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogTableEntityInterface)
      jresult => object
    end select
  end function

  function LogTableEntityInterface_jnew_0() result(this)
    class(LogTableEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'LogTableEntityInterface'
  end function

  recursive subroutine LogTableEntityInterface_jm_deleteWhere_2(this, j_key, j_value)
    class(LogTableEntityInterface), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: LogTableEntityInterface.deleteWhere'
  end subroutine

  recursive subroutine LogTableEntityInterface_jm_insert_1(this, j_values)
    class(LogTableEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: LogTableEntityInterface.insert'
  end subroutine
end module LogTableEntityInterface_m

