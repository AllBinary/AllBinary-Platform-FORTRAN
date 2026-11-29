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
! package org.allbinary.logic.communication.smtp.configuration.user.event
module UserEmailEventConfigurationView_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StdUtil_m
  use Document_m
  use Node_m
  use NodeList_m
  use UserEmailEventConfigurationInterface_m
  use UserEmailEventConfigurationData_m
  use UserEmailEventConfiguration_m
  use UserEmailEventConfigurationMapping_m
  implicit none

  type, extends(DomNodeInterface) :: UserEmailEventConfigurationView
    class(UserEmailEventConfigurationInterface), pointer :: f_userEmailEventConfigurationInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => UserEmailEventConfigurationView_jm_toXmlNode_1
    procedure :: jm_getUserEmailEventConfigurationInterface_0 => UserEmailEventConfigurationView_jm_getUserEmailEventCo_e9b19c84
    procedure :: jm_setUserEmailEventConfigurationInterface_1 => UserEmailEventConfigurationView_jm_setUserEmailEventCo_8133a091
  end type


contains

  function UserEmailEventConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventConfigurationView)
      jresult => object
    end select
  end function

  recursive function UserEmailEventConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(UserEmailEventConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_eventListenerClassPath
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventConfigurationView'
    
        j_childNodeList => j_node%jm_getChildNodes_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_name = DomNodeHelper_jm_getTextNodeValue_2(UserEmailEventConfigurationData_jstatic_NAME(), j_childNodeList)
        jdiscardRef => j_hashMap%jm_put_2(UserEmailEventConfigurationData_jstatic_NAME(), j_name)
        j_eventListenerClassPath = DomNodeHelper_jm_getTextNodeValue_2(UserEmailEventConfigurationData_jstatic_LISTENER_CLASSPATH(), j_childNodeList)
        jdiscardRef => j_hashMap%jm_put_2(UserEmailEventConfigurationData_jstatic_LISTENER_CLASSPATH(), j_eventListenerClassPath)
        call this%jm_setUserEmailEventConfigurationInterface_1(UserEmailEventConfigurationInterface_jcast(UserEmailEventConfiguration_jnew_1(j_hashMap)))
  end function

  recursive function UserEmailEventConfigurationView_jnew_1b(j_userEmailEventConfigurationInterface) result(this)
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
    class(UserEmailEventConfigurationView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventConfigurationView'
    
        call this%jm_setUserEmailEventConfigurationInterface_1(j_userEmailEventConfigurationInterface)
  end function

  recursive function UserEmailEventConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserEmailEventConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(UserEmailEventConfigurationMapping), pointer :: j_userEmailEventConfigurationMapping
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
        j_userEmailEventConfigurationMapping => UserEmailEventConfigurationMapping_jnew_1(this%jm_getUserEmailEventConfigurationInterface_0())
        j_hashMap => j_userEmailEventConfigurationMapping%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, UserEmailEventConfigurationData_jstatic_NAME(), j_hashMap)
        jresult => j_node
        return
  end function

  recursive function UserEmailEventConfigurationView_jm_getUserEmailEventCo_e9b19c84(this) result(jresult)
    class(UserEmailEventConfigurationView), target :: this
    class(UserEmailEventConfigurationInterface), pointer :: jresult
        jresult => this%f_userEmailEventConfigurationInterface
        return
  end function

  recursive subroutine UserEmailEventConfigurationView_jm_setUserEmailEventCo_8133a091(this, j_userEmailEventConfigurationInterface)
    class(UserEmailEventConfigurationView), target :: this
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
        this%f_userEmailEventConfigurationInterface => j_userEmailEventConfigurationInterface
  end subroutine
end module UserEmailEventConfigurationView_m

