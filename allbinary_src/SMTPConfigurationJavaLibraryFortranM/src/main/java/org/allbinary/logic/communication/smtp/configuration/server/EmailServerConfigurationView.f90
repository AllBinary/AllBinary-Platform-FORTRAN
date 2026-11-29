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
! package org.allbinary.logic.communication.smtp.configuration.server
module EmailServerConfigurationView_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use NodeList_m
  use EmailServerConfigurationInterface_m
  use EmailServerConfigurationData_m
  use EmailServerConfiguration_m
  use EmailServerConfigurationMapping_m
  implicit none

  type, extends(DomNodeInterface) :: EmailServerConfigurationView
    class(EmailServerConfigurationInterface), pointer :: f_emailServerConfigurationInterface => null()
  contains
    procedure :: jm_getEmailConfigurationInterface_0 => EmailServerConfigurationView_jm_getEmailConfigurationI_142e9133
    procedure :: jm_toXmlNode_1 => EmailServerConfigurationView_jm_toXmlNode_1
  end type


contains

  function EmailServerConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailServerConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailServerConfigurationView)
      jresult => object
    end select
  end function

  recursive function EmailServerConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(EmailServerConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    character(len=:), allocatable :: j_server
    character(len=:), allocatable :: j_accountName
    character(len=:), allocatable :: j_password
    allocate(this)
    this%jclass = 'EmailServerConfigurationView'
    
        j_childNodeList => j_node%jm_getChildNodes_0()
        j_server = DomNodeHelper_jm_getTextNodeValue_2(EmailServerConfigurationData_jstatic_SERVER(), j_childNodeList)
        j_accountName = DomNodeHelper_jm_getTextNodeValue_2(EmailServerConfigurationData_jstatic_ACCOUNT(), j_childNodeList)
        j_password = DomNodeHelper_jm_getTextNodeValue_2(EmailServerConfigurationData_jstatic_PASSWORD(), j_childNodeList)
        this%f_emailServerConfigurationInterface => EmailServerConfigurationInterface_jcast(EmailServerConfiguration_jnew_3(j_accountName, j_password, j_server))
  end function

  recursive function EmailServerConfigurationView_jnew_1b(j_emailServerConfigurationInterface) result(this)
    class(EmailServerConfigurationInterface), target, optional :: j_emailServerConfigurationInterface
    class(EmailServerConfigurationView), pointer :: this
    allocate(this)
    this%jclass = 'EmailServerConfigurationView'
    
        this%f_emailServerConfigurationInterface => j_emailServerConfigurationInterface
  end function

  recursive function EmailServerConfigurationView_jm_getEmailConfigurationI_142e9133(this) result(jresult)
    class(EmailServerConfigurationView), target :: this
    class(EmailServerConfigurationInterface), pointer :: jresult
        jresult => this%f_emailServerConfigurationInterface
        return
  end function

  recursive function EmailServerConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(EmailServerConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(EmailServerConfigurationMapping), pointer :: j_emailConfigurationMapping
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
        j_emailConfigurationMapping => EmailServerConfigurationMapping_jnew_1(this%f_emailServerConfigurationInterface)
        j_hashMap => j_emailConfigurationMapping%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, EmailServerConfigurationData_jstatic_NAME(), j_hashMap)
        jresult => j_node
        return
  end function
end module EmailServerConfigurationView_m

