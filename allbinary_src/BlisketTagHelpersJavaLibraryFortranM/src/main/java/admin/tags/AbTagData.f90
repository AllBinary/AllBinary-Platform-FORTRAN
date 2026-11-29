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
! package admin.tags
module AbTagData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AbTagData
  end type

  character(len=:), allocatable, save :: AbTagData_jcell_PARENT
  logical, save :: AbTagData_jset_PARENT = .false.

contains

  function AbTagData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbTagData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbTagData)
      jresult => object
    end select
  end function

  function AbTagData_jstatic_PARENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AbTagData_jset_PARENT) then
      AbTagData_jset_PARENT = .true.
      AbTagData_jcell_PARENT = 'TAG_PARENT'
    end if
    jresult = AbTagData_jcell_PARENT
  end function

  subroutine AbTagData_jsetstatic_PARENT(jvalue)
    character(len=*), intent(in) :: jvalue
    AbTagData_jset_PARENT = .true.
    AbTagData_jcell_PARENT = jvalue
  end subroutine

  recursive function AbTagData_jnew_0() result(this)
    class(AbTagData), pointer :: this
    allocate(this)
    this%jclass = 'AbTagData'
        continue
  end function
end module AbTagData_m

