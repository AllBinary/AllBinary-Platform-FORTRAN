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
! package org.allbinary.input.media.image.capture
module ScreenScavangerRobot_m
  use JR_m
  use Dimension_m
  use Rectangle_m
  use Toolkit_m
  use BufferedImage_m
  use InputRobotFactory_m
  use InputRobotInterface_m
  use LogUtil_m
  use CommonStrings_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: ScreenScavangerRobot
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getScreenAsBufferedImages_0 => ScreenScavangerRobot_jm_getScreenAsBufferedImages_0
  end type


contains

  function ScreenScavangerRobot_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScreenScavangerRobot), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScreenScavangerRobot)
      jresult => object
    end select
  end function

  recursive function ScreenScavangerRobot_jnew_0() result(this)
    class(ScreenScavangerRobot), pointer :: this
    allocate(this)
    this%jclass = 'ScreenScavangerRobot'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function ScreenScavangerRobot_jm_getScreenAsBufferedImages_0(this) result(jresult)
    class(ScreenScavangerRobot), target :: this
    type(JRef), allocatable :: jresult(:)
    class(Dimension), pointer :: j_dimScreenSize
    class(Rectangle), pointer :: j_rectScreenSize
    class(ABHashtable), pointer :: j_robotHashtable
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_index
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    class(JObject), pointer :: jtemp1
    class(InputRobotFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getScreenAsBufferedImages')
        jtemp1 => Toolkit_jm_getDefaultToolkit_0()
        j_dimScreenSize => jtemp1%jm_getScreenSize_0()
        j_rectScreenSize => Rectangle_jnew_1(j_dimScreenSize)
        jtemp2 => InputRobotFactory_jm_getInstance_0()
        j_robotHashtable => jtemp2%jm_get_0()
        j_bufferedImageArray = JR_newRefArray(1)
        j_index = 0
        j_inputRobotInterface => InputRobotInterface_jcast(j_robotHashtable%jm_get_1(JR_boxString('Java Robot')))
        j_bufferedImageArray((j_index) + 1)%v => j_inputRobotInterface%jm_createScreenCapture_1(j_rectScreenSize)
        call this%f_logUtil%jm_putF_3('Finish', this, 'getScreenAsBufferedImages')
        jresult = j_bufferedImageArray
        return
  end function
end module ScreenScavangerRobot_m

