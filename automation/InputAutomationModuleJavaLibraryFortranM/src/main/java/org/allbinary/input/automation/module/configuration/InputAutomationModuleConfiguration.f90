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
! package org.allbinary.input.automation.module.configuration
module InputAutomationModuleConfiguration_m
  use JR_m
  use DynamicObjectData_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use InputAutomationData_m
  use InputAutomationModuleData_m
  use InputAutomationModuleFactoryInterface_m
  use LogUtil_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  implicit none

  type, extends(JObject) :: InputAutomationModuleConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_className
    character(len=:), allocatable :: f_name
    class(InputAutomationModuleFactoryInterface), pointer :: f_inputAutomationModuleInterface => null()
  contains
    procedure :: jm_init_2 => InputAutomationModuleConfiguration_jm_init_2
    procedure :: jm_init_1 => InputAutomationModuleConfiguration_jm_init_1
    procedure :: jm_toDomNode_1 => InputAutomationModuleConfiguration_jm_toDomNode_1
    procedure :: jm_getName_0 => InputAutomationModuleConfiguration_jm_getName_0
    procedure :: jm_setName_1 => InputAutomationModuleConfiguration_jm_setName_1
    procedure :: jm_getClassName_0 => InputAutomationModuleConfiguration_jm_getClassName_0
    procedure :: jm_setClassName_1 => InputAutomationModuleConfiguration_jm_setClassName_1
    procedure :: jm_getInputAutomationModuleInterface_0 => InputAutomationModuleConfiguration_jm_getInputAutomati_e3d63dcd
    procedure :: jm_setInputAutomationModuleInterface_1 => InputAutomationModuleConfiguration_jm_setInputAutomati_b5ff3ada
  end type


contains

  function InputAutomationModuleConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleConfiguration)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleConfiguration_jnew_0() result(this)
    class(InputAutomationModuleConfiguration), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleConfiguration'
    this%f_className = ''
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive function InputAutomationModuleConfiguration_jnew_2(j_abeClientInformation, j_node) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(Node), target, optional :: j_node
    class(InputAutomationModuleConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfiguration'
    this%f_className = ''
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        call this%jm_init_2(j_abeClientInformation, j_node)
  end function

  recursive function InputAutomationModuleConfiguration_jnew_3(j_abeClientInformation, j_name, j_className) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_className
    class(InputAutomationModuleConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfiguration'
    this%f_className = ''
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        call this%jm_setName_1(j_name)
        call this%jm_setClassName_1(j_className)
        call this%jm_init_1(j_abeClientInformation)
  end function

  recursive function InputAutomationModuleConfiguration_jnew_1(j_inputAutomationModuleInterface) result(this)
    class(InputAutomationModuleFactoryInterface), target, optional :: j_inputAutomationModuleInterface
    class(InputAutomationModuleConfiguration), pointer :: this
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfiguration'
    this%f_className = ''
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        call this%jm_setInputAutomationModuleInterface_1(j_inputAutomationModuleInterface)
        jtemp1 = JR_className(this%f_inputAutomationModuleInterface)
        call this%jm_setClassName_1(jtemp1)
  end function

  recursive subroutine InputAutomationModuleConfiguration_jm_init_2(this, j_abeClientInformation, j_node)
    class(InputAutomationModuleConfiguration), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(Node), target, optional :: j_node
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_classNameNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_nodeList => j_node%jm_getChildNodes_0()
        if (associated(j_nodeList)) then
            j_classNameNode => DomSearchHelper_jm_getNode_2(DynamicObjectData_jstatic_NAME(), j_nodeList)
            if (associated(j_classNameNode)) then
                call this%jm_setClassName_1(DomNodeHelper_jm_getTextNodeValue_1(j_classNameNode))
                call this%jm_init_1(j_abeClientInformation)
            else
                call this%f_logUtil%jm_putF_3('Class Node Null', this, this%f_commonStrings%f_INIT)
            end if
        else
            call this%f_logUtil%jm_putF_3((InputAutomationData_jstatic_NAME() // ' Node Has No Children'), this, 'Contructor')
        end if
  end subroutine

  recursive subroutine InputAutomationModuleConfiguration_jm_init_1(this, j_abeClientInformation)
    class(InputAutomationModuleConfiguration), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(AbeFactory), pointer :: jtemp2
    class(AbeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(('Name: ' // this%jm_getName_0()), this, this%f_commonStrings%f_INIT)
            call this%f_logUtil%jm_putF_3(('ClassName: ' // this%f_className), this, this%f_commonStrings%f_INIT)
            jtemp3 => AbeFactory_jm_getInstance_0()
            jtemp2 => jtemp3%jm_getInstance_0()
            call this%jm_setInputAutomationModuleInterface_1(InputAutomationModuleFactoryInterface_jcast(jtemp2%jm_getInstance_2(j_abeClientInformation, this%jm_getClassName_0())))
  end subroutine

  recursive function InputAutomationModuleConfiguration_jm_toDomNode_1(this, j_document) result(jresult)
    class(InputAutomationModuleConfiguration), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_classNameNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(InputAutomationModuleData_jstatic_NAME())
        j_classNameNode => ModDomHelper_jm_createTextNode_3(j_document, DynamicObjectData_jstatic_NAME(), this%jm_getClassName_0())
        call j_node%jm_appendChild_1(j_classNameNode)
        jresult => j_node
        return
  end function

  recursive function InputAutomationModuleConfiguration_jm_getName_0(this) result(jresult)
    class(InputAutomationModuleConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine InputAutomationModuleConfiguration_jm_setName_1(this, j_name)
    class(InputAutomationModuleConfiguration), target :: this
    character(len=*), intent(in) :: j_name
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Name: ' // j_name), this, 'setName')
        this%f_name = j_name
  end subroutine

  recursive function InputAutomationModuleConfiguration_jm_getClassName_0(this) result(jresult)
    class(InputAutomationModuleConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_className
        return
  end function

  recursive subroutine InputAutomationModuleConfiguration_jm_setClassName_1(this, j_className)
    class(InputAutomationModuleConfiguration), target :: this
    character(len=*), intent(in) :: j_className
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('ClassName : ' // j_className), this, 'setClassName')
        this%f_className = j_className
  end subroutine

  recursive function InputAutomationModuleConfiguration_jm_getInputAutomati_e3d63dcd(this) result(jresult)
    class(InputAutomationModuleConfiguration), target :: this
    class(InputAutomationModuleFactoryInterface), pointer :: jresult
        jresult => this%f_inputAutomationModuleInterface
        return
  end function

  recursive subroutine InputAutomationModuleConfiguration_jm_setInputAutomati_b5ff3ada(this, j_inputAutomationModuleInterface)
    class(InputAutomationModuleConfiguration), target :: this
    class(InputAutomationModuleFactoryInterface), target, optional :: j_inputAutomationModuleInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('InputAutomationModuleFactoryInterface : ' // JR_toString(j_inputAutomationModuleInterface)), this, 'setInputAutomationModuleInterface')
        this%f_inputAutomationModuleInterface => j_inputAutomationModuleInterface
        call this%jm_setName_1(this%f_inputAutomationModuleInterface%jm_getName_0())
  end subroutine
end module InputAutomationModuleConfiguration_m

