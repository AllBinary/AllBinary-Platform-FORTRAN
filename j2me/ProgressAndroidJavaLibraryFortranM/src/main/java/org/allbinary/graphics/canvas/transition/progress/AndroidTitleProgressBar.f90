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
! package org.allbinary.graphics.canvas.transition.progress
module AndroidTitleProgressBar_m
  use JR_m
  use Graphics_m
  use NullProgressActivity_m
  use ProgressActivityInterface_m
  use BasicColor_m
  use LogUtil_m
  use CommonStrings_m
  use ProgressCanvas_m
  implicit none

  type, extends(ProgressCanvas) :: AndroidTitleProgressBar
    class(ShowTitleProgressBarRunnable), pointer :: f_showTitleProgressBarRunnable => null()
    class(DismissTitleProgressBarRunnable), pointer :: f_dismissTitleProgressBarRunnable => null()
    class(TitleProgressBarPortionSetProgressRunnable), pointer :: f_progressDialogPortionSetProgressRunnable => null()
    class(TitleProgressBarSetProgressRunnable), pointer :: f_progressDialogSetProgressRunnable => null()
    class(ProgressActivityInterface), pointer :: f_progressActivity => null()
    integer(4) :: f_portion = 0
  contains
    procedure :: jm_init_1 => AndroidTitleProgressBar_jm_init_1
    procedure :: jm_isInitialized_0 => AndroidTitleProgressBar_jm_isInitialized_0
    procedure :: jm_start_0 => AndroidTitleProgressBar_jm_start_0
    procedure :: jm_end_0 => AndroidTitleProgressBar_jm_end_0
    procedure :: jm_addPortion_3 => AndroidTitleProgressBar_jm_addPortion_3
    procedure :: jm_addNormalPortion_2 => AndroidTitleProgressBar_jm_addNormalPortion_2
    procedure :: jm_setValue_1 => AndroidTitleProgressBar_jm_setValue_1
    procedure :: jm_waitUntilDisplayed_0 => AndroidTitleProgressBar_jm_waitUntilDisplayed_0
    procedure :: jm_paint_1 => AndroidTitleProgressBar_jm_paint_1
  end type


contains

  function AndroidTitleProgressBar_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidTitleProgressBar), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidTitleProgressBar)
      jresult => object
    end select
  end function

  recursive function AndroidTitleProgressBar_jnew_3(j_title, j_backgroundBasicColor, j_foregroundBasicColor) result(this)
    character(len=*), intent(in) :: j_title
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(AndroidTitleProgressBar), pointer :: this
    allocate(this)
    this%jclass = 'AndroidTitleProgressBar'
    this%f_showTitleProgressBarRunnable => ShowTitleProgressBarRunnable_jnew_1(this)
    this%f_dismissTitleProgressBarRunnable => DismissTitleProgressBarRunnable_jnew_1(this)
    this%f_progressDialogPortionSetProgressRunnable => TitleProgressBarPortionSetProgressRunnable_jnew_1(this)
    this%f_progressDialogSetProgressRunnable => TitleProgressBarSetProgressRunnable_jnew_1(this)
    this%f_progressActivity => NullProgressActivity_jstatic_NULL_PROGRESS_ACTIVITY()
    this%f_portion = 0
        continue ! super()
  end function

  recursive subroutine AndroidTitleProgressBar_jm_init_1(this, j_gameMidlet)
    class(AndroidTitleProgressBar), target :: this
    class(ProgressActivityInterface), target, optional :: j_gameMidlet
        this%f_progressActivity => j_gameMidlet
  end subroutine

  recursive function AndroidTitleProgressBar_jm_isInitialized_0(this) result(jresult)
    class(AndroidTitleProgressBar), target :: this
    logical :: jresult
        if ((.not. JR_same(this%f_progressActivity, NullProgressActivity_jstatic_NULL_PROGRESS_ACTIVITY()))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine AndroidTitleProgressBar_jm_start_0(this)
    class(AndroidTitleProgressBar), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_START_METHOD_NAME)
            call this%ProgressCanvas%jm_start_0()
            call this%f_progressActivity%jm_runOnUiThread_1(this%f_showTitleProgressBarRunnable)
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_end_0(this)
    class(AndroidTitleProgressBar), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_END_METHOD_NAME)
            call this%f_progressActivity%jm_runOnUiThread_1(this%f_dismissTitleProgressBarRunnable)
            call this%ProgressCanvas%jm_end_0()
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_addPortion_3(this, j_value, j_text, j_index)
    class(AndroidTitleProgressBar), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%ProgressCanvas%jm_addPortion_3(j_value, j_text, j_index)
            this%f_portion = j_value
            call this%f_progressActivity%jm_runOnUiThread_1(this%f_progressDialogPortionSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_addNormalPortion_2(this, j_value, j_text)
    class(AndroidTitleProgressBar), target :: this
    integer(4), value :: j_value
    character(len=*), intent(in) :: j_text
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%ProgressCanvas%jm_addNormalPortion_2(j_value, j_text)
            this%f_portion = j_value
            call this%f_progressActivity%jm_runOnUiThread_1(this%f_progressDialogPortionSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_setValue_1(this, j_value)
    class(AndroidTitleProgressBar), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%ProgressCanvas%jm_setValue_1(j_value)
            call this%f_progressActivity%jm_runOnUiThread_1(this%f_progressDialogSetProgressRunnable)
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_waitUntilDisplayed_0(this)
    class(AndroidTitleProgressBar), target :: this
    continue
  end subroutine

  recursive subroutine AndroidTitleProgressBar_jm_paint_1(this, j_g)
    class(AndroidTitleProgressBar), target :: this
    class(Graphics), target, optional :: j_g
    continue
  end subroutine
end module AndroidTitleProgressBar_m

