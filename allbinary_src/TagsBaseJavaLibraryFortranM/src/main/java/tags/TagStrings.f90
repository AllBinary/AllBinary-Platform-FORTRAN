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
! package tags
module TagStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: TagStrings
    character(len=:), allocatable :: f_DO_START_TAG
  end type

  class(TagStrings), pointer, save :: TagStrings_jcell_instance => null()
  logical, save :: TagStrings_jset_instance = .false.

contains

  function TagStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagStrings)
      jresult => object
    end select
  end function

  function TagStrings_jstatic_instance() result(jresult)
    class(TagStrings), pointer :: jresult
    if (.not. TagStrings_jset_instance) then
      TagStrings_jset_instance = .true.
      TagStrings_jcell_instance => TagStrings_jnew_0()
    end if
    jresult => TagStrings_jcell_instance
  end function

  subroutine TagStrings_jsetstatic_instance(jvalue)
    class(TagStrings), target, optional :: jvalue
    TagStrings_jset_instance = .true.
    if (present(jvalue)) then
      TagStrings_jcell_instance => jvalue
    else
      TagStrings_jcell_instance => null()
    end if
  end subroutine

  function TagStrings_jnew_0() result(this)
    class(TagStrings), pointer :: this
    allocate(this)
    this%jclass = 'TagStrings'
    this%f_DO_START_TAG = ''
    this%f_DO_START_TAG = 'doStartTag'
  end function

  recursive function TagStrings_jm_getInstance_0() result(jresult)
    class(TagStrings), pointer :: jresult
        jresult => TagStrings_jstatic_instance()
        return
  end function
end module TagStrings_m

