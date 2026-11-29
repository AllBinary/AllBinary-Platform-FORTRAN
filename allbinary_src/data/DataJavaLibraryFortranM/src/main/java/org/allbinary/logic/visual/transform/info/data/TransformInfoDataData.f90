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
! package org.allbinary.logic.visual.transform.info.data
module TransformInfoDataData_m
  use JR_m
  use CommonDataFileStrings_m
  implicit none

  type, extends(JObject) :: TransformInfoDataData
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(TransformInfoDataData), pointer, save :: TransformInfoDataData_jcell_instance => null()
  logical, save :: TransformInfoDataData_jset_instance = .false.

contains

  function TransformInfoDataData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoDataData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoDataData)
      jresult => object
    end select
  end function

  function TransformInfoDataData_jstatic_instance() result(jresult)
    class(TransformInfoDataData), pointer :: jresult
    if (.not. TransformInfoDataData_jset_instance) then
      TransformInfoDataData_jset_instance = .true.
      TransformInfoDataData_jcell_instance => TransformInfoDataData_jnew_0()
    end if
    jresult => TransformInfoDataData_jcell_instance
  end function

  subroutine TransformInfoDataData_jsetstatic_instance(jvalue)
    class(TransformInfoDataData), target, optional :: jvalue
    TransformInfoDataData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoDataData_jcell_instance => jvalue
    else
      TransformInfoDataData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoDataData_jnew_0() result(this)
    class(TransformInfoDataData), pointer :: this
    class(CommonDataFileStrings), pointer :: jtemp1
    class(CommonDataFileStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'TransformInfoDataData'
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    jtemp1 => CommonDataFileStrings_jm_getInstance_0()
    this%f_UNCRYPTED_EXTENSION = jtemp1%f_UNCRYPTED_EXTENSION
    jtemp2 => CommonDataFileStrings_jm_getInstance_0()
    this%f_ENCRYPTED_EXTENSION = jtemp2%f_ENCRYPTED_EXTENSION
        continue
  end function

  recursive function TransformInfoDataData_jm_getInstance_0() result(jresult)
    class(TransformInfoDataData), pointer :: jresult
        jresult => TransformInfoDataData_jstatic_instance()
        return
  end function
end module TransformInfoDataData_m

