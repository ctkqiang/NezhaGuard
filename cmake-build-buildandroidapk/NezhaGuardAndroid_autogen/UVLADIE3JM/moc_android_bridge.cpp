/****************************************************************************
** Meta object code from reading C++ file 'android_bridge.h'
**
** Created by: The Qt Meta Object Compiler version 68 (Qt 6.5.3)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../android/src/android_bridge.h"
#include <QtCore/qmetatype.h>

#if __has_include(<QtCore/qtmochelpers.h>)
#include <QtCore/qtmochelpers.h>
#else
QT_BEGIN_MOC_NAMESPACE
#endif


#include <memory>

#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'android_bridge.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 68
#error "This file was generated using the moc from 6.5.3. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {

#ifdef QT_MOC_HAS_STRINGDATA
struct qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS_t {};
static constexpr auto qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS = QtMocHelpers::stringData(
    "Nezha::Android::AndroidBridge",
    "statsChanged",
    "",
    "scanningChanged",
    "logEntriesChanged",
    "alertEntriesChanged",
    "honeypotEntriesChanged",
    "networkStatsChanged",
    "scanComplete",
    "sbom",
    "webshell",
    "shellcode",
    "total",
    "newAlert",
    "severity",
    "message",
    "source",
    "toastMessage",
    "startMonitoring",
    "stopMonitoring",
    "restartMonitoring",
    "runSbomScan",
    "path",
    "runWebshellScan",
    "runShellcodeScan",
    "runFullScan",
    "runTool",
    "toolName",
    "args",
    "setSetting",
    "key",
    "value",
    "getSetting",
    "defaultValue",
    "refreshNetworkInfo",
    "totalLogs",
    "totalAlerts",
    "totalThreats",
    "runningServices",
    "torBlocked",
    "engineCount",
    "deviceName",
    "appVersion",
    "deviceIp",
    "isScanning",
    "logEntries",
    "alertEntries",
    "honeypotEntries",
    "networkStats"
);
#else  // !QT_MOC_HAS_STRING_DATA
struct qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS_t {
    uint offsetsAndSizes[98];
    char stringdata0[30];
    char stringdata1[13];
    char stringdata2[1];
    char stringdata3[16];
    char stringdata4[18];
    char stringdata5[20];
    char stringdata6[23];
    char stringdata7[20];
    char stringdata8[13];
    char stringdata9[5];
    char stringdata10[9];
    char stringdata11[10];
    char stringdata12[6];
    char stringdata13[9];
    char stringdata14[9];
    char stringdata15[8];
    char stringdata16[7];
    char stringdata17[13];
    char stringdata18[16];
    char stringdata19[15];
    char stringdata20[18];
    char stringdata21[12];
    char stringdata22[5];
    char stringdata23[16];
    char stringdata24[17];
    char stringdata25[12];
    char stringdata26[8];
    char stringdata27[9];
    char stringdata28[5];
    char stringdata29[11];
    char stringdata30[4];
    char stringdata31[6];
    char stringdata32[11];
    char stringdata33[13];
    char stringdata34[19];
    char stringdata35[10];
    char stringdata36[12];
    char stringdata37[13];
    char stringdata38[16];
    char stringdata39[11];
    char stringdata40[12];
    char stringdata41[11];
    char stringdata42[11];
    char stringdata43[9];
    char stringdata44[11];
    char stringdata45[11];
    char stringdata46[13];
    char stringdata47[16];
    char stringdata48[13];
};
#define QT_MOC_LITERAL(ofs, len) \
    uint(sizeof(qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS_t::offsetsAndSizes) + ofs), len 
Q_CONSTINIT static const qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS_t qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS = {
    {
        QT_MOC_LITERAL(0, 29),  // "Nezha::Android::AndroidBridge"
        QT_MOC_LITERAL(30, 12),  // "statsChanged"
        QT_MOC_LITERAL(43, 0),  // ""
        QT_MOC_LITERAL(44, 15),  // "scanningChanged"
        QT_MOC_LITERAL(60, 17),  // "logEntriesChanged"
        QT_MOC_LITERAL(78, 19),  // "alertEntriesChanged"
        QT_MOC_LITERAL(98, 22),  // "honeypotEntriesChanged"
        QT_MOC_LITERAL(121, 19),  // "networkStatsChanged"
        QT_MOC_LITERAL(141, 12),  // "scanComplete"
        QT_MOC_LITERAL(154, 4),  // "sbom"
        QT_MOC_LITERAL(159, 8),  // "webshell"
        QT_MOC_LITERAL(168, 9),  // "shellcode"
        QT_MOC_LITERAL(178, 5),  // "total"
        QT_MOC_LITERAL(184, 8),  // "newAlert"
        QT_MOC_LITERAL(193, 8),  // "severity"
        QT_MOC_LITERAL(202, 7),  // "message"
        QT_MOC_LITERAL(210, 6),  // "source"
        QT_MOC_LITERAL(217, 12),  // "toastMessage"
        QT_MOC_LITERAL(230, 15),  // "startMonitoring"
        QT_MOC_LITERAL(246, 14),  // "stopMonitoring"
        QT_MOC_LITERAL(261, 17),  // "restartMonitoring"
        QT_MOC_LITERAL(279, 11),  // "runSbomScan"
        QT_MOC_LITERAL(291, 4),  // "path"
        QT_MOC_LITERAL(296, 15),  // "runWebshellScan"
        QT_MOC_LITERAL(312, 16),  // "runShellcodeScan"
        QT_MOC_LITERAL(329, 11),  // "runFullScan"
        QT_MOC_LITERAL(341, 7),  // "runTool"
        QT_MOC_LITERAL(349, 8),  // "toolName"
        QT_MOC_LITERAL(358, 4),  // "args"
        QT_MOC_LITERAL(363, 10),  // "setSetting"
        QT_MOC_LITERAL(374, 3),  // "key"
        QT_MOC_LITERAL(378, 5),  // "value"
        QT_MOC_LITERAL(384, 10),  // "getSetting"
        QT_MOC_LITERAL(395, 12),  // "defaultValue"
        QT_MOC_LITERAL(408, 18),  // "refreshNetworkInfo"
        QT_MOC_LITERAL(427, 9),  // "totalLogs"
        QT_MOC_LITERAL(437, 11),  // "totalAlerts"
        QT_MOC_LITERAL(449, 12),  // "totalThreats"
        QT_MOC_LITERAL(462, 15),  // "runningServices"
        QT_MOC_LITERAL(478, 10),  // "torBlocked"
        QT_MOC_LITERAL(489, 11),  // "engineCount"
        QT_MOC_LITERAL(501, 10),  // "deviceName"
        QT_MOC_LITERAL(512, 10),  // "appVersion"
        QT_MOC_LITERAL(523, 8),  // "deviceIp"
        QT_MOC_LITERAL(532, 10),  // "isScanning"
        QT_MOC_LITERAL(543, 10),  // "logEntries"
        QT_MOC_LITERAL(554, 12),  // "alertEntries"
        QT_MOC_LITERAL(567, 15),  // "honeypotEntries"
        QT_MOC_LITERAL(583, 12)   // "networkStats"
    },
    "Nezha::Android::AndroidBridge",
    "statsChanged",
    "",
    "scanningChanged",
    "logEntriesChanged",
    "alertEntriesChanged",
    "honeypotEntriesChanged",
    "networkStatsChanged",
    "scanComplete",
    "sbom",
    "webshell",
    "shellcode",
    "total",
    "newAlert",
    "severity",
    "message",
    "source",
    "toastMessage",
    "startMonitoring",
    "stopMonitoring",
    "restartMonitoring",
    "runSbomScan",
    "path",
    "runWebshellScan",
    "runShellcodeScan",
    "runFullScan",
    "runTool",
    "toolName",
    "args",
    "setSetting",
    "key",
    "value",
    "getSetting",
    "defaultValue",
    "refreshNetworkInfo",
    "totalLogs",
    "totalAlerts",
    "totalThreats",
    "runningServices",
    "torBlocked",
    "engineCount",
    "deviceName",
    "appVersion",
    "deviceIp",
    "isScanning",
    "logEntries",
    "alertEntries",
    "honeypotEntries",
    "networkStats"
};
#undef QT_MOC_LITERAL
#endif // !QT_MOC_HAS_STRING_DATA
} // unnamed namespace

Q_CONSTINIT static const uint qt_meta_data_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS[] = {

 // content:
      11,       // revision
       0,       // classname
       0,    0, // classinfo
      22,   14, // methods
      14,  208, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
       9,       // signalCount

 // signals: name, argc, parameters, tag, flags, initial metatype offsets
       1,    0,  146,    2, 0x06,   15 /* Public */,
       3,    0,  147,    2, 0x06,   16 /* Public */,
       4,    0,  148,    2, 0x06,   17 /* Public */,
       5,    0,  149,    2, 0x06,   18 /* Public */,
       6,    0,  150,    2, 0x06,   19 /* Public */,
       7,    0,  151,    2, 0x06,   20 /* Public */,
       8,    4,  152,    2, 0x06,   21 /* Public */,
      13,    3,  161,    2, 0x06,   26 /* Public */,
      17,    1,  168,    2, 0x06,   30 /* Public */,

 // slots: name, argc, parameters, tag, flags, initial metatype offsets
      18,    0,  171,    2, 0x0a,   32 /* Public */,
      19,    0,  172,    2, 0x0a,   33 /* Public */,
      20,    0,  173,    2, 0x0a,   34 /* Public */,
      21,    1,  174,    2, 0x0a,   35 /* Public */,
      23,    1,  177,    2, 0x0a,   37 /* Public */,
      24,    1,  180,    2, 0x0a,   39 /* Public */,
      25,    1,  183,    2, 0x0a,   41 /* Public */,
      26,    2,  186,    2, 0x0a,   43 /* Public */,
      26,    1,  191,    2, 0x2a,   46 /* Public | MethodCloned */,
      29,    2,  194,    2, 0x0a,   48 /* Public */,
      32,    2,  199,    2, 0x10a,   51 /* Public | MethodIsConst  */,
      32,    1,  204,    2, 0x12a,   54 /* Public | MethodCloned | MethodIsConst  */,
      34,    0,  207,    2, 0x0a,   56 /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int,    9,   10,   11,   12,
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString,   14,   15,   16,
    QMetaType::Void, QMetaType::QString,   15,

 // slots: parameters
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   22,
    QMetaType::Void, QMetaType::QString,   22,
    QMetaType::Void, QMetaType::QString,   22,
    QMetaType::Void, QMetaType::QString,   22,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   27,   28,
    QMetaType::Void, QMetaType::QString,   27,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   30,   31,
    QMetaType::QString, QMetaType::QString, QMetaType::QString,   30,   33,
    QMetaType::QString, QMetaType::QString,   30,
    QMetaType::Void,

 // properties: name, type, flags
      35, QMetaType::Int, 0x00015001, uint(0), 0,
      36, QMetaType::Int, 0x00015001, uint(0), 0,
      37, QMetaType::Int, 0x00015001, uint(0), 0,
      38, QMetaType::Int, 0x00015001, uint(0), 0,
      39, QMetaType::Int, 0x00015001, uint(0), 0,
      40, QMetaType::Int, 0x00015001, uint(0), 0,
      41, QMetaType::QString, 0x00015401, uint(-1), 0,
      42, QMetaType::QString, 0x00015401, uint(-1), 0,
      43, QMetaType::QString, 0x00015001, uint(0), 0,
      44, QMetaType::Bool, 0x00015001, uint(1), 0,
      45, QMetaType::QVariantList, 0x00015001, uint(2), 0,
      46, QMetaType::QVariantList, 0x00015001, uint(3), 0,
      47, QMetaType::QVariantList, 0x00015001, uint(4), 0,
      48, QMetaType::QVariantList, 0x00015001, uint(5), 0,

       0        // eod
};

