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
module ModifyTableInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: ModifyTableInterface
  contains
    procedure :: jm_insert_0 => ModifyTableInterface_jm_insert_0
    procedure :: jm_delete_0 => ModifyTableInterface_jm_delete_0
    procedure :: jm_update_0 => ModifyTableInterface_jm_update_0
  end type


contains

  function ModifyTableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ModifyTableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ModifyTableInterface)
      jresult => object
    end select
  end function

  function ModifyTableInterface_jnew_0() result(this)
    class(ModifyTableInterface), pointer :: this
    allocate(this)
    this%jclass = 'ModifyTableInterface'
  end function

  recursive function ModifyTableInterface_jm_insert_0(this) result(jresult)
    class(ModifyTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ModifyTableInterface.insert'
  end function

  recursive function ModifyTableInterface_jm_delete_0(this) result(jresult)
    class(ModifyTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ModifyTableInterface.delete'
  end function

  recursive function ModifyTableInterface_jm_update_0(this) result(jresult)
    class(ModifyTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ModifyTableInterface.update'
  end function
end module ModifyTableInterface_m

