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
! package org.allbinary.business.user.modules.configuration
module UserConfigurationView_m
  use JR_m
  use EntryData_m
  use TimeCreatedView_m
  use TimeLastModifiedView_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use UserEmailConfigurationData_m
  use UserEmailConfigurationInterface_m
  use UserEmailConfigurationView_m
  use Document_m
  use Node_m
  use NodeList_m
  use UserConfigurationInterface_m
  use UserConfiguration_m
  use UserConfigurationData_m
  implicit none

  type, extends(DomNodeInterface) :: UserConfigurationView
    class(UserConfigurationInterface), pointer :: f_userConfigurationInterface => null()
  contains
    procedure :: jm_getUserConfigurationInterface_0 => UserConfigurationView_jm_getUserConfigurationInterface_0
    procedure :: jm_toXmlNode_1 => UserConfigurationView_jm_toXmlNode_1
  end type


contains

  function UserConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfigurationView)
      jresult => object
    end select
  end function

  recursive function UserConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(UserConfigurationView), pointer :: this
    class(NodeList), pointer :: j_childNodeList
    class(Node), pointer :: j_emailConfigurationNode
    class(UserEmailConfigurationView), pointer :: j_userEmailConfigurationView
    class(UserEmailConfigurationInterface), pointer :: j_userEmailConfigurationInterface
    class(Node), pointer :: j_timeCreatedNode
    class(TimeCreatedView), pointer :: j_timeCreatedView
    class(Node), pointer :: j_timeLastModifiedNode
    class(TimeLastModifiedView), pointer :: j_timeLastModifiedView
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserConfigurationView'
    
        this%f_userConfigurationInterface => UserConfigurationInterface_jcast(UserConfiguration_jnew_0())
        j_childNodeList => j_node%jm_getChildNodes_0()
        j_emailConfigurationNode => DomSearchHelper_jm_getNode_2(UserEmailConfigurationData_jstatic_NAME(), j_childNodeList)
        j_userEmailConfigurationView => UserEmailConfigurationView_jnew_1(j_emailConfigurationNode)
        j_userEmailConfigurationInterface => UserEmailConfigurationInterface_jcast(j_userEmailConfigurationView%jm_getEmailConfigurationInterface_0())
        call this%f_userConfigurationInterface%jm_setUserEmailConfigurationInterface_1(j_userEmailConfigurationInterface)
        jtemp1 => EntryData_jm_getInstance_0()
        j_timeCreatedNode => DomSearchHelper_jm_getNode_2(jtemp1%f_TIMECREATED, j_childNodeList)
        j_timeCreatedView => TimeCreatedView_jnew_1(j_timeCreatedNode)
        call this%f_userConfigurationInterface%jm_setTimeCreated_1(j_timeCreatedView%jm_getTimeCreated_0())
        jtemp2 => EntryData_jm_getInstance_0()
        j_timeLastModifiedNode => DomSearchHelper_jm_getNode_2(jtemp2%f_LASTMODIFIED, j_childNodeList)
        j_timeLastModifiedView => TimeLastModifiedView_jnew_1(j_timeLastModifiedNode)
        call this%f_userConfigurationInterface%jm_setTimeLastModified_1(j_timeLastModifiedView%jm_getTimeLastModified_0())
  end function

  recursive function UserConfigurationView_jnew_1b(j_userConfigurationInterface) result(this)
    class(UserConfigurationInterface), target, optional :: j_userConfigurationInterface
    class(UserConfigurationView), pointer :: this
    allocate(this)
    this%jclass = 'UserConfigurationView'
    
        this%f_userConfigurationInterface => j_userConfigurationInterface
  end function

  recursive function UserConfigurationView_jm_getUserConfigurationInterface_0(this) result(jresult)
    class(UserConfigurationView), target :: this
    class(UserConfigurationInterface), pointer :: jresult
        jresult => this%f_userConfigurationInterface
        return
  end function

  recursive function UserConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(UserEmailConfigurationView), pointer :: j_userEmailConfigurationView
    class(TimeCreatedView), pointer :: j_timeCreatedView
    class(TimeLastModifiedView), pointer :: j_timeLastModifiedView
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(UserConfigurationData_jstatic_NAME())
        j_userEmailConfigurationView => UserEmailConfigurationView_jnew_1(this%f_userConfigurationInterface%jm_getUserEmailConfigurationInterface_0())
        call j_node%jm_appendChild_1(j_userEmailConfigurationView%jm_toXmlNode_1(j_document))
        j_timeCreatedView => TimeCreatedView_jnew_1(this%f_userConfigurationInterface%jm_getTimeCreated_0())
        call j_node%jm_appendChild_1(j_timeCreatedView%jm_toXmlNode_1(j_document))
        j_timeLastModifiedView => TimeLastModifiedView_jnew_1(this%f_userConfigurationInterface%jm_getTimeLastModified_0())
        call j_node%jm_appendChild_1(j_timeLastModifiedView%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module UserConfigurationView_m

