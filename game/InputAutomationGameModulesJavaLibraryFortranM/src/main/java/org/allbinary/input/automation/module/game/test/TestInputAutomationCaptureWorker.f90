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
! package org.allbinary.input.automation.module.game.test
module TestInputAutomationCaptureWorker_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use AbstractInputAutomationWorker_m
  use InputAutomationActionInterface_m
  use GenericProfileAction_m
  use GenericProfileActions_m
  use GenericProfileActionScript_m
  use CapturedBufferedImagesCacheSingleton_m
  use LogUtil_m
  use J2SECacheInterface_m
  use ImageComparatorConstraintsInterface_m
  use MotionRectangleConstraintsInterface_m
  implicit none

  type, extends(AbstractInputAutomationWorker) :: TestInputAutomationCaptureWorker
    class(GenericProfileActions), pointer :: f_genericProfileActions => null()
    character(len=:), allocatable :: f_MESSAGE
    character(len=:), allocatable :: f_PROCESS_DATA_WORKER_RESULTS
    character(len=:), allocatable :: f_IMAGE_AVAILABLE_SO_PROCESSING
    character(len=:), allocatable :: f_IMAGE_NOT_AVAILABLE
  contains
    procedure :: jm_processDataWorkerResults_0 => TestInputAutomationCaptureWorker_jm_processDataWorkerResults_0
    procedure :: jm_process_0 => TestInputAutomationCaptureWorker_jm_process_0
    procedure :: jm_getGenericProfileActions_0 => TestInputAutomationCaptureWorker_jm_getGenericProfileActions_0
    procedure :: jm_setGenericProfileActions_1 => TestInputAutomationCaptureWorker_jm_setGenericProfileActions_1
  end type


contains

  function TestInputAutomationCaptureWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestInputAutomationCaptureWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestInputAutomationCaptureWorker)
      jresult => object
    end select
  end function

  recursive function TestInputAutomationCaptureWorker_jnew_4(j_inputAutomationActionInterface, j_genericProfileActions, j_imageComparatorConstraintsInterface, j_motionRectangleConstraintsInterface) result(this)
    class(InputAutomationActionInterface), target, optional :: j_inputAutomationActionInterface
    class(GenericProfileActions), target, optional :: j_genericProfileActions
    class(ImageComparatorConstraintsInterface), target, optional :: j_imageComparatorConstraintsInterface
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
    class(TestInputAutomationCaptureWorker), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TestInputAutomationCaptureWorker'
    this%f_MESSAGE = ''
    this%f_PROCESS_DATA_WORKER_RESULTS = ''
    this%f_IMAGE_AVAILABLE_SO_PROCESSING = ''
    this%f_IMAGE_NOT_AVAILABLE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    this%f_MESSAGE = 'GenericInputAutomationCaptureWorker'
    this%f_PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
    this%f_IMAGE_AVAILABLE_SO_PROCESSING = 'Image Available so processing'
    this%f_IMAGE_NOT_AVAILABLE = 'Image Not Available'
        continue ! super()
        call this%f_logUtil%jm_putF_3(this%f_MESSAGE, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_setGenericProfileActions_1(j_genericProfileActions)
  end function

  recursive subroutine TestInputAutomationCaptureWorker_jm_processDataWorkerResults_0(this)
    class(TestInputAutomationCaptureWorker), target :: this
    class(J2SECacheInterface), pointer :: j_cacheInterface
    class(JObject), pointer :: j_anyType
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_actionNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_actionNameString
    class(GenericProfileAction), pointer :: j_genericProfileAction
    class(GenericProfileActionScript), pointer :: j_genericProfileActionScript
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(GenericProfileActions), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cacheInterface => J2SECacheInterface_jcast(CapturedBufferedImagesCacheSingleton_jm_getInstance_0())
        jtemp1 => j_cacheInterface%jm_keySet_0()
        if ((jtemp1%jm_size_0() > 0)) then
            call this%f_logUtil%jm_putF_3(this%f_IMAGE_AVAILABLE_SO_PROCESSING, this, this%f_PROCESS_DATA_WORKER_RESULTS)
            jtemp2 => j_cacheInterface%jm_keySet_0()
            associate (jstaticref1 => jtemp2%jm_toArray_0())
            j_anyType => jstaticref1((0) + 1)
            end associate
            jtemp3 => this%jm_getGenericProfileActions_0()
            j_hashMap => jtemp3%jm_getHashMap_0()
            j_set => j_hashMap%jm_keySet_0()
            j_actionNameArray = j_set%jm_toArray_0()
            j_size = size(j_actionNameArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_actionNameString = JR_toString(j_actionNameArray((j_index) + 1)%v)
                j_genericProfileAction => GenericProfileAction_jcast(j_hashMap%jm_get_1(j_actionNameString))
                j_genericProfileActionScript => j_genericProfileAction%jm_getGenericProfileActionScript_0()
                j_vector => j_genericProfileActionScript%jm_getProfileActionConditionInterfaceVector_0()
                j_index = j_index + 1
            end do
            jdiscardRef => j_cacheInterface%jm_get_1(j_anyType)
        else
            call this%f_logUtil%jm_putF_3(this%f_IMAGE_NOT_AVAILABLE, this, this%f_PROCESS_DATA_WORKER_RESULTS)
        end if
  end subroutine

  recursive subroutine TestInputAutomationCaptureWorker_jm_process_0(this)
    class(TestInputAutomationCaptureWorker), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_PROCESS)
        call this%jm_startDataWorkers_0()
        call this%jm_processDataWorkerResults_0()
  end subroutine

  recursive function TestInputAutomationCaptureWorker_jm_getGenericProfileActions_0(this) result(jresult)
    class(TestInputAutomationCaptureWorker), target :: this
    class(GenericProfileActions), pointer :: jresult
        jresult => this%f_genericProfileActions
        return
  end function

  recursive subroutine TestInputAutomationCaptureWorker_jm_setGenericProfileActions_1(this, j_genericProfileActions)
    class(TestInputAutomationCaptureWorker), target :: this
    class(GenericProfileActions), target, optional :: j_genericProfileActions
        this%f_genericProfileActions => j_genericProfileActions
  end subroutine
end module TestInputAutomationCaptureWorker_m

