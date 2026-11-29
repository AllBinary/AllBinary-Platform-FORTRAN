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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigData_m
  use JR_m
  use CommonDataFileStrings_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectConfigData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VARKEY
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(TransformInfoObjectConfigData), pointer, save :: TransformInfoObjectConfigData_jcell_instance => null()
  logical, save :: TransformInfoObjectConfigData_jset_instance = .false.

contains

  function TransformInfoObjectConfigData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigData)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigData_jstatic_instance() result(jresult)
    class(TransformInfoObjectConfigData), pointer :: jresult
    if (.not. TransformInfoObjectConfigData_jset_instance) then
      TransformInfoObjectConfigData_jset_instance = .true.
      TransformInfoObjectConfigData_jcell_instance => TransformInfoObjectConfigData_jnew_0()
    end if
    jresult => TransformInfoObjectConfigData_jcell_instance
  end function

  subroutine TransformInfoObjectConfigData_jsetstatic_instance(jvalue)
    class(TransformInfoObjectConfigData), target, optional :: jvalue
    TransformInfoObjectConfigData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectConfigData_jcell_instance => jvalue
    else
      TransformInfoObjectConfigData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectConfigData_jnew_0() result(this)
    class(TransformInfoObjectConfigData), pointer :: this
    class(CommonDataFileStrings), pointer :: jtemp1
    class(CommonDataFileStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigData'
    this%f_NAME = ''
    this%f_VARKEY = ''
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_NAME = 'OBJECTCONFIG_NAME'
    this%f_VARKEY = '$'
    jtemp1 => CommonDataFileStrings_jm_getInstance_0()
    this%f_UNCRYPTED_EXTENSION = jtemp1%f_UNCRYPTED_EXTENSION
    jtemp2 => CommonDataFileStrings_jm_getInstance_0()
    this%f_ENCRYPTED_EXTENSION = jtemp2%f_ENCRYPTED_EXTENSION
        continue
  end function

  recursive function TransformInfoObjectConfigData_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectConfigData), pointer :: jresult
        jresult => TransformInfoObjectConfigData_jstatic_instance()
        return
  end function
end module TransformInfoObjectConfigData_m

