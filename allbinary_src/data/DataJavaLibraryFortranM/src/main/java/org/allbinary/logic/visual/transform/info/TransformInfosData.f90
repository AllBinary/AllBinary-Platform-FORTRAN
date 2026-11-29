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
! package org.allbinary.logic.visual.transform.info
module TransformInfosData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfosData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_GROUP
    character(len=:), allocatable :: f_ALL
    character(len=:), allocatable :: f_PREVIEW
    character(len=:), allocatable :: f_SMALL_PREVIEW
  end type

  class(TransformInfosData), pointer, save :: TransformInfosData_jcell_instance => null()
  logical, save :: TransformInfosData_jset_instance = .false.

contains

  function TransformInfosData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfosData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfosData)
      jresult => object
    end select
  end function

  function TransformInfosData_jstatic_instance() result(jresult)
    class(TransformInfosData), pointer :: jresult
    if (.not. TransformInfosData_jset_instance) then
      TransformInfosData_jset_instance = .true.
      TransformInfosData_jcell_instance => TransformInfosData_jnew_0()
    end if
    jresult => TransformInfosData_jcell_instance
  end function

  subroutine TransformInfosData_jsetstatic_instance(jvalue)
    class(TransformInfosData), target, optional :: jvalue
    TransformInfosData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfosData_jcell_instance => jvalue
    else
      TransformInfosData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfosData_jnew_0() result(this)
    class(TransformInfosData), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfosData'
    this%f_NAME = ''
    this%f_GROUP = ''
    this%f_ALL = ''
    this%f_PREVIEW = ''
    this%f_SMALL_PREVIEW = ''
    this%f_NAME = 'TRANSFORM_INFOS_NAME'
    this%f_GROUP = 'TRANSFORM_INFOS_GROUP'
    this%f_ALL = 'TRANSFORM_INFOS_ALL'
    this%f_PREVIEW = 'TRANSFORM_INFOS_PREVIEW'
    this%f_SMALL_PREVIEW = 'TRANSFORM_INFOS_SMALL_PREVIEW'
        continue
  end function

  recursive function TransformInfosData_jm_getInstance_0() result(jresult)
    class(TransformInfosData), pointer :: jresult
        jresult => TransformInfosData_jstatic_instance()
        return
  end function
end module TransformInfosData_m

