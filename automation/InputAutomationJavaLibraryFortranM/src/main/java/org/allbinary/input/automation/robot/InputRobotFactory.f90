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
! package org.allbinary.input.automation.robot
module InputRobotFactory_m
  use JR_m
  use GraphicsDevice_m
  use GraphicsEnvironment_m
  use Collection_m
  use Iterator_m
  use Set_m
  use StdUtil_m
  use LogUtil_m
  use JavaHelpSetNotifier_m
  use InterfaceUtil_m
  use SecuredNativeLibraryInterface_m
  use CommonStrings_m
  use ABHashtable_m
  use InputRobotInterface_m
  use InputRobot_m
  implicit none

  type, extends(JObject) :: InputRobotFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ABHashtable), pointer :: f_hashtable => null()
    class(HelpSetListener), pointer :: f_helpSetListenerInterface => null()
  contains
    procedure :: jm_addListener_1 => InputRobotFactory_jm_addListener_1
    procedure :: jm_add_1 => InputRobotFactory_jm_add_1
    procedure :: jm_loadLibraries_0 => InputRobotFactory_jm_loadLibraries_0
    procedure :: jm_unloadLibraries_0 => InputRobotFactory_jm_unloadLibraries_0
    procedure :: jm_get_0 => InputRobotFactory_jm_get_0
    procedure :: jm_get_1 => InputRobotFactory_jm_get_1
  end type

  class(InputRobotFactory), pointer, save :: InputRobotFactory_jcell_inputRobotFactory => null()
  logical, save :: InputRobotFactory_jset_inputRobotFactory = .false.

