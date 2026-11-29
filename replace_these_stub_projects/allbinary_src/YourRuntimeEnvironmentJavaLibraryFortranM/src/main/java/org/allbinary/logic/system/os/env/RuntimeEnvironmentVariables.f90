! Generated Code Do Not Modify
! package org.allbinary.logic.system.os.env
module RuntimeEnvironmentVariables_m
  use JR_m
  use BufferedReader_m
  use InputStreamReader_m
  use Properties_m
  use LogUtil_m
  use GenericOperatingSystem_m
  use OperatingSystemFactory_m
  use OperatingSystems_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use System_m
  use Runtime_m
  use Process_m
  use Runtime_m
  implicit none

  type, extends(JObject) :: RuntimeEnvironmentVariables
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getTest1_0 => RuntimeEnvironmentVariables_jm_getTest1_0
    procedure :: jm_getVariable_1 => RuntimeEnvironmentVariables_jm_getVariable_1
    procedure :: jm_get_0 => RuntimeEnvironmentVariables_jm_get_0
    procedure :: jm_getTempDir_0 => RuntimeEnvironmentVariables_jm_getTempDir_0
    procedure :: jm_getLibraryPath_0 => RuntimeEnvironmentVariables_jm_getLibraryPath_0
    procedure :: jm_getClassPath_0 => RuntimeEnvironmentVariables_jm_getClassPath_0
    procedure :: jm_updateLibraryPath_1 => RuntimeEnvironmentVariables_jm_updateLibraryPath_1
    procedure :: jm_getUserHome_0 => RuntimeEnvironmentVariables_jm_getUserHome_0
    procedure :: jm_getUserDir_0 => RuntimeEnvironmentVariables_jm_getUserDir_0
    procedure :: jm_set_0 => RuntimeEnvironmentVariables_jm_set_0
    procedure :: jm_setVariable_2 => RuntimeEnvironmentVariables_jm_setVariable_2
  end type


