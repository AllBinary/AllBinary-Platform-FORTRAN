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
! package org.allbinary.input.automation.robot.osgi
module InputAutomationRobotOSGIServiceVisitor_m
  use JR_m
  use InputAutomationRobotServiceInterface_m
  use InputRobotFactory_m
  use InputRobotInterface_m
  use LogUtil_m
  use OSGIServiceInterface_m
  use OSGIServiceVisitorInterface_m
  use CommonStrings_m
  use Boolean_m
  implicit none

  type, extends(OSGIServiceVisitorInterface) :: InputAutomationRobotOSGIServiceVisitor
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_visit_1 => InputAutomationRobotOSGIServiceVisitor_jm_visit_1
    procedure :: jm_visit_1b => InputAutomationRobotOSGIServiceVisitor_jm_visit_1b
  end type


contains

  function InputAutomationRobotOSGIServiceVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotOSGIServiceVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotOSGIServiceVisitor)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotOSGIServiceVisitor_jnew_0() result(this)
    class(InputAutomationRobotOSGIServiceVisitor), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationRobotOSGIServiceVisitor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function InputAutomationRobotOSGIServiceVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(InputAutomationRobotOSGIServiceVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
        jresult => this%jm_visit_1b(OSGIServiceInterface_jcast(j_anyType))
        return
  end function

  recursive function InputAutomationRobotOSGIServiceVisitor_jm_visit_1b(this, j_anyType) result(jresult)
    class(InputAutomationRobotOSGIServiceVisitor), target :: this
    class(OSGIServiceInterface), target, optional :: j_anyType
    logical :: jresult
    class(InputAutomationRobotServiceInterface), pointer :: j_inputAutomationRobotServiceInterface
    type(JRef), allocatable :: j_inputRobotInterfaceArray(:)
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
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'visit')
            j_inputAutomationRobotServiceInterface => InputAutomationRobotServiceInterface_jcast(j_anyType)
            j_inputRobotInterfaceArray = j_inputAutomationRobotServiceInterface%jm_getInputRobotInterfaceArray_0()
            j_index = 0
            do while ((j_index < size(j_inputRobotInterfaceArray, 1)))
                associate (jstaticref1 => InputRobotInterface_jcast(j_inputRobotInterfaceArray((j_index) + 1)%v))
                call this%f_logUtil%jm_putF_3(('Adding: ' // jstaticref1%jm_getName_0()), this, 'visit')
                end associate
                jtemp1 => InputRobotFactory_jm_getInstance_0()
                call jtemp1%jm_add_1(InputRobotInterface_jcast(j_inputRobotInterfaceArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            jresult = .true.
            return
  end function
end module InputAutomationRobotOSGIServiceVisitor_m

