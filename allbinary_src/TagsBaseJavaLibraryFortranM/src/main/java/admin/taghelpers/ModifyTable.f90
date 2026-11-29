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
module ModifyTable_m
  use JR_m
  use CommonStrings_m
  use TagStrings_m
  use ModifyTableInterface_m
  implicit none

  type, extends(ModifyTableInterface) :: ModifyTable
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TagStrings), pointer :: f_tagStrings => null()
  contains
    procedure :: jm_insert_0 => ModifyTable_jm_insert_0
    procedure :: jm_delete_0 => ModifyTable_jm_delete_0
    procedure :: jm_update_0 => ModifyTable_jm_update_0
  end type


contains

  function ModifyTable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ModifyTable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ModifyTable)
      jresult => object
    end select
  end function

  function ModifyTable_jnew_0() result(this)
    class(ModifyTable), pointer :: this
    allocate(this)
    this%jclass = 'ModifyTable'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_tagStrings => TagStrings_jm_getInstance_0()
  end function

  recursive function ModifyTable_jm_insert_0(this) result(jresult)
    class(ModifyTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function ModifyTable_jm_delete_0(this) result(jresult)
    class(ModifyTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function ModifyTable_jm_update_0(this) result(jresult)
    class(ModifyTable), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module ModifyTable_m

