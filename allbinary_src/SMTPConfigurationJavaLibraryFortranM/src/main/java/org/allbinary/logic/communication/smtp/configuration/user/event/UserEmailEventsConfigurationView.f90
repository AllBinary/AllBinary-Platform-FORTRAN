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
module UserEmailEventsConfigurationView_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailEventsConfigurationInterface_m
  use UserEmailEventsConfiguration_m
  use UserEmailEventConfigurationData_m
  use UserEmailEventConfigurationView_m
  use UserEmailEventsConfigurationMapping_m
  use UserEmailEventsConfigurationData_m
  use UserEmailEventConfigurationInterface_m
  implicit none

  type, extends(DomNodeInterface) :: UserEmailEventsConfigurationView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(UserEmailEventsConfigurationInterface), pointer :: f_userEmailEventsConfigurationInterface => null()
  contains
    procedure :: jm_getUserEmailEventsConfigurationInterface_0 => UserEmailEventsConfigurationView_jm_getUserEmailEvents_0dae2876
    procedure :: jm_toXmlNode_1 => UserEmailEventsConfigurationView_jm_toXmlNode_1
  end type


contains

  function UserEmailEventsConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventsConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventsConfigurationView)
      jresult => object
    end select
  end function

  recursive function UserEmailEventsConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(UserEmailEventsConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    class(BasicArrayList), pointer :: j_emailEventConfigurationNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_userEmailConfigurationNode
    class(UserEmailEventConfigurationView), pointer :: j_userEmailEventConfigurationView
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventsConfigurationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_userEmailEventsConfigurationInterface => UserEmailEventsConfigurationInterface_jcast(UserEmailEventsConfiguration_jnew_0())
        j_childNodeList => j_node%jm_getChildNodes_0()
        j_emailEventConfigurationNodeVector => DomSearchHelper_jm_getAllNodesNoThrow_2(UserEmailEventConfigurationData_jstatic_NAME(), j_childNodeList)
        j_size = j_emailEventConfigurationNodeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userEmailConfigurationNode => Node_jcast(j_emailEventConfigurationNodeVector%jm_get_1(j_index))
            j_userEmailEventConfigurationView => UserEmailEventConfigurationView_jnew_1(j_userEmailConfigurationNode)
            call this%f_userEmailEventsConfigurationInterface%jm_addUserEmailEventConfiguration_1(j_userEmailEventConfigurationView%jm_getUserEmailEventConfigurationInterface_0())
            j_index = j_index + 1
        end do
  end function

  recursive function UserEmailEventsConfigurationView_jnew_1b(j_userEmailEventsConfigurationInterface) result(this)
    class(UserEmailEventsConfigurationInterface), target, optional :: j_userEmailEventsConfigurationInterface
    class(UserEmailEventsConfigurationView), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventsConfigurationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_userEmailEventsConfigurationInterface => j_userEmailEventsConfigurationInterface
  end function

  recursive function UserEmailEventsConfigurationView_jm_getUserEmailEvents_0dae2876(this) result(jresult)
    class(UserEmailEventsConfigurationView), target :: this
    class(UserEmailEventsConfigurationInterface), pointer :: jresult
        jresult => this%f_userEmailEventsConfigurationInterface
        return
  end function

  recursive function UserEmailEventsConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserEmailEventsConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(UserEmailEventsConfigurationMapping), pointer :: j_userEmailConfigurationMapping
    class(Node), pointer :: j_node
    class(HashMap), pointer :: j_emailEventHashMap
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_eventNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_eventName
    class(UserEmailEventConfigurationInterface), pointer :: j_userEmailEventsConfigurationInterface
    class(UserEmailEventConfigurationView), pointer :: j_userEmailEventConfigurationView
    integer(4) :: j_index
    class(UserEmailEventsConfigurationInterface), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_userEmailConfigurationMapping => UserEmailEventsConfigurationMapping_jnew_1(this%f_userEmailEventsConfigurationInterface)
        j_node => j_document%jm_createElement_1(UserEmailEventsConfigurationData_jstatic_NAME())
        jtemp1 => this%jm_getUserEmailEventsConfigurationInterface_0()
        j_emailEventHashMap => jtemp1%jm_getEventConfigurationHashMap_0()
        j_set => j_emailEventHashMap%jm_keySet_0()
        associate (jstatic_N70526 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70526%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Number Of Email Events Specified in file: ' // JR_intString(j_set%jm_size_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        j_eventNameArray = j_set%jm_toArray_0()
        j_size = size(j_eventNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_eventName = JR_toString(j_eventNameArray((j_index) + 1)%v)
            j_userEmailEventsConfigurationInterface => UserEmailEventConfigurationInterface_jcast(j_emailEventHashMap%jm_get_1(j_eventName))
            j_userEmailEventConfigurationView => UserEmailEventConfigurationView_jnew_1(j_userEmailEventsConfigurationInterface)
            call j_node%jm_appendChild_1(j_userEmailEventConfigurationView%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function
end module UserEmailEventsConfigurationView_m

