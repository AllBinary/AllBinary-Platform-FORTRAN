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
! package org.allbinary.game.ai.path
module BasicDirectionAIHelper_m
  use JR_m
  use Canvas_m
  use Direction_m
  use DirectionFactory_m
  use AngleIncrementInfo_m
  use AngleInfo_m
  use Integer_m
  implicit none

  type, extends(JObject) :: BasicDirectionAIHelper
    character(len=:), allocatable :: f_name
    class(AngleInfo), pointer :: f_angleInfo => null()
  contains
    procedure :: jm_turnAI_1 => BasicDirectionAIHelper_jm_turnAI_1
    procedure :: jm_getAIKeyPressed_1 => BasicDirectionAIHelper_jm_getAIKeyPressed_1
    procedure :: jm_getAIKeyPressedFromDirection_1 => BasicDirectionAIHelper_jm_getAIKeyPressedFromDirection_1
    procedure :: jm_getAngleInfoP_0 => BasicDirectionAIHelper_jm_getAngleInfoP_0
    procedure :: jm_getName_0 => BasicDirectionAIHelper_jm_getName_0
  end type


contains

  function BasicDirectionAIHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicDirectionAIHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicDirectionAIHelper)
      jresult => object
    end select
  end function

  recursive function BasicDirectionAIHelper_jnew_2(j_name, j_angleInfo) result(this)
    character(len=*), intent(in) :: j_name
    class(AngleInfo), target, optional :: j_angleInfo
    class(BasicDirectionAIHelper), pointer :: this
    allocate(this)
    this%jclass = 'BasicDirectionAIHelper'
    this%f_name = ''
    
    
        this%f_name = j_name
        this%f_angleInfo => j_angleInfo
  end function

  recursive function BasicDirectionAIHelper_jm_turnAI_1(this, j_frame) result(jresult)
    class(BasicDirectionAIHelper), target :: this
    integer(4), value :: j_frame
    integer(4) :: jresult
    integer(4) :: j_keyDirection
    integer(4) :: j_directionAngle
    integer(4) :: j_angle
    integer(4) :: j_degrees
    class(AngleIncrementInfo), pointer :: jtemp1
        j_keyDirection = (-1)
        jtemp1 => this%f_angleInfo%jm_getAngleIncrementInfo_0()
        j_directionAngle = jtemp1%jm_getFrameAngle_1(j_frame)
        j_angle = this%f_angleInfo%jm_getAngle_0()
        j_degrees = abs((j_directionAngle - j_angle))
        if ((j_degrees < 180)) then
            if ((j_angle > j_directionAngle)) then
                j_keyDirection = Canvas_jstatic_LEFT()
            else if ((j_angle < j_directionAngle)) then
                j_keyDirection = Canvas_jstatic_RIGHT()
            end if
        else
            if ((j_angle > j_directionAngle)) then
                j_keyDirection = Canvas_jstatic_RIGHT()
            else if ((j_angle < j_directionAngle)) then
                j_keyDirection = Canvas_jstatic_LEFT()
            end if
        end if
        jresult = j_keyDirection
        return
  end function

  recursive function BasicDirectionAIHelper_jm_getAIKeyPressed_1(this, j_frame) result(jresult)
    class(BasicDirectionAIHelper), target :: this
    integer(4), value :: j_frame
    integer(4) :: jresult
    integer(4) :: j_angle
    class(AngleIncrementInfo), pointer :: jtemp2
        jtemp2 => this%f_angleInfo%jm_getAngleIncrementInfo_0()
        j_angle = JR_i16(jtemp2%jm_getFrameAngle_1(int(j_frame, 4)))
        if ((this%f_angleInfo%jm_getAngle_0() /= j_angle)) then
            jresult = this%jm_turnAI_1(int(j_frame, 4))
            return
        else
            jresult = Canvas_jstatic_UP()
            return
        end if
  end function

  recursive function BasicDirectionAIHelper_jm_getAIKeyPressedFromDirection_1(this, j_geographicMapDirectionData) result(jresult)
    class(BasicDirectionAIHelper), target :: this
    class(Direction), target, optional :: j_geographicMapDirectionData
    integer(4) :: jresult
    integer(4) :: j_keyDirection
    class(AngleIncrementInfo), pointer :: j_angleIncrementInfo
    class(DirectionFactory), pointer :: j_directionFactory
        j_keyDirection = (-1)
        j_angleIncrementInfo => this%f_angleInfo%jm_getAngleIncrementInfo_0()
        j_directionFactory => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_geographicMapDirectionData, j_directionFactory%f_DOWN)) then
            j_keyDirection = this%jm_getAIKeyPressed_1(j_angleIncrementInfo%f_DOWN_FRAME)
        else if (JR_same(j_geographicMapDirectionData, j_directionFactory%f_UP)) then
            j_keyDirection = this%jm_getAIKeyPressed_1(j_angleIncrementInfo%f_UP_FRAME)
        else if (JR_same(j_geographicMapDirectionData, j_directionFactory%f_LEFT)) then
            j_keyDirection = this%jm_getAIKeyPressed_1(j_angleIncrementInfo%f_LEFT_FRAME)
        else if (JR_same(j_geographicMapDirectionData, j_directionFactory%f_RIGHT)) then
            j_keyDirection = this%jm_getAIKeyPressed_1(j_angleIncrementInfo%f_RIGHT_FRAME)
        end if
        jresult = j_keyDirection
        return
  end function

  recursive function BasicDirectionAIHelper_jm_getAngleInfoP_0(this) result(jresult)
    class(BasicDirectionAIHelper), target :: this
    class(AngleInfo), pointer :: jresult
        jresult => this%f_angleInfo
        return
  end function

  recursive function BasicDirectionAIHelper_jm_getName_0(this) result(jresult)
    class(BasicDirectionAIHelper), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module BasicDirectionAIHelper_m

