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
module Table_m
  use JR_m
  use CommonStrings_m
  use TableInterface_m
  implicit none

  type, extends(TableInterface) :: Table
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_drop_0 => Table_jm_drop_0
    procedure :: jm_create_0 => Table_jm_create_0
    procedure :: jm_restore_0 => Table_jm_restore_0
    procedure :: jm_backup_0 => Table_jm_backup_0
    procedure :: jm_insert_0 => Table_jm_insert_0
    procedure :: jm_delete_0 => Table_jm_delete_0
    procedure :: jm_update_0 => Table_jm_update_0
  end type


contains

  function Table_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Table), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Table)
      jresult => object
    end select
  end function

  function Table_jnew_0() result(this)
    class(Table), pointer :: this
    allocate(this)
    this%jclass = 'Table'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function Table_jm_drop_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_create_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_restore_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_backup_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_insert_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_delete_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function Table_jm_update_0(this) result(jresult)
    class(Table), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module Table_m

