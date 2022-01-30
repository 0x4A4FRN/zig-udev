const std = @import("std");

pub const Error = error{
    Generic,
};

pub const Udev = opaque {
    extern fn udev_new() ?*Udev;
    pub fn new() Error!*Udev {
        return udev_new() orelse error.Generic;
    }

    extern fn udev_ref(*Udev) *Udev;
    pub const ref = udev_ref;

    extern fn udev_unref(*Udev) ?*Udev;
    pub const unref = udev_unref;

    extern fn udev_get_userdata(*Udev) ?*anyopaque;
    pub const getUserData = udev_get_userdata;

    extern fn udev_set_userdata(*Udev, ?*anyopaque) void;
    pub const setUserData = udev_set_userdata;
};

pub const ListEntry = opaque {
    extern fn udev_list_entry_get_next(*ListEntry) ?*ListEntry;
    pub const getNext = udev_list_entry_get_next;

    extern fn udev_list_entry_get_by_name(*ListEntry) ?*ListEntry;
    pub const getByName = udev_list_entry_get_by_name;

    extern fn udev_list_entry_get_name(*ListEntry) [*:0]const u8;
    pub fn getName(self: *ListEntry) [:0]const u8 {
        const name = udev_list_entry_get_name(self);
        return std.mem.span(name);
    }

    extern fn udev_list_entry_get_value(*ListEntry) [*:0]const u8;
    pub fn getValue(self: *ListEntry) [:0]const u8 {
        const value = udev_list_entry_get_value(self);
        return std.mem.span(value);
    }
};

