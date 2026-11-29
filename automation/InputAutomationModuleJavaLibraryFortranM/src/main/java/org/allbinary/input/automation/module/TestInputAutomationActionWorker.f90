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
! package org.allbinary.input.automation.module
module TestInputAutomationActionWorker_m
  use JR_m
  use Set_m
  use InputRobotFactory_m
  use InputRobotInterface_m
  use LogUtil_m
  use ImageComparatorConstraintsInterface_m
  use MotionRectangleConstraintsInterface_m
  use ABHashtable_m
  use Thread_m
  use AbstractInputAutomationWorker_m
  use InputAutomationActionInterface_m
  implicit none

  type, extends(AbstractInputAutomationWorker) :: TestInputAutomationActionWorker
    integer(4) :: f_sleep = 0
  contains
    procedure :: jm_processBetweenWorkers_0 => TestInputAutomationActionWorker_jm_processBetweenWorkers_0
    procedure :: jm_process_0 => TestInputAutomationActionWorker_jm_process_0
  end type


contains

  function TestInputAutomationActionWorker_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestInputAutomationActionWorker), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestInputAutomationActionWorker)
      jresult => object
    end select
  end function

  recursive function TestInputAutomationActionWorker_jnew_4(j_sleep, j_inputAutomationActionInterface, j_imageComparatorConstraintsInterface, j_motionRectangleConstraintsInterface) result(this)
    integer(4), value :: j_sleep
    class(InputAutomationActionInterface), target, optional :: j_inputAutomationActionInterface
    class(ImageComparatorConstraintsInterface), target, optional :: j_imageComparatorConstraintsInterface
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
    class(TestInputAutomationActionWorker), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TestInputAutomationActionWorker'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        call this%f_logUtil%jm_putF_3('BasicTestAttackWorder', this, this%f_commonStrings%f_CONSTRUCTOR)
        this%f_sleep = j_sleep
  end function

  recursive subroutine TestInputAutomationActionWorker_jm_processBetweenWorkers_0(this)
    class(TestInputAutomationActionWorker), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call Thread_jm_sleep_1(2000)
  end subroutine

  recursive subroutine TestInputAutomationActionWorker_jm_process_0(this)
    class(TestInputAutomationActionWorker), target :: this
    class(ABHashtable), pointer :: j_hashtable
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_inputTypeNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_inputTypeNameString
    class(InputRobotInterface), pointer :: j_robot
    integer(4) :: j_index
    class(InputRobotFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_PROCESS)
        jtemp1 => InputRobotFactory_jm_getInstance_0()
        j_hashtable => jtemp1%jm_get_0()
        j_set => j_hashtable%jm_keySet_0()
        j_inputTypeNameArray = j_set%jm_toArray_0()
        j_size = size(j_inputTypeNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_inputTypeNameString = JR_toString(j_inputTypeNameArray((j_index) + 1)%v)
            j_robot => InputRobotInterface_jcast(j_hashtable%jm_get_1(JR_boxString(j_inputTypeNameString)))
            if ((this%f_sleep > 0)) then
                call Thread_jm_sleep_1(this%f_sleep)
            end if
            j_index = j_index + 1
        end do
  end subroutine
end module TestInputAutomationActionWorker_m

