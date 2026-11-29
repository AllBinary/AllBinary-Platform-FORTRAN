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
! package org.allbinary.logic.communication.smtp.configuration.user
module UserEmailConfigurationView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use LogUtil_m
  use UserEmailEventsConfigurationData_m
  use UserEmailEventsConfigurationInterface_m
  use UserEmailEventsConfigurationView_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailConfigurationInterface_m
  use UserEmailConfiguration_m
  use UserEmailConfigurationMapping_m
  use UserEmailConfigurationData_m
  implicit none

  type, extends(DomNodeInterface) :: UserEmailConfigurationView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(UserEmailConfigurationInterface), pointer :: f_userEmailConfigurationInterface => null()
  contains
    procedure :: jm_getEmailConfigurationInterface_0 => UserEmailConfigurationView_jm_getEmailConfigurationInterface_0
    procedure :: jm_toXmlNode_1 => UserEmailConfigurationView_jm_toXmlNode_1
  end type


contains

  function UserEmailConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailConfigurationView)
      jresult => object
    end select
  end function

  recursive function UserEmailConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(UserEmailConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    class(Node), pointer :: j_userEmailEventsConfigurationNode
    class(UserEmailEventsConfigurationView), pointer :: j_userEmailEventsConfigurationView
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailConfigurationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N69676 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69676%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_userEmailConfigurationInterface => UserEmailConfigurationInterface_jcast(UserEmailConfiguration_jnew_0())
        j_childNodeList => j_node%jm_getChildNodes_0()
        j_userEmailEventsConfigurationNode => DomSearchHelper_jm_getNodeNoThrow_2(UserEmailEventsConfigurationData_jstatic_NAME(), j_childNodeList)
        j_userEmailEventsConfigurationView => UserEmailEventsConfigurationView_jnew_1(j_userEmailEventsConfigurationNode)
        call this%f_userEmailConfigurationInterface%jm_setUserEmailEventsConfigurationInterface_1(j_userEmailEventsConfigurationView%jm_getUserEmailEventsConfigurationInterface_0())
  end function

  recursive function UserEmailConfigurationView_jnew_1b(j_userEmailConfigurationInterface) result(this)
    class(UserEmailConfigurationInterface), target, optional :: j_userEmailConfigurationInterface
    class(UserEmailConfigurationView), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailConfigurationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_userEmailConfigurationInterface => j_userEmailConfigurationInterface
  end function

  recursive function UserEmailConfigurationView_jm_getEmailConfigurationInterface_0(this) result(jresult)
    class(UserEmailConfigurationView), target :: this
    class(UserEmailConfigurationInterface), pointer :: jresult
        jresult => this%f_userEmailConfigurationInterface
        return
  end function

  recursive function UserEmailConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserEmailConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(UserEmailConfigurationMapping), pointer :: j_emailConfigurationMapping
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(UserEmailConfigurationInterface), pointer :: j_userEmailConfigurationInterface
    class(UserEmailEventsConfigurationInterface), pointer :: j_userEmailEventsConfigurationInterface
    class(UserEmailEventsConfigurationView), pointer :: j_userEmailEventsConfigurationView
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_emailConfigurationMapping => UserEmailConfigurationMapping_jnew_1(this%f_userEmailConfigurationInterface)
        j_hashMap => j_emailConfigurationMapping%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, UserEmailConfigurationData_jstatic_NAME(), j_hashMap)
        j_userEmailConfigurationInterface => this%jm_getEmailConfigurationInterface_0()
        j_userEmailEventsConfigurationInterface => j_userEmailConfigurationInterface%jm_getUserEmailEventsConfigurationInterface_0()
        j_userEmailEventsConfigurationView => UserEmailEventsConfigurationView_jnew_1(j_userEmailEventsConfigurationInterface)
        call j_node%jm_appendChild_1(j_userEmailEventsConfigurationView%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module UserEmailConfigurationView_m

