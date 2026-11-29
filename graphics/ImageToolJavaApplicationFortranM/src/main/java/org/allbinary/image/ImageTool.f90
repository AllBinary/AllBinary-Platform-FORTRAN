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
! package org.allbinary.image
module ImageTool_m
  use JR_m
  use ARunnable_m
  use ImageToolJFrame_m
  use LogUtil_m
  use CommonStrings_m
  use EventQueue_m
  implicit none

  type, extends(JObject) :: ImageTool
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function ImageTool_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageTool), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageTool)
      jresult => object
    end select
  end function

  recursive function ImageTool_jnew_0() result(this)
    class(ImageTool), pointer :: this
    allocate(this)
    this%jclass = 'ImageTool'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine ImageTool_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(ImageToolJFrame), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call EventQueue_jm_invokeLater_1(ARunnable_jnew_0())
  end subroutine
end module ImageTool_m