contains

  function InputRobotFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputRobotFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputRobotFactory)
      jresult => object
    end select
  end function

  function InputRobotFactory_jstatic_inputRobotFactory() result(jresult)
    class(InputRobotFactory), pointer :: jresult
    if (.not. InputRobotFactory_jset_inputRobotFactory) then
      InputRobotFactory_jset_inputRobotFactory = .true.
      InputRobotFactory_jcell_inputRobotFactory => InputRobotFactory_jnew_0()
    end if
    jresult => InputRobotFactory_jcell_inputRobotFactory
  end function

  subroutine InputRobotFactory_jsetstatic_inputRobotFactory(jvalue)
    class(InputRobotFactory), target, optional :: jvalue
    InputRobotFactory_jset_inputRobotFactory = .true.
    if (present(jvalue)) then
      InputRobotFactory_jcell_inputRobotFactory => jvalue
    else
      InputRobotFactory_jcell_inputRobotFactory => null()
    end if
  end subroutine

  recursive function InputRobotFactory_jnew_0() result(this)
    class(InputRobotFactory), pointer :: this
    class(GraphicsEnvironment), pointer :: j_graphenv
    type(JRef), allocatable :: j_screens(:)
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    integer(4) :: j_i
    class(ABHashtable), pointer :: jtemp2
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
    this%jclass = 'InputRobotFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp1%jm_createHashtable_0()
    
        continue ! try
            j_graphenv => GraphicsEnvironment_jm_getLocalGraphicsEnvironment_0()
            j_screens = j_graphenv%jm_getScreenDevices_0()
            continue
            j_i = 0
            do while ((j_i < size(j_screens, 1)))
                j_inputRobotInterface => InputRobotInterface_jcast(InputRobot_jnew_1(GraphicsDevice_jcast(j_screens((j_i) + 1)%v)))
                call this%f_logUtil%jm_putF_3(('Adding Robot: ' // j_inputRobotInterface%jm_getName_0()), this, 'getRobots')
                jtemp2 => this%jm_get_0()
                jdiscardRef => jtemp2%jm_put_2(j_inputRobotInterface%jm_getName_0(), j_inputRobotInterface)
                j_i = j_i + 1
            end do
            call this%f_logUtil%jm_putF_3(('Number Of Robots: ' // JR_intString(this%f_hashtable%jm_size_0())), this, 'getRobots')
  end function

  recursive function InputRobotFactory_jm_getInstance_0() result(jresult)
    class(InputRobotFactory), pointer :: jresult
        jresult => InputRobotFactory_jstatic_inputRobotFactory()
        return
  end function

  recursive subroutine InputRobotFactory_jm_addListener_1(this, j_helpSetListenerInterface)
    class(InputRobotFactory), target :: this
    class(HelpSetListener), target, optional :: j_helpSetListenerInterface
        this%f_helpSetListenerInterface => j_helpSetListenerInterface
  end subroutine

  recursive subroutine InputRobotFactory_jm_add_1(this, j_inputRobotInterface)
    class(InputRobotFactory), target :: this
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    class(HelpSet), pointer :: j_helpSet
    class(HelpSetEvent), pointer :: j_helpSetEvent
    class(ABHashtable), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Adding InputRobotInterface: ' // j_inputRobotInterface%jm_getName_0()), this, 'add')
        jtemp3 => this%jm_get_0()
        jdiscardRef => jtemp3%jm_put_2(j_inputRobotInterface%jm_getName_0(), j_inputRobotInterface)
        j_helpSet => j_inputRobotInterface%jm_getHelpSet_0()
        if (associated(this%f_helpSetListenerInterface)) then
            if (associated(j_helpSet)) then
                if ((.not. JavaHelpSetNotifier_jm_isNotified_1(j_helpSet))) then
                    j_helpSetEvent => HelpSetEvent_jnew_3(this, j_helpSet, HelpSetEvent_jstatic_HELPSET_ADDED())
                    call this%f_helpSetListenerInterface%jm_helpSetAdded_1(j_helpSetEvent)
                end if
            else
                call this%f_logUtil%jm_putF_3(('Null HelpSet For: ' // j_inputRobotInterface%jm_getName_0()), this, 'add')
            end if
        else
            call this%f_logUtil%jm_putF_3('No HelpSet Listener', this, 'add')
        end if
  end subroutine

  recursive subroutine InputRobotFactory_jm_loadLibraries_0(this)
    class(InputRobotFactory), target :: this
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    integer(4) :: j_index
    class(ABHashtable), pointer :: jtemp4
    class(InputRobotFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => this%jm_get_0()
        j_set => jtemp4%jm_keySet_0()
        call this%f_logUtil%jm_putF_3('Loading Libraries', this, 'loadLibraries')
        j_nameArray = j_set%jm_toArray_0()
        j_size = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            jtemp5 => InputRobotFactory_jm_getInstance_0()
            j_inputRobotInterface => jtemp5%jm_get_1(JR_toString(j_nameArray((j_index) + 1)%v))
            call InputRobotFactory_jm_loadLibrary_1(j_inputRobotInterface)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine InputRobotFactory_jm_loadLibraries_1(j_collection)
    class(JObject), target, optional :: j_collection
    class(LogUtil), pointer :: j_logUtil
    class(Iterator), pointer :: j_iterator
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        call j_logUtil%jm_putF_3('Loading Libraries', JR_boxString('InputRobotFactory'), 'loadLibraries')
        j_iterator => j_collection%jm_iterator_0()
        do while (j_iterator%jm_hasNext_0())
            call InputRobotFactory_jm_loadLibrary_1(InputRobotInterface_jcast(j_iterator%jm_next_0()))
        end do
  end subroutine

  recursive subroutine InputRobotFactory_jm_loadLibrary_1(j_inputRobotInterface)
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    class(LogUtil), pointer :: j_logUtil
    class(SecuredNativeLibraryInterface), pointer :: j_securedNativeLibraryInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        if (InterfaceUtil_jm_isImplemented_2('SecuredNativeLibraryInterface', j_inputRobotInterface)) then
            call j_logUtil%jm_putF_3(('Loading Library: ' // j_inputRobotInterface%jm_getName_0()), JR_boxString('InputRobotFactory'), 'loadLibraries')
            j_securedNativeLibraryInterface => SecuredNativeLibraryInterface_jcast(j_inputRobotInterface)
            call j_securedNativeLibraryInterface%jm_load_0()
        end if
  end subroutine

  recursive subroutine InputRobotFactory_jm_unloadLibraries_0(this)
    class(InputRobotFactory), target :: this
    class(JObject), pointer :: j_set
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    type(JRef), allocatable :: j_inputRobotArray(:)
    integer(4) :: j_size
    class(SecuredNativeLibraryInterface), pointer :: j_securedNativeLibraryInterface
    integer(4) :: j_index
    class(ABHashtable), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Unloading Libraries', this, 'unloadLibraries')
        jtemp6 => this%jm_get_0()
        j_set => jtemp6%jm_keySet_0()
        continue
        j_inputRobotArray = j_set%jm_toArray_0()
        j_size = size(j_inputRobotArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_inputRobotInterface => this%jm_get_1(JR_toString(j_inputRobotArray((j_index) + 1)%v))
            if (InterfaceUtil_jm_isImplemented_2('SecuredNativeLibraryInterface', j_inputRobotInterface)) then
                call this%f_logUtil%jm_putF_3(('Unloading Library: ' // j_inputRobotInterface%jm_getName_0()), this, 'unloadLibraries')
                j_securedNativeLibraryInterface => SecuredNativeLibraryInterface_jcast(j_inputRobotInterface)
                call j_securedNativeLibraryInterface%jm_unload_0()
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function InputRobotFactory_jm_get_0(this) result(jresult)
    class(InputRobotFactory), target :: this
    class(ABHashtable), pointer :: jresult
        jresult => this%f_hashtable
        return
  end function

  recursive function InputRobotFactory_jm_get_1(this, j_name) result(jresult)
    class(InputRobotFactory), target :: this
    character(len=*), intent(in) :: j_name
    class(InputRobotInterface), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Getting Robot: ' // j_name), this, 'getRobots')
        jresult => InputRobotInterface_jcast(this%f_hashtable%jm_get_1(JR_boxString(j_name)))
        return
  end function
end module InputRobotFactory_m

