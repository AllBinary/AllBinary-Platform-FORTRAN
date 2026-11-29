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
! package org.allbinary.logic.visual.transform.info.viewObject
module TransformInfoObjectData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectData
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(TransformInfoObjectData), pointer, save :: TransformInfoObjectData_jcell_instance => null()
  logical, save :: TransformInfoObjectData_jset_instance = .false.

contains

  function TransformInfoObjectData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectData)
      jresult => object
    end select
  end function

  function TransformInfoObjectData_jstatic_instance() result(jresult)
    class(TransformInfoObjectData), pointer :: jresult
    if (.not. TransformInfoObjectData_jset_instance) then
      TransformInfoObjectData_jset_instance = .true.
      TransformInfoObjectData_jcell_instance => TransformInfoObjectData_jnew_0()
    end if
    jresult => TransformInfoObjectData_jcell_instance
  end function

  subroutine TransformInfoObjectData_jsetstatic_instance(jvalue)
    class(TransformInfoObjectData), target, optional :: jvalue
    TransformInfoObjectData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectData_jcell_instance => jvalue
    else
      TransformInfoObjectData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectData_jnew_0() result(this)
    class(TransformInfoObjectData), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectData'
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_UNCRYPTED_EXTENSION = 'class'
    this%f_ENCRYPTED_EXTENSION = 'abw'
        continue
  end function

  recursive function TransformInfoObjectData_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectData), pointer :: jresult
        jresult => TransformInfoObjectData_jstatic_instance()
        return
  end function
end module TransformInfoObjectData_m

