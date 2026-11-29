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
! package org.allbinary.graphics.opengles.renderer
module EmulatorCustomRenderer_m
  use JR_m
  use EGLConfig_m
  use GL10_m
  use InitEmulatorFactory_m
  use CommonStrings_m
  use LogUtil_m
  use PreLogUtil_m
  use Thread_m
  use RendererStrings_m
  implicit none

  type, extends(JObject) :: EmulatorCustomRenderer
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(RendererStrings), pointer :: f_renderStrings => null()
  contains
    procedure :: jm_onSurfaceCreated_2 => EmulatorCustomRenderer_jm_onSurfaceCreated_2
  end type


contains

  function EmulatorCustomRenderer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmulatorCustomRenderer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmulatorCustomRenderer)
      jresult => object
    end select
  end function

  function EmulatorCustomRenderer_jnew_0() result(this)
    class(EmulatorCustomRenderer), pointer :: this
    allocate(this)
    this%jclass = 'EmulatorCustomRenderer'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_renderStrings => RendererStrings_jm_getInstance_0()
  end function

  recursive subroutine EmulatorCustomRenderer_jm_onSurfaceCreated_2(this, j_gl, j_eglConfig)
    class(EmulatorCustomRenderer), target :: this
    class(GL10), target, optional :: j_gl
    class(EGLConfig), target, optional :: j_eglConfig
    class(InitEmulatorFactory), pointer :: j_initEmulatorFactory
    character(len=:), allocatable :: j_WAIT_FOR_EMULATOR
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_renderStrings%f_ON_SURFACE_CREATED)
        j_initEmulatorFactory => InitEmulatorFactory_jm_getInstance_0()
        if ((.not. j_initEmulatorFactory%jm_isInitEmulator_0())) then
            continue ! try
                j_WAIT_FOR_EMULATOR = 'Waiting on Emulator Initialization'
                do while ((.not. j_initEmulatorFactory%jm_isInitEmulator_0()))
                    call PreLogUtil_jm_put_3(j_WAIT_FOR_EMULATOR, this, this%f_renderStrings%f_ON_SURFACE_CREATED)
                    call Thread_jm_sleep_1(180)
                end do
        end if
  end subroutine
end module EmulatorCustomRenderer_m

