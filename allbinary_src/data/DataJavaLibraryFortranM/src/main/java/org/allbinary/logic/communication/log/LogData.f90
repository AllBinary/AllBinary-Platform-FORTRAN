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
! package org.allbinary.logic.communication.log
module LogData_m
  use JR_m
  use AbPathData_m
  implicit none

  type, extends(JObject) :: LogData
    integer(8) :: f_MAX = 0_8
    character(len=:), allocatable :: f_extension
    character(len=:), allocatable :: f_backupFileExt
    character(len=:), allocatable :: f_ALLBINARY
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
  end type


contains

  function LogData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogData)
      jresult => object
    end select
  end function

  function LogData_jnew_0() result(this)
    class(LogData), pointer :: this
    class(AbPathData), pointer :: jtemp1
    class(AbPathData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'LogData'
    this%f_extension = ''
    this%f_backupFileExt = ''
    this%f_ALLBINARY = ''
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_MAX = 5000000_8
    this%f_extension = 'log'
    jtemp1 => AbPathData_jm_getInstance_0()
    jtemp2 => AbPathData_jm_getInstance_0()
    this%f_backupFileExt = (((jtemp1%f_EXTENSION_SEP // 'bak') // jtemp2%f_EXTENSION_SEP) // 'txt')
    this%f_ALLBINARY = 'allbinary'
    this%f_NAME = 'LOG_NAME'
    this%f_DESCRIPTION = 'LOG_DESCRIPTION'
  end function
end module LogData_m

