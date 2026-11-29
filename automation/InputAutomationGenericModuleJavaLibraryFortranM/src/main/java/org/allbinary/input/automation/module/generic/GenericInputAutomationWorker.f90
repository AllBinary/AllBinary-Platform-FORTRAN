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
! package org.allbinary.input.automation.module.generic
module GenericInputAutomationWorker_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use AbstractInputAutomationWorker_m
  use InputAutomationActionInterface_m
  use GenericProfile_m
  use GenericProfileDataWorkerType_m
  use GenericProfileAction_m
  use GenericProfileActionScript_m
  use CapturedBufferedImagesCacheSingleton_m
  use LogUtil_m
  use J2SECacheInterface_m
  use ImageComparatorConstraintsInterface_m
  use ImageComparisonWorker_m
  use MotionRectangleConstraintsInterface_m
  use MotionRectanglesWorker_m
  use Long_m
  use GenericProfileCaptureWorkerFactory_m
  use CaptureWorkerUtil_m
  use CaptureWorkerInterface_m
  use GenericProfileActions_m
  implicit none

  type, extends(AbstractInputAutomationWorker) :: GenericInputAutomationWorker
    character(len=:), allocatable :: f_PROCESS_DATA_WORKER_RESULTS
    integer(8) :: f_lastFrame = 0_8
    integer(8) :: f_frame = 0_8
    class(GenericProfile), pointer :: f_genericProfile => null()
  contains
    procedure :: jm_processDataWorkerResults_0 => GenericInputAutomationWorker_jm_processDataWorkerResults_0
    procedure :: jm_process_0 => GenericInputAutomationWorker_jm_process_0
    procedure :: jm_getGenericProfile_0 => GenericInputAutomationWorker_jm_getGenericProfile_0
    procedure :: jm_setGenericProfile_1 => GenericInputAutomationWorker_jm_setGenericProfile_1
    procedure :: jm_getFrame_0 => GenericInputAutomationWorker_jm_getFrame_0
    procedure :: jm_setFrame_1 => GenericInputAutomationWorker_jm_setFrame_1
  end type