contains

  function RuntimeEnvironmentVariables_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RuntimeEnvironmentVariables), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RuntimeEnvironmentVariables)
      jresult => object
    end select
  end function

  recursive function RuntimeEnvironmentVariables_jnew_0() result(this)
    class(RuntimeEnvironmentVariables), pointer :: this
    allocate(this)
    this%jclass = 'RuntimeEnvironmentVariables'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function RuntimeEnvironmentVariables_jm_getTest1_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
        jresult = System_jm_getProperty_1('java.java.home')
        return
  end function

  recursive function RuntimeEnvironmentVariables_jm_getVariable_1(this, j_var) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=*), intent(in) :: j_var
    character(len=:), allocatable :: jresult
    class(Properties), pointer :: j_environmentVariables
        j_environmentVariables => this%jm_get_0()
        jresult = j_environmentVariables%jm_getProperty_1(j_var)
        return
  end function

  recursive function RuntimeEnvironmentVariables_jm_get_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    class(Properties), pointer :: jresult
    class(Process), pointer :: j_process
    class(Properties), pointer :: j_environmentVariables
    class(GenericOperatingSystem), pointer :: j_operatingSystemInterface
    character(len=:), allocatable :: j_osName
    character(len=:), allocatable :: j_linuxCommand
    character(len=:), allocatable :: j_windowsCommand
    character(len=:), allocatable :: j_solarisCommand
    class(OperatingSystems), pointer :: j_operatingSystems
    class(InputStreamReader), pointer :: j_processInputStreamReader
    class(BufferedReader), pointer :: j_bufferedReader
    character(len=:), allocatable :: j_keyValuePair
    integer(4) :: j_index
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    class(OperatingSystemFactory), pointer :: jtemp1
    class(Runtime), pointer :: jtemp2
    class(Runtime), pointer :: jtemp3
    class(Runtime), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
            j_environmentVariables => Properties_jnew_0()
            jtemp1 => OperatingSystemFactory_jm_getInstance_0()
            j_operatingSystemInterface => jtemp1%jm_getOperatingSystemInstance_0()
            j_osName = j_operatingSystemInterface%jm_getName_0()
            j_linuxCommand = 'env'
            j_windowsCommand = 'cmd.exe /c set'
            j_solarisCommand = j_linuxCommand
            j_operatingSystems => OperatingSystems_jm_getInstance_0()
            if ((JR_compareTo(j_osName, j_operatingSystems%f_LINUX) == 0)) then
                jtemp4 => Runtime_jm_getRuntime_0()
                j_process => jtemp4%jm_exec_1(j_linuxCommand)
            else if ((JR_indexOf(j_osName, j_operatingSystems%f_WINDOWS) >= 0)) then
                jtemp3 => Runtime_jm_getRuntime_0()
                j_process => jtemp3%jm_exec_1(j_windowsCommand)
            else if ((JR_compareTo(j_osName, j_operatingSystems%f_SOLARIS) == 0)) then
                jtemp2 => Runtime_jm_getRuntime_0()
                j_process => jtemp2%jm_exec_1(j_solarisCommand)
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_processInputStreamReader => InputStreamReader_jnew_1(j_process%jm_getInputStream_0())
            j_bufferedReader => BufferedReader_jnew_1(j_processInputStreamReader)
            continue
            do while (associated((j_keyValuePair = j_bufferedReader%jm_readLine_0())))
                j_index = JR_indexOf(j_keyValuePair, iachar('='))
                j_key = JR_substring(j_keyValuePair, 0, j_index)
                j_value = JR_substring(j_keyValuePair, (j_index + 1))
                jdiscardRef => j_environmentVariables%jm_put_2(j_key, j_value)
            end do
            jresult => j_environmentVariables
            return
  end function

  recursive function RuntimeEnvironmentVariables_jm_getTempDir_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = System_jm_getProperty_1('java.io.tmpdir')
            return
  end function

  recursive function RuntimeEnvironmentVariables_jm_getLibraryPath_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = System_jm_getProperty_1('java.library.path')
            return
  end function

  recursive function RuntimeEnvironmentVariables_jm_getClassPath_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = System_jm_getProperty_1('java.class.path')
            return
  end function

  recursive subroutine RuntimeEnvironmentVariables_jm_updateLibraryPath_1(this, j_libPath)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=*), intent(in) :: j_libPath
    character(len=:), allocatable :: j_existingPath
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_existingPath = this%jm_getLibraryPath_0()
            call System_jm_setProperty_2('java.library.path', ((j_libPath // ':') // j_existingPath))
  end subroutine

  recursive function RuntimeEnvironmentVariables_jm_getUserHome_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = System_jm_getProperty_1('user.home')
            return
  end function

  recursive function RuntimeEnvironmentVariables_jm_getUserDir_0(this) result(jresult)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = System_jm_getProperty_1('user.dir')
            return
  end function

  recursive subroutine RuntimeEnvironmentVariables_jm_set_0(this)
    class(RuntimeEnvironmentVariables), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
  end subroutine

  recursive subroutine RuntimeEnvironmentVariables_jm_setVariable_2(this, j_var, j_val)
    class(RuntimeEnvironmentVariables), target :: this
    character(len=*), intent(in) :: j_var
    character(len=*), intent(in) :: j_val
    class(Process), pointer :: j_process
    class(GenericOperatingSystem), pointer :: j_operatingSystemInterface
    class(OperatingSystems), pointer :: j_operatingSystems
    character(len=:), allocatable :: j_osName
    character(len=:), allocatable :: j_windowsCommand
    class(OperatingSystemFactory), pointer :: jtemp13
    class(Runtime), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
            jtemp13 => OperatingSystemFactory_jm_getInstance_0()
            j_operatingSystemInterface => jtemp13%jm_getOperatingSystemInstance_0()
            j_operatingSystems => OperatingSystems_jm_getInstance_0()
            j_osName = j_operatingSystemInterface%jm_getName_0()
            j_windowsCommand = ((('cmd.exe /c set' // j_var) // '=') // j_val)
            if ((JR_compareTo(j_osName, j_operatingSystems%f_LINUX) == 0)) then
                error stop JR_toString(JR_newJObject('Exception'))
            else if ((JR_indexOf(j_osName, j_operatingSystems%f_WINDOWS) >= 0)) then
                jtemp14 => Runtime_jm_getRuntime_0()
                j_process => jtemp14%jm_exec_1(j_windowsCommand)
            else if ((JR_compareTo(j_osName, j_operatingSystems%f_SOLARIS) == 0)) then
                error stop JR_toString(JR_newJObject('Exception'))
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end subroutine
end module RuntimeEnvironmentVariables_m