Q_CONSTINIT const QMetaObject Nezha::Android::AndroidBridge::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS.offsetsAndSizes,
    qt_meta_data_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS,
    qt_static_metacall,
    nullptr,
    qt_incomplete_metaTypeArray<qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS_t,
        // property 'totalLogs'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'totalAlerts'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'totalThreats'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'runningServices'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'torBlocked'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'engineCount'
        QtPrivate::TypeAndForceComplete<int, std::true_type>,
        // property 'deviceName'
        QtPrivate::TypeAndForceComplete<QString, std::true_type>,
        // property 'appVersion'
        QtPrivate::TypeAndForceComplete<QString, std::true_type>,
        // property 'deviceIp'
        QtPrivate::TypeAndForceComplete<QString, std::true_type>,
        // property 'isScanning'
        QtPrivate::TypeAndForceComplete<bool, std::true_type>,
        // property 'logEntries'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'alertEntries'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'honeypotEntries'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // property 'networkStats'
        QtPrivate::TypeAndForceComplete<QVariantList, std::true_type>,
        // Q_OBJECT / Q_GADGET
        QtPrivate::TypeAndForceComplete<AndroidBridge, std::true_type>,
        // method 'statsChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'scanningChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'logEntriesChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'alertEntriesChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'honeypotEntriesChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'networkStatsChanged'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'scanComplete'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        QtPrivate::TypeAndForceComplete<int, std::false_type>,
        // method 'newAlert'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'toastMessage'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'startMonitoring'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'stopMonitoring'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'restartMonitoring'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        // method 'runSbomScan'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'runWebshellScan'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'runShellcodeScan'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'runFullScan'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'runTool'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'runTool'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'setSetting'
        QtPrivate::TypeAndForceComplete<void, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'getSetting'
        QtPrivate::TypeAndForceComplete<QString, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'getSetting'
        QtPrivate::TypeAndForceComplete<QString, std::false_type>,
        QtPrivate::TypeAndForceComplete<const QString &, std::false_type>,
        // method 'refreshNetworkInfo'
        QtPrivate::TypeAndForceComplete<void, std::false_type>
    >,
    nullptr
} };