contains

  function GenericInputAutomationWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericInputAutomationWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericInputAutomationWorker)
      jresult => object
    end select
  end function

  recursive function GenericInputAutomationWorker_jnew_4(j_inputAutomationActionInterface, j_genericProfile, j_motionRectangleConstraintsInterface, j_imageComparatorConstraintsInterface) result(this)
    class(InputAutomationActionInterface), target, optional :: j_inputAutomationActionInterface
    class(GenericProfile), target, optional :: j_genericProfile
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
    class(ImageComparatorConstraintsInterface), target, optional :: j_imageComparatorConstraintsInterface
    class(GenericInputAutomationWorker), pointer :: this
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(GenericProfileDataWorkerType), pointer :: j_genericProfileDataWorkerType
    integer(4) :: j_index
    class(GenericProfile), pointer :: jtemp1
    class(ImageComparisonWorker), pointer :: jtemp2
    class(CaptureWorkerInterface), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericInputAutomationWorker'
    this%f_PROCESS_DATA_WORKER_RESULTS = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
    this%f_lastFrame = (-1)
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_setCaptureWorker_1(GenericProfileCaptureWorkerFactory_jm_getInstance_1(j_genericProfile))
        call this%jm_setInputAutomationActionInterface_1(j_inputAutomationActionInterface)
        call this%jm_setImageComparisonWorker_1(ImageComparisonWorker_jnew_1(j_imageComparatorConstraintsInterface))
        call this%jm_setMotionRectanglesWorker_1(MotionRectanglesWorker_jnew_1(j_motionRectangleConstraintsInterface))
        call this%jm_setGenericProfile_1(j_genericProfile)
        jtemp1 => this%jm_getGenericProfile_0()
        j_vector => jtemp1%jm_getGenericProfileDataWorkerTypeVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_genericProfileDataWorkerType => GenericProfileDataWorkerType_jcast(j_vector%jm_get_1(j_index))
            call this%f_logUtil%jm_putF_3(('Adding Listener: ' // JR_toString(j_genericProfileDataWorkerType)), this, this%f_commonStrings%f_CONSTRUCTOR)
            if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_COMPARISON())) then
                jtemp3 => this%jm_getCaptureWorker_0()
                call jtemp3%jm_addListenerInterface_1(this%jm_getImageComparisonWorker_0())
            else if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_MOTION())) then
                jtemp2 => this%jm_getImageComparisonWorker_0()
                call jtemp2%jm_addListenerInterface_1(this%jm_getMotionRectanglesWorker_0())
            end if
            j_index = j_index + 1
        end do
  end function

  recursive subroutine GenericInputAutomationWorker_jm_processDataWorkerResults_0(this)
    class(GenericInputAutomationWorker), target :: this
    class(J2SECacheInterface), pointer :: j_cacheInterface
    type(JRef), allocatable :: j_keyArray(:)
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_actionNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_actionNameString
    class(GenericProfileAction), pointer :: j_genericProfileAction
    class(GenericProfileActionScript), pointer :: j_genericProfileActionScript
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_index
    class(JObject), pointer :: jtemp4
    class(GenericProfileActions), pointer :: jtemp5
    class(GenericProfile), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_PROCESS_DATA_WORKER_RESULTS)
        call this%jm_waitForDataWorkers_0()
        j_cacheInterface => J2SECacheInterface_jcast(CapturedBufferedImagesCacheSingleton_jm_getInstance_0())
        jtemp4 => j_cacheInterface%jm_keySet_0()
        j_keyArray = jtemp4%jm_toArray_0()
        if ((size(j_keyArray, 1) > 0)) then
            call this%f_logUtil%jm_putF_3('Image Available', this, this%f_PROCESS_DATA_WORKER_RESULTS)
            call this%jm_setFrame_1(j_keyArray(((size(j_keyArray, 1) - 1)) + 1)%v)
            if ((this%jm_getFrame_0() > this%f_lastFrame)) then
                call this%f_logUtil%jm_putF_3(('Processing new frame: ' // JR_toString(this%jm_getFrame_0())), this, this%f_PROCESS_DATA_WORKER_RESULTS)
                jtemp6 => this%jm_getGenericProfile_0()
                jtemp5 => jtemp6%jm_getGenericProfileActions_0()
                j_hashMap => jtemp5%jm_getHashMap_0()
                j_set => j_hashMap%jm_keySet_0()
                call this%f_logUtil%jm_putF_3((('Processing ' // JR_intString(j_set%jm_size_0())) // 'Actions'), this, this%f_PROCESS_DATA_WORKER_RESULTS)
                j_actionNameArray = j_set%jm_toArray_0()
                j_size = size(j_actionNameArray, 1)
                j_index = 0
                do while ((j_index < j_size))
                    j_actionNameString = JR_toString(j_actionNameArray((j_index) + 1)%v)
                    call this%f_logUtil%jm_putF_3(('Processing Action: ' // j_actionNameString), this, this%f_PROCESS_DATA_WORKER_RESULTS)
                    j_genericProfileAction => GenericProfileAction_jcast(j_hashMap%jm_get_1(j_actionNameString))
                    j_genericProfileActionScript => j_genericProfileAction%jm_getGenericProfileActionScript_0()
                    j_vector => j_genericProfileActionScript%jm_getProfileActionConditionInterfaceVector_0()
                    call CaptureWorkerUtil_jm_processProfileActionConditions_2(j_vector, this%jm_getFrame_0())
                    j_index = j_index + 1
                end do
                this%f_lastFrame = this%jm_getFrame_0()
            end if
        else
            call this%f_logUtil%jm_putF_3('Image Not Available', this, this%f_PROCESS_DATA_WORKER_RESULTS)
        end if
  end subroutine

  recursive subroutine GenericInputAutomationWorker_jm_process_0(this)
    class(GenericInputAutomationWorker), target :: this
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

  recursive function GenericInputAutomationWorker_jm_getGenericProfile_0(this) result(jresult)
    class(GenericInputAutomationWorker), target :: this
    class(GenericProfile), pointer :: jresult
        jresult => this%f_genericProfile
        return
  end function

  recursive subroutine GenericInputAutomationWorker_jm_setGenericProfile_1(this, j_genericProfile)
    class(GenericInputAutomationWorker), target :: this
    class(GenericProfile), target, optional :: j_genericProfile
        this%f_genericProfile => j_genericProfile
  end subroutine

  recursive function GenericInputAutomationWorker_jm_getFrame_0(this) result(jresult)
    class(GenericInputAutomationWorker), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function

  recursive subroutine GenericInputAutomationWorker_jm_setFrame_1(this, j_frame)
    class(GenericInputAutomationWorker), target :: this
    integer(8), value :: j_frame
        this%f_frame = j_frame
  end subroutine
end module GenericInputAutomationWorker_m

