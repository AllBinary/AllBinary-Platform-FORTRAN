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
module BasicTableInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicTableInterface
  contains
    procedure :: jm_drop_0 => BasicTableInterface_jm_drop_0
    procedure :: jm_create_0 => BasicTableInterface_jm_create_0
    procedure :: jm_restore_0 => BasicTableInterface_jm_restore_0
    procedure :: jm_backup_0 => BasicTableInterface_jm_backup_0
  end type


contains

  function BasicTableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTableInterface)
      jresult => object
    end select
  end function

  function BasicTableInterface_jnew_0() result(this)
    class(BasicTableInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicTableInterface'
  end function

  recursive function BasicTableInterface_jm_drop_0(this) result(jresult)
    class(BasicTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicTableInterface.drop'
  end function

  recursive function BasicTableInterface_jm_create_0(this) result(jresult)
    class(BasicTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicTableInterface.create'
  end function

  recursive function BasicTableInterface_jm_restore_0(this) result(jresult)
    class(BasicTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicTableInterface.restore'
  end function

  recursive function BasicTableInterface_jm_backup_0(this) result(jresult)
    class(BasicTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicTableInterface.backup'
  end function
end module BasicTableInterface_m

