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
! package org.allbinary.business.context.configuration
module ContextConfigurationView_m
  use JR_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use EmailServerConfigurationData_m
  use EmailServerConfigurationInterface_m
  use EmailServerConfigurationView_m
  use Document_m
  use Node_m
  use NodeList_m
  use ContextConfigurationInterface_m
  use ContextConfiguration_m
  use ContextConfigurationData_m
  implicit none

  type, extends(DomNodeInterface) :: ContextConfigurationView
    class(ContextConfigurationInterface), pointer :: f_contextConfigurationInterface => null()
  contains
    procedure :: jm_getContextConfigurationInterface_0 => ContextConfigurationView_jm_getContextConfigurationInterface_0
    procedure :: jm_toXmlNode_1 => ContextConfigurationView_jm_toXmlNode_1
  end type


contains

  function ContextConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfigurationView)
      jresult => object
    end select
  end function

  recursive function ContextConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(ContextConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    class(Node), pointer :: j_emailConfigurationNode
    class(EmailServerConfigurationView), pointer :: j_emailServerConfigurationView
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ContextConfigurationView'
    
        j_childNodeList => j_node%jm_getChildNodes_0()
        this%f_contextConfigurationInterface => ContextConfiguration_jnew_0()
        j_emailConfigurationNode => DomSearchHelper_jm_getNode_2(EmailServerConfigurationData_jstatic_NAME(), j_childNodeList)
        j_emailServerConfigurationView => EmailServerConfigurationView_jnew_1(j_emailConfigurationNode)
        call this%f_contextConfigurationInterface%jm_setEmailServerConfigurationInterface_1(EmailServerConfigurationInterface_jcast(j_emailServerConfigurationView%jm_getEmailConfigurationInterface_0()))
  end function

  recursive function ContextConfigurationView_jnew_1b(j_contextConfigurationInterface) result(this)
    class(ContextConfigurationInterface), target, optional :: j_contextConfigurationInterface
    class(ContextConfigurationView), pointer :: this
    allocate(this)
    this%jclass = 'ContextConfigurationView'
    
        this%f_contextConfigurationInterface => j_contextConfigurationInterface
  end function

  recursive function ContextConfigurationView_jm_getContextConfigurationInterface_0(this) result(jresult)
    class(ContextConfigurationView), target :: this
    class(ContextConfigurationInterface), pointer :: jresult
        jresult => this%f_contextConfigurationInterface
        return
  end function

  recursive function ContextConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ContextConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(EmailServerConfigurationView), pointer :: j_emailServerConfigurationView
    class(ContextConfigurationData), pointer :: jtemp1
    class(ContextConfigurationInterface), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ContextConfigurationData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
        jtemp2 => this%jm_getContextConfigurationInterface_0()
        j_emailServerConfigurationView => EmailServerConfigurationView_jnew_1(jtemp2%jm_getEmailServerConfigurationInterface_0())
        call j_node%jm_appendChild_1(j_emailServerConfigurationView%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module ContextConfigurationView_m

