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
! package org.allbinary.logic.communication.http.request
module MultipartRequestParamsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: MultipartRequestParamsData
  end type

  character(len=:), allocatable, save :: MultipartRequestParamsData_jcell_HASHMAP
  logical, save :: MultipartRequestParamsData_jset_HASHMAP = .false.

contains

  function MultipartRequestParamsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipartRequestParamsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipartRequestParamsData)
      jresult => object
    end select
  end function

  function MultipartRequestParamsData_jstatic_HASHMAP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MultipartRequestParamsData_jset_HASHMAP) then
      MultipartRequestParamsData_jset_HASHMAP = .true.
      MultipartRequestParamsData_jcell_HASHMAP = 'MULTIPART_REQUEST_HASHMAP'
    end if
    jresult = MultipartRequestParamsData_jcell_HASHMAP
  end function

  subroutine MultipartRequestParamsData_jsetstatic_HASHMAP(jvalue)
    character(len=*), intent(in) :: jvalue
    MultipartRequestParamsData_jset_HASHMAP = .true.
    MultipartRequestParamsData_jcell_HASHMAP = jvalue
  end subroutine

  recursive function MultipartRequestParamsData_jnew_0() result(this)
    class(MultipartRequestParamsData), pointer :: this
    allocate(this)
    this%jclass = 'MultipartRequestParamsData'
        continue
  end function
end module MultipartRequestParamsData_m

