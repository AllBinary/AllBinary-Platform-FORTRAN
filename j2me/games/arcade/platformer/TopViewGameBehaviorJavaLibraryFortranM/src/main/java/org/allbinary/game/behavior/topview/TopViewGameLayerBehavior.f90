! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.game.behavior.topview
module TopViewGameLayerBehavior_m
  use JR_m
  use GameLayerBehavior_m
  use BasicAccelerationProperties_m
  use VelocityProperties_m
  use InitialJumpBehavior_m
  use BasicDecimal_m
  implicit none

  type, extends(GameLayerBehavior) :: TopViewGameLayerBehavior
    integer(4) :: f_maxGravityActionIndex = 0
    logical :: f_isJumpAction = .false.
    logical :: f_isJumpOver = .false.
    logical :: f_isFallingWithoutJumpAttempt = .false.
    integer(4) :: f_gravityActionIndex = 0
  contains
    procedure :: jm_gravity_0 => TopViewGameLayerBehavior_jm_gravity_0
    procedure :: jm_land_1 => TopViewGameLayerBehavior_jm_land_1
    procedure :: jm_landReset_0 => TopViewGameLayerBehavior_jm_landReset_0
    procedure :: jm_up_4 => TopViewGameLayerBehavior_jm_up_4
    procedure :: jm_inputFrames_1 => TopViewGameLayerBehavior_jm_inputFrames_1
  end type


contains

  function TopViewGameLayerBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TopViewGameLayerBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TopViewGameLayerBehavior)
      jresult => object
    end select
  end function

  recursive function TopViewGameLayerBehavior_jnew_1(j_maxGravityActionIndex) result(this)
    integer(4), value :: j_maxGravityActionIndex
    class(TopViewGameLayerBehavior), pointer :: this
    allocate(this)
    this%jclass = 'TopViewGameLayerBehavior'
    
    this%f_isJumpAction = .true.
    this%f_isJumpOver = .false.
    this%f_isFallingWithoutJumpAttempt = .false.
    this%f_gravityActionIndex = 0
        this%f_maxGravityActionIndex = j_maxGravityActionIndex
  end function

  recursive subroutine TopViewGameLayerBehavior_jm_gravity_0(this)
    class(TopViewGameLayerBehavior), target :: this
        if ((this%f_gravityActionIndex == 0)) then
            this%f_gravityActionIndex = this%f_gravityActionIndex + 1
            this%f_isFallingWithoutJumpAttempt = .true.
        end if
  end subroutine

  recursive subroutine TopViewGameLayerBehavior_jm_land_1(this, j_velocityProperties)
    class(TopViewGameLayerBehavior), target :: this
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(BasicDecimal), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => j_velocityProperties%jm_getVelocityYBasicDecimalP_0()
        call jtemp1%jm_setint_1(0)
        call this%jm_landReset_0()
  end subroutine

  recursive subroutine TopViewGameLayerBehavior_jm_landReset_0(this)
    class(TopViewGameLayerBehavior), target :: this
        this%f_gravityActionIndex = 0
        this%f_isFallingWithoutJumpAttempt = .false.
        this%f_isJumpAction = .true.
        this%f_isJumpOver = .false.
  end subroutine

  recursive subroutine TopViewGameLayerBehavior_jm_up_4(this, j_velocityProperties, j_acceleration, j_jumpBehavior, j_accelerationMultiplier)
    class(TopViewGameLayerBehavior), target :: this
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(BasicAccelerationProperties), target, optional :: j_acceleration
    class(InitialJumpBehavior), target, optional :: j_jumpBehavior
    integer(4), value :: j_accelerationMultiplier
    integer(4) :: j_acceleration2
    class(BasicDecimal), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_isJumpOver)) then
            if ((this%f_gravityActionIndex < this%f_maxGravityActionIndex)) then
                j_acceleration2 = ((-j_acceleration%jm_getForward_0()) * j_accelerationMultiplier)
                jtemp2 => j_velocityProperties%jm_getVelocityYBasicDecimalP_0()
                call jtemp2%jm_addint_1(j_acceleration2)
                call j_velocityProperties%jm_limitXYToForwardAndReverseMaxVelocity_0()
                this%f_gravityActionIndex = this%f_gravityActionIndex + 1
            else
                continue
            end if
        else
            continue
        end if
        if (this%f_isJumpAction) then
            call j_jumpBehavior%jm_process_0()
            this%f_isJumpAction = .false.
        end if
  end subroutine

  recursive subroutine TopViewGameLayerBehavior_jm_inputFrames_1(this, j_velocityProperties)
    class(TopViewGameLayerBehavior), target :: this
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(BasicDecimal), pointer :: jtemp3
    logical :: jsc_N67898
        jsc_N67898 = (this%f_gravityActionIndex > 0)
        if (jsc_N67898) then
            jtemp3 => j_velocityProperties%jm_getVelocityYBasicDecimalP_0()
            jsc_N67898 = (jtemp3%jm_getUnscaled_0() > 0_8)
        end if
        if (jsc_N67898) then
            this%f_isJumpOver = .true.
        end if
  end subroutine
end module TopViewGameLayerBehavior_m

function TopViewGameLayerBehavior_jnew_1_jext(p1) result(this)
  use TopViewGameLayerBehavior_m, only: JObject, TopViewGameLayerBehavior_jnew_1
  implicit none
      integer(4), value :: p1
  class(JObject), pointer :: this
  this => TopViewGameLayerBehavior_jnew_1(p1)
end function