pub const Device = opaque {
    extern fn udev_device_new_from_syspath(*Udev, [*:0]const u8) ?*Device;
    pub fn newFromSyspath(udev: *Udev, syspath: [:0]const u8) Error!*Device {
        return udev_device_new_from_syspath(udev, syspath.ptr) orelse {
            return error.Generic;
        };
    }

    extern fn udev_device_new_from_devnum(*Udev, u8, c_ulong) ?*Device;
    pub fn newFromDevnum(udev: *Udev, kind: u8, devnum: c_ulong) Error!*Device {
        return udev_device_new_from_devnum(udev, kind, devnum) orelse {
            return error.Generic;
        };
    }

    extern fn udev_device_new_from_subsystem_sysname(
        *Udev,
        [*:0]const u8,
        [*:0]const u8,
    ) ?*Device;
    pub fn newFromSubsystemSysname(
        udev: *Udev,
        subsystem: [:0]const u8,
        sysname: [:0]const u8,
    ) Error!*Device {
        return udev_device_new_from_subsystem_sysname(
            udev,
            subsystem,
            sysname,
        ) orelse error.Generic;
    }

    extern fn udev_device_new_from_device_id(*Udev, [*:0]const u8) ?*Device;
    pub fn newFromDeviceId(udev: *Udev, id: [:0]const u8) Error!*Device {
        return udev_device_new_from_device_id(udev, id) orelse error.Generic;
    }

    extern fn udev_device_new_from_environment(*Udev) ?*Device;
    pub fn newFromEnvironment(udev: *Udev) Error!*Device {
        return udev_device_new_from_environment(udev) orelse error.Generic;
    }

    extern fn udev_device_ref(*Device) *Device;
    pub const ref = udev_device_ref;

    extern fn udev_device_unref(*Device) ?*Device;
    pub const unref = udev_device_unref;

    extern fn udev_device_get_udev(*Device) *Udev;
    pub const getUdev = udev_device_get_udev;

    extern fn udev_device_get_parent(*Device) ?*Device;
    pub fn getParent(self: *Device) Error!*Device {
        return udev_device_get_parent(self) orelse error.Generic;
    }

    extern fn udev_device_get_parent_with_subsystem_devtype(
        *Device,
        [*:0]const u8,
        [*:0]const u8,
    ) ?*Device;
    pub fn getParentWithSubsystemDevtype(
        self: *Device,
        subsystem: [:0]const u8,
        devtype: [:0]const u8,
    ) Error!*Device {
        return udev_device_get_parent_with_subsystem_devtype(
            self,
            subsystem,
            devtype,
        ) orelse error.Generic;
    }

    extern fn udev_device_get_devpath(*Device) ?[*:0]const u8;
    pub fn getDevPath(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_devpath(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_subsystem(*Device) ?[*:0]const u8;
    pub fn getDevSubsystem(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_subsystem(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_devtype(*Device) ?[*:0]const u8;
    pub fn getDevType(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_devtype(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_syspath(*Device) ?[*:0]const u8;
    pub fn getSyspath(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_syspath(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_sysname(*Device) ?[*:0]const u8;
    pub fn getSysname(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_sysname(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_sysnum(*Device) ?[*:0]const u8;
    pub fn getSysnum(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_sysnum(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_devnode(*Device) ?[*:0]const u8;
    pub fn getDevNode(self: *Device) Error![:0]const u8 {
        const str = udev_device_get_devnode(self) orelse return error.Generic;
        return std.mem.span(str);
    }

    extern fn udev_device_get_is_initialized(*Device) c_int;
    pub fn getIsInitialized(self: *Device) Error!bool {
        const ret = udev_device_get_is_initialized(self);
        if (ret < 0) return error.Generic;
        return ret == 1;
    }

    extern fn udev_device_get_devlinks_list_entry(*Device) ?*ListEntry;
    pub const getDevlinks = udev_device_get_devlinks_list_entry;

    extern fn udev_device_get_properties_list_entry(*Device) ?*ListEntry;
    pub const getProperties = udev_device_get_properties_list_entry;

    extern fn udev_device_get_tags_list_entry(*Device) ?*ListEntry;
    pub const getTags = udev_device_get_tags_list_entry;

    extern fn udev_device_get_current_tags_list_entry(*Device) ?*ListEntry;
    pub const getCurrentTags = udev_device_get_current_tags_list_entry;

    extern fn udev_device_get_sysattr_list_entry(*Device) ?*ListEntry;
    pub const getSysattr = udev_device_get_sysattr_list_entry;

    extern fn udev_device_get_property_value(
        *Device,
        [*:0]const u8,
    ) ?[*:0]const u8;
    pub fn getPropertyValue(
        self: *Device,
        key: [:0]const u8,
    ) Error![:0]const u8 {
        const value = udev_device_get_property_value(self, key.ptr) orelse {
            return error.Generic;
        };
        return std.mem.span(value);
    }

    extern fn udev_device_get_driver(*Device) ?[*:0]const u8;
    pub fn getDriver(self: *Device) Error![:0]const u8 {
        const driver = udev_device_get_driver(self) orelse {
            return error.Generic;
        };
        return std.mem.span(driver);
    }

    extern fn udev_device_get_devnum(*Device) c_ulong;
    pub fn getDevnum(self: *Device) Error!c_ulong {
        const devnum = udev_device_get_devnum(self);
        if (devnum == 0) return error.Generic;
        return devnum;
    }

    extern fn udev_device_get_action(*Device) ?[*:0]const u8;
    pub fn getAction(self: *Device) Error![:0]const u8 {
        const action = udev_device_get_action(self) orelse {
            return error.Generic;
        };
        return std.mem.span(action);
    }

    extern fn udev_device_get_seqnum(*Device) c_ulonglong;
    pub const getSeqnum = udev_device_get_seqnum;

    extern fn udev_device_get_usec_since_initialized(*Device) c_ulonglong;
    pub const getUsecSinceInitialized = udev_device_get_usec_since_initialized;

    extern fn udev_device_get_sysattr_value(
        *Device,
        [*:0]const u8,
    ) ?[*:0]const u8;
    pub fn getSysattrValue(
        self: *Device,
        sysattr: [:0]const u8,
    ) Error![:0]const u8 {
        const value = udev_device_get_sysattr_value(self, sysattr.ptr) orelse {
            return error.Generic;
        };
        return std.mem.span(value);
    }

    extern fn udev_device_set_sysattr_value(
        *Device,
        [*:0]const u8,
        [*:0]const u8,
    ) c_int;
    pub fn setSysattrValue(
        self: *Device,
        sysattr: [:0]const u8,
        value: [:0]const u8,
    ) Error!void {
        const ret = udev_device_set_sysattr_value(self, sysattr, value);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_device_has_tag(*Device, [*:0]const u8) c_int;
    pub fn hasTag(self: *Device, tag: [:0]const u8) Error!bool {
        const res = udev_device_has_tag(self, tag);
        if (res < 0) return error.Generic;
        return res > 0;
    }

    extern fn udev_device_has_current_tag(*Device, [*:0]const u8) c_int;
    pub fn hasCurrentTag(self: *Device, tag: [:0]const u8) Error!bool {
        const res = udev_device_has_current_tag(self, tag);
        if (res < 0) return error.Generic;
        return res > 0;
    }
};

pub const Monitor = opaque {
    extern fn udev_monitor_new_from_netlink(*Udev, [*:0]const u8) ?*Monitor;
    pub fn newFromNetlink(udev: *Udev, name: [:0]const u8) Error!*Monitor {
        return udev_monitor_new_from_netlink(udev, name.ptr) orelse {
            return error.Generic;
        };
    }

    extern fn udev_monitor_ref(*Monitor) *Monitor;
    pub const ref = udev_monitor_ref;

    extern fn udev_monitor_unref(*Monitor) ?*Monitor;
    pub const unref = udev_monitor_unref;

    extern fn udev_monitor_get_udev(*Monitor) *Udev;
    pub const getUdev = udev_monitor_get_udev;

    extern fn udev_monitor_enable_receiving(*Monitor) c_int;
    pub fn enableReceiving(self: *Monitor) Error!void {
        const ret = udev_monitor_enable_receiving(self);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_monitor_set_receive_buffer_size(*Monitor, c_int) c_int;
    pub fn setReceiveBufferSize(self: *Monitor, size: usize) Error!void {
        const ret = udev_monitor_set_receive_buffer_size(
            self,
            @intCast(c_int, size),
        );
        if (ret < 0) return error.Generic;
    }

    extern fn udev_monitor_get_fd(*Monitor) c_int;
    pub fn getFd(self: *Monitor) Error!std.os.fd_t {
        const ret = udev_monitor_get_fd(self);
        if (ret < 0) return error.Generic;
        return @intCast(std.os.fd_t, ret);
    }

    extern fn udev_monitor_receive_device(*Monitor) ?*Device;
    pub fn receiveDevice(self: *Monitor) Error!*Device {
        return udev_monitor_receive_device(self) orelse error.Generic;
    }

    extern fn udev_monitor_filter_add_match_subsystem_devtype(
        *Monitor,
        [*:0]const u8,
        ?[*:0]const u8,
    ) c_int;
    pub fn filterAddMatchSubsystemDevType(
        self: *Monitor,
        subsystem: [:0]const u8,
        devtype: ?[:0]const u8,
    ) Error!void {
        const ret = udev_monitor_filter_add_match_subsystem_devtype(
            self,
            subsystem.ptr,
            if (devtype) |dt| dt.ptr else null,
        );
        if (ret < 0) return error.Generic;
    }

    extern fn udev_monitor_filter_add_match_tag(*Monitor, [*:0]const u8) c_int;
    pub fn filterAddMatchTag(self: *Monitor, tag: [:0]const u8) Error!void {
        const ret = udev_monitor_filter_add_match_tag(self, tag.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_monitor_filter_update(*Monitor) c_int;
    pub fn filterUpdate(self: *Monitor) Error!void {
        const ret = udev_monitor_filter_update(self);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_monitor_filter_remove(*Monitor) c_int;
    pub fn filterRemove(self: *Monitor) Error!void {
        const ret = udev_monitor_filter_remove(self);
        if (ret < 0) return error.Generic;
    }
};

pub const Enumerate = opaque {
    extern fn udev_enumerate_new(*Udev) ?*Enumerate;
    pub fn new(udev: *Udev) Error!*Enumerate {
        return udev_enumerate_new(udev) orelse error.Generic;
    }

    extern fn udev_enumerate_ref(*Enumerate) *Enumerate;
    pub const ref = udev_enumerate_ref;

    extern fn udev_enumerate_unref(*Enumerate) ?*Enumerate;
    pub const unref = udev_enumerate_unref;

    extern fn udev_enumerate_get_udev(*Enumerate) *Udev;
    pub const getUdev = udev_enumerate_get_udev;

    extern fn udev_enumerate_add_match_subsystem(
        *Enumerate,
        [*:0]const u8,
    ) c_int;
    pub fn addMatchSubsystem(
        self: *Enumerate,
        subsystem: [:0]const u8,
    ) Error!void {
        const ret = udev_enumerate_add_match_subsystem(self, subsystem.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_nomatch_subsystem(
        *Enumerate,
        [*:0]const u8,
    ) c_int;
    pub fn addNoMatchSubsystem(
        self: *Enumerate,
        subsystem: [:0]const u8,
    ) Error!void {
        const ret = udev_enumerate_add_nomatch_subsystem(self, subsystem.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_sysattr(
        *Enumerate,
        [*:0]const u8,
        [*:0]const u8,
    ) c_int;
    pub fn addMatchSysattr(
        self: *Enumerate,
        sysattr: [:0]const u8,
        value: [:0]const u8,
    ) Error!void {
        const ret = udev_enumerate_add_match_sysattr(
            self,
            sysattr.ptr,
            value.ptr,
        );
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_nomatch_sysattr(
        *Enumerate,
        [*:0]const u8,
        [*:0]const u8,
    ) c_int;
    pub fn addNoMatchSysattr(
        self: *Enumerate,
        sysattr: [:0]const u8,
        value: [:0]const u8,
    ) Error!void {
        const ret = udev_enumerate_add_nomatch_sysattr(
            self,
            sysattr.ptr,
            value.ptr,
        );
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_property(
        *Enumerate,
        [*:0]const u8,
        [*:0]const u8,
    ) c_int;
    pub fn addMatchProperty(
        self: *Enumerate,
        property: [:0]const u8,
        value: [:0]const u8,
    ) Error!void {
        const ret = udev_enumerate_add_match_property(
            self,
            property.ptr,
            value.ptr,
        );
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_sysname(*Enumerate, [*:0]const u8) c_int;
    pub fn addMatchSysname(self: *Enumerate, sysname: [:0]const u8) Error!void {
        const ret = udev_enumerate_add_match_sysname(self, sysname.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_tag(*Enumerate, [*:0]const u8) c_int;
    pub fn addMatchTag(self: *Enumerate, tag: [:0]const u8) Error!void {
        const ret = udev_enumerate_add_match_tag(self, tag.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_parent(*Enumerate, *Device) c_int;
    pub fn addMatchParent(self: *Enumerate, parent: *Device) Error!void {
        const ret = udev_enumerate_add_match_parent(self, parent);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_is_initialized(*Enumerate) c_int;
    pub fn addMatchIsInitialized(self: *Enumerate) Error!void {
        const ret = udev_enumerate_add_match_is_initialized(self);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_add_match_syspath(*Enumerate, [*:0]const u8) c_int;
    pub fn addMatchSyspath(self: *Enumerate, syspath: [:0]const u8) Error!void {
        const ret = udev_enumerate_add_match_syspath(self, syspath.ptr);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_scan_devices(*Enumerate) c_int;
    pub fn scanDevices(self: *Enumerate) Error!void {
        const ret = udev_enumerate_scan_devices(self);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_scan_subsystems(*Enumerate) c_int;
    pub fn scanSubsystems(self: *Enumerate) Error!void {
        const ret = udev_enumerate_scan_subsystems(self);
        if (ret < 0) return error.Generic;
    }

    extern fn udev_enumerate_get_list_entry(*Enumerate) ?*ListEntry;
    pub const getListEntry = udev_enumerate_get_list_entry;
};

pub const Queue = opaque {
    extern fn udev_queue_new(*Udev) ?*Queue;
    pub fn new(udev: *Udev) Error!*Queue {
        return udev_queue_new(udev) orelse error.Generic;
    }

    extern fn udev_queue_ref(*Queue) *Queue;
    pub const ref = udev_queue_ref;

    extern fn udev_queue_unref(*Queue) ?*Queue;
    pub const unref = udev_queue_unref;

    extern fn udev_queue_get_udev(*Queue) *Udev;
    pub const getUdev = udev_queue_get_udev;

    extern fn udev_queue_get_udev_is_active(*Queue) c_int;
    pub const getUdevIsActive = udev_queue_get_udev_is_active;

    extern fn udev_queue_get_queue_is_empty(*Queue) c_int;
    pub const getQueueIsEmpty = udev_queue_get_queue_is_empty;

    extern fn udev_queue_get_fd(*Queue) c_int;
    pub fn getFd(self: *Queue) Error!std.os.fd_t {
        const ret = udev_queue_get_fd(self);
        if (ret < 0) return error.Generic;
        return @intCast(std.os.fd_t, ret);
    }

    extern fn udev_queue_flush(*Queue) c_int;
    pub const flush = udev_queue_flush;
};

pub const Hwdb = opaque {
    extern fn udev_hwdb_new(*Udev) ?*Hwdb;
    pub fn new(udev: *Udev) Error!*Hwdb {
        return udev_hwdb_new(udev) orelse error.Generic;
    }

    extern fn udev_hwdb_ref(*Hwdb) *Hwdb;
    pub const ref = udev_hwdb_ref;

    extern fn udev_hwdb_unref(*Hwdb) ?*Hwdb;
    pub const unref = udev_hwdb_unref;

    extern fn udev_hwdb_get_properties_list_entry(
        *Hwdb,
        [*:0]const u8,
        c_uint,
    ) ?*ListEntry;
    pub fn getProperties(
        self: *Hwdb,
        modalias: [:0]const u8,
        flags: c_uint,
    ) Error!*ListEntry {
        return udev_hwdb_get_properties_list_entry(
            self,
            modalias.ptr,
            flags,
        ) orelse error.Generic;
    }
};

extern fn udev_util_encode_string([*:0]const u8, [*:0]u8, usize) c_int;
pub fn encodeString(str: [:0]const u8, str_enc: [:0]u8, len: usize) c_int {
    return udev_util_encode_string(str.ptr, str_enc.ptr, len);
}
