! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module BasicTable_m
  use JR_m
  use CommonStrings_m
  use BasicTableInterface_m
  implicit none

  type, extends(BasicTableInterface) :: BasicTable
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_drop_0 => BasicTable_jm_drop_0
    procedure :: jm_create_0 => BasicTable_jm_create_0
    procedure :: jm_restore_0 => BasicTable_jm_restore_0
    procedure :: jm_backup_0 => BasicTable_jm_backup_0
  end type


contains

  function BasicTable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTable)
      jresult => object
    end select
  end function

  function BasicTable_jnew_0() result(this)
    class(BasicTable), pointer :: this
    allocate(this)
    this%jclass = 'BasicTable'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function BasicTable_jm_drop_0(this) result(jresult)
    class(BasicTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function BasicTable_jm_create_0(this) result(jresult)
    class(BasicTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function BasicTable_jm_restore_0(this) result(jresult)
    class(BasicTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function BasicTable_jm_backup_0(this) result(jresult)
    class(BasicTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module BasicTable_m

