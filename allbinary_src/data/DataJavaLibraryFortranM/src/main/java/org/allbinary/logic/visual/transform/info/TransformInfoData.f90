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
module TransformInfoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfoData
    character(len=:), allocatable :: f_PARENT
    character(len=:), allocatable :: f_MAPPED
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_CATEGORY
    character(len=:), allocatable :: f_OBJECTFILENAME
    character(len=:), allocatable :: f_OBJECT
    character(len=:), allocatable :: f_OBJECTCONFIGFILENAME
    character(len=:), allocatable :: f_OBJECTCONFIG
    character(len=:), allocatable :: f_TEMPLATEFILENAME
    character(len=:), allocatable :: f_TEMPLATE
    character(len=:), allocatable :: f_DATAFILENAME
    character(len=:), allocatable :: f_DATA
    character(len=:), allocatable :: f_LABEL
    character(len=:), allocatable :: f_OWNER
    character(len=:), allocatable :: f_PARTIAL
  end type

  class(TransformInfoData), pointer, save :: TransformInfoData_jcell_instance => null()
  logical, save :: TransformInfoData_jset_instance = .false.

contains

  function TransformInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoData)
      jresult => object
    end select
  end function

  function TransformInfoData_jstatic_instance() result(jresult)
    class(TransformInfoData), pointer :: jresult
    if (.not. TransformInfoData_jset_instance) then
      TransformInfoData_jset_instance = .true.
      TransformInfoData_jcell_instance => TransformInfoData_jnew_0()
    end if
    jresult => TransformInfoData_jcell_instance
  end function

  subroutine TransformInfoData_jsetstatic_instance(jvalue)
    class(TransformInfoData), target, optional :: jvalue
    TransformInfoData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoData_jcell_instance => jvalue
    else
      TransformInfoData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoData_jnew_0() result(this)
    class(TransformInfoData), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoData'
    this%f_PARENT = ''
    this%f_MAPPED = ''
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_CATEGORY = ''
    this%f_OBJECTFILENAME = ''
    this%f_OBJECT = ''
    this%f_OBJECTCONFIGFILENAME = ''
    this%f_OBJECTCONFIG = ''
    this%f_TEMPLATEFILENAME = ''
    this%f_TEMPLATE = ''
    this%f_DATAFILENAME = ''
    this%f_DATA = ''
    this%f_LABEL = ''
    this%f_OWNER = ''
    this%f_PARTIAL = ''
    this%f_PARENT = 'TRANSFORM_INFO_PARENT'
    this%f_MAPPED = 'TRANSFORM_INFO_MAPPED'
    this%f_NAME = 'TRANSFORM_INFO_NAME'
    this%f_DESCRIPTION = 'TRANSFORM_INFO_DESCRIPTION'
    this%f_CATEGORY = 'TRANSFORM_INFO_CATEGORY'
    this%f_OBJECTFILENAME = 'TRANSFORM_INFO_OBJECTFILENAME'
    this%f_OBJECT = 'TRANSFORM_INFO_OBJECT'
    this%f_OBJECTCONFIGFILENAME = 'TRANSFORM_INFO_OBJECTCONFIGFILENAME'
    this%f_OBJECTCONFIG = 'TRANSFORM_INFO_OBJECTCONFIG'
    this%f_TEMPLATEFILENAME = 'TRANSFORM_INFO_TEMPLATEFILENAME'
    this%f_TEMPLATE = 'TRANSFORM_INFO_TEMPLATE'
    this%f_DATAFILENAME = 'TRANSFORM_INFO_DATAFILENAME'
    this%f_DATA = 'TRANSFORM_INFO_DATA'
    this%f_LABEL = 'TRANSFORM_INFO_LABEL'
    this%f_OWNER = ('OWNER_' // this%f_NAME)
    this%f_PARTIAL = ('PARTIAL_' // this%f_NAME)
        continue
  end function

  recursive function TransformInfoData_jm_getInstance_0() result(jresult)
    class(TransformInfoData), pointer :: jresult
        jresult => TransformInfoData_jstatic_instance()
        return
  end function
end module TransformInfoData_m

