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
! package org.allbinary.input.automation.module.generic.configuration.profile
module SavedCaptureGenericProfileDataWorkerType_m
  use JR_m
  use InputImageType_m
  use GenericProfileDataWorkerType_m
  implicit none

  type, extends(GenericProfileDataWorkerType) :: SavedCaptureGenericProfileDataWorkerType
    character(len=:), allocatable :: f_path
    integer(4) :: f_lastFrame = 0
  contains
    procedure :: jm_getPath_0 => SavedCaptureGenericProfileDataWorkerType_jm_getPath_0
    procedure :: jm_setPath_1 => SavedCaptureGenericProfileDataWorkerType_jm_setPath_1
    procedure :: jm_getLastFrame_0 => SavedCaptureGenericProfileDataWorkerType_jm_getLastFrame_0
    procedure :: jm_setLastFrame_1 => SavedCaptureGenericProfileDataWorkerType_jm_setLastFrame_1
  end type

  class(SavedCaptureGenericProfileDataWorkerType), pointer, save :: SavedCaptureGenericProfileDataWorkerType_jcell_SAVED_CAPTURE => null()
  logical, save :: SavedCaptureGenericProfileDataWorkerType_jset_SAVED_CAPTURE = .false.

contains

  function SavedCaptureGenericProfileDataWorkerType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SavedCaptureGenericProfileDataWorkerType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SavedCaptureGenericProfileDataWorkerType)
      jresult => object
    end select
  end function

  function SavedCaptureGenericProfileDataWorkerType_jstatic_SAVED_CAPTURE() result(jresult)
    class(SavedCaptureGenericProfileDataWorkerType), pointer :: jresult
    if (.not. SavedCaptureGenericProfileDataWorkerType_jset_SAVED_CAPTURE) then
      SavedCaptureGenericProfileDataWorkerType_jset_SAVED_CAPTURE = .true.
      SavedCaptureGenericProfileDataWorkerType_jcell_SAVED_CAPTURE => SavedCaptureGenericProfileDataWorkerType_jnew_3(('Saved ' // jstatic_N66531%jm_getName_0()), JR_unescape('c:\\share\\captures\\2\\'), 100)
    end if
    jresult => SavedCaptureGenericProfileDataWorkerType_jcell_SAVED_CAPTURE
  end function

  subroutine SavedCaptureGenericProfileDataWorkerType_jsetstatic_SA_1be3eda1(jvalue)
    class(SavedCaptureGenericProfileDataWorkerType), target, optional :: jvalue
    SavedCaptureGenericProfileDataWorkerType_jset_SAVED_CAPTURE = .true.
    if (present(jvalue)) then
      SavedCaptureGenericProfileDataWorkerType_jcell_SAVED_CAPTURE => jvalue
    else
      SavedCaptureGenericProfileDataWorkerType_jcell_SAVED_CAPTURE => null()
    end if
  end subroutine

  recursive function SavedCaptureGenericProfileDataWorkerType_jnew_3(j_name, j_path, j_lastFrame) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_path
    integer(4), value :: j_lastFrame
    class(SavedCaptureGenericProfileDataWorkerType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SavedCaptureGenericProfileDataWorkerType'
    this%f_path = ''
    
    
        continue ! super()
        call this%jm_setPath_1(j_path)
        call this%jm_setLastFrame_1(j_lastFrame)
  end function

  recursive function SavedCaptureGenericProfileDataWorkerType_jm_getPath_0(this) result(jresult)
    class(SavedCaptureGenericProfileDataWorkerType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_path
        return
  end function

  recursive subroutine SavedCaptureGenericProfileDataWorkerType_jm_setPath_1(this, j_path)
    class(SavedCaptureGenericProfileDataWorkerType), target :: this
    character(len=*), intent(in) :: j_path
        this%f_path = j_path
  end subroutine

  recursive function SavedCaptureGenericProfileDataWorkerType_jm_getLastFrame_0(this) result(jresult)
    class(SavedCaptureGenericProfileDataWorkerType), target :: this
    integer(4) :: jresult
        jresult = this%f_lastFrame
        return
  end function

  recursive subroutine SavedCaptureGenericProfileDataWorkerType_jm_setLastFrame_1(this, j_lastFrame)
    class(SavedCaptureGenericProfileDataWorkerType), target :: this
    integer(4), value :: j_lastFrame
        this%f_lastFrame = j_lastFrame
  end subroutine
end module SavedCaptureGenericProfileDataWorkerType_m

function SavedCaptureGenericProfileDataWorkerType_jnew_3_jext(p1, p2, p3) result(this)
  use SavedCaptureGenericProfileDataWorkerType_m, only: JObject, SavedCaptureGenericProfileDataWorkerType_jnew_3
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      integer(4), value :: p3
  class(JObject), pointer :: this
  this => SavedCaptureGenericProfileDataWorkerType_jnew_3(p1, p2, p3)
end function