void Nezha::Android::AndroidBridge::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<AndroidBridge *>(_o);
        (void)_t;
        switch (_id) {
        case 0: _t->statsChanged(); break;
        case 1: _t->scanningChanged(); break;
        case 2: _t->logEntriesChanged(); break;
        case 3: _t->alertEntriesChanged(); break;
        case 4: _t->honeypotEntriesChanged(); break;
        case 5: _t->networkStatsChanged(); break;
        case 6: _t->scanComplete((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[3])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[4]))); break;
        case 7: _t->newAlert((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[3]))); break;
        case 8: _t->toastMessage((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 9: _t->startMonitoring(); break;
        case 10: _t->stopMonitoring(); break;
        case 11: _t->restartMonitoring(); break;
        case 12: _t->runSbomScan((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 13: _t->runWebshellScan((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 14: _t->runShellcodeScan((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 15: _t->runFullScan((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 16: _t->runTool((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 17: _t->runTool((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 18: _t->setSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 19: { QString _r = _t->getSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< QString*>(_a[0]) = std::move(_r); }  break;
        case 20: { QString _r = _t->getSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QString*>(_a[0]) = std::move(_r); }  break;
        case 21: _t->refreshNetworkInfo(); break;
        default: ;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::statsChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::scanningChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::logEntriesChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::alertEntriesChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::honeypotEntriesChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)();
            if (_t _q_method = &AndroidBridge::networkStatsChanged; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)(int , int , int , int );
            if (_t _q_method = &AndroidBridge::scanComplete; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)(const QString & , const QString & , const QString & );
            if (_t _q_method = &AndroidBridge::newAlert; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (AndroidBridge::*)(const QString & );
            if (_t _q_method = &AndroidBridge::toastMessage; *reinterpret_cast<_t *>(_a[1]) == _q_method) {
                *result = 8;
                return;
            }
        }
    }else if (_c == QMetaObject::ReadProperty) {
        auto *_t = static_cast<AndroidBridge *>(_o);
        (void)_t;
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast< int*>(_v) = _t->totalLogs(); break;
        case 1: *reinterpret_cast< int*>(_v) = _t->totalAlerts(); break;
        case 2: *reinterpret_cast< int*>(_v) = _t->totalThreats(); break;
        case 3: *reinterpret_cast< int*>(_v) = _t->runningServices(); break;
        case 4: *reinterpret_cast< int*>(_v) = _t->torBlocked(); break;
        case 5: *reinterpret_cast< int*>(_v) = _t->engineCount(); break;
        case 6: *reinterpret_cast< QString*>(_v) = _t->deviceName(); break;
        case 7: *reinterpret_cast< QString*>(_v) = _t->appVersion(); break;
        case 8: *reinterpret_cast< QString*>(_v) = _t->deviceIp(); break;
        case 9: *reinterpret_cast< bool*>(_v) = _t->isScanning(); break;
        case 10: *reinterpret_cast< QVariantList*>(_v) = _t->logEntries(); break;
        case 11: *reinterpret_cast< QVariantList*>(_v) = _t->alertEntries(); break;
        case 12: *reinterpret_cast< QVariantList*>(_v) = _t->honeypotEntries(); break;
        case 13: *reinterpret_cast< QVariantList*>(_v) = _t->networkStats(); break;
        default: break;
        }
    } else if (_c == QMetaObject::WriteProperty) {
    } else if (_c == QMetaObject::ResetProperty) {
    } else if (_c == QMetaObject::BindableProperty) {
    }
}

const QMetaObject *Nezha::Android::AndroidBridge::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Nezha::Android::AndroidBridge::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_CLASSNezhaSCOPEAndroidSCOPEAndroidBridgeENDCLASS.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Nezha::Android::AndroidBridge::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 22)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 22;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 22)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 22;
    }else if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 14;
    }
    return _id;
}

// SIGNAL 0
void Nezha::Android::AndroidBridge::statsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void Nezha::Android::AndroidBridge::scanningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void Nezha::Android::AndroidBridge::logEntriesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void Nezha::Android::AndroidBridge::alertEntriesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void Nezha::Android::AndroidBridge::honeypotEntriesChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void Nezha::Android::AndroidBridge::networkStatsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void Nezha::Android::AndroidBridge::scanComplete(int _t1, int _t2, int _t3, int _t4)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void Nezha::Android::AndroidBridge::newAlert(const QString & _t1, const QString & _t2, const QString & _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void Nezha::Android::AndroidBridge::toastMessage(const QString & _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}
QT_WARNING_POP
