# Echelon: how I solved the quiz (Question 1 to Question 34)

This is my walkthrough of the Echelon Android malware challenge. Everything here came from
the local files: `sample.apk`, the smali, the decrypted assets, the native library, and the
final RAT DEX. I did not use the quiz site to get answers.

I started by extracting the files from the sample with apktool:

```bash
apktool d sample.apk
```

The short version of the infection chain is:

```
sample.apk (Stage 1, org.roughalphalab5605)
  assets/mod_init.idx  -> AES-256-CBC -> operator config JSON -> PipeRunner.sFlag
  WebView bridge "core_6" -> app.base.MiniManager -> SlimMonitor / AsyncRunner
  assets/lib_setup.dat (EventProvider credentials) -> HTML loader page
  assets/io_setup.db   -> AES-256-CBC -> Stage-2 APK (dev.smartmetamini4723)
       |
       +-- PackageInstaller session (API 34: setRequireUserAction(2))
       +-- ProxyProcessor: startActivity("dev.smartmetamini4723", "vdc.xf.ml.I")
       +-- Application dev.smartmetamini4723.Ryk, lib/arm64-v8a/libbaseflutter16.so
       +-- io/util/Cgqc.exec -> native clh (anti-debug -> key check -> key derive -> decrypt)
       +-- assets/jh1 -> AES-256-CBC -> DEX (dex\n035\0), loaded by InMemoryDexClassLoader
             |
             +-- Stage-3 RAT vdc.xf.ml.*: hides from Recents, C2 108.165.184.125:8888
                 foreground service Fjm, 30 documented C2 commands, VNC 0x30
                 target package list: Fjm.m31p() (original DEX name θГpЙ)
```

The walkthrough runs from Question 1 to Question 34, one entry per question, in order.

## Quick answer table

| Question | Short question | Answer |
|---|---|---|
| Q1 | Malicious package name | `org.roughalphalab5605` |
| Q2 | Displayed application name | `Фото (24)` |
| Q3 | Main activity class | `base.data.PipeRunner` |
| Q4 | Asset holding operator JSON config | `mod_init.idx` |
| Q5 | Password for `mod_init.idx` | `vxZ1bJpCUVvEkaRJBVNlNpRe0_9-pOuf` |
| Q6 | Derived key for `mod_init.idx` (hex) | `52086992b7a53788f0c91a257425d727ebdae0825b3a4d79751e698114684c5b` |
| Q7 | Encryption algorithm | `AES-256-CBC` |
| Q8 | Java field holding operator config | `sFlag` |
| Q9 | WebView JS interface class | `MiniManager` |
| Q10 | Name of the JS interface | `core_6` |
| Q11 | 16-byte IV for `lib_setup.dat` | `9bcc8d9786aa0a6944aee7e13e2772d5` |
| Q12 | File containing encrypted Stage-2 APK | `io_setup.db` |
| Q13 | Derived key for `io_setup.db` (hex) | `ef3dbc23d318fe05aebb1ca8a6452560d9789e9ae50472809b27a7555be57ebd` |
| Q14 | Android API installing Stage-2 | `PackageInstaller` |
| Q15 | Flag skipping confirmation on API 34+ | `USER_ACTION_NOT_REQUIRED` |
| Q16 | Class reading `sFlag` and launching Stage-2 | `ProxyProcessor` |
| Q17 | Stage-2 package name | `dev.smartmetamini4723` |
| Q18 | Stage-2 entry Activity | `vdc.xf.ml.I` |
| Q19 | Stage-2 Application class | `dev.smartmetamini4723.Ryk` |
| Q20 | Native `.so` loaded in Stage-2 init | `libbaseflutter16.so` |
| Q21 | Encrypted payload opened by `AssetManager.open()` | `jh1` |
| Q22 | 16-byte validation key from `Cgqc` | `d46a1bd1bc59d994ba56c30651585352` |
| Q23 | Class loader for in-memory DEX | `InMemoryDexClassLoader` |
| Q24 | Native anti-debug function (last 2 bytes) | `1de0` |
| Q25 | Native AES-256 key derivation (last 2 bytes) | `2238` |
| Q26 | AES-256 key decrypting payload (hex) | `7438c4db57705f3d60c54d61091cfe4ad098cf1541eaf139d9502552b8064023` |
| Q27 | First 4 magic bytes of a DEX (hex) | `6465780a` |
| Q28 | API hiding the RAT from Recent Apps | `setExcludeFromRecents` |
| Q29 | C2 IP and port | `108.165.184.125:8888` |
| Q30 | C2 user token | `OBL_WwXP58c7fbfU0u0zMJ99VWhDSwirySTd` |
| Q31 | Foreground C2 service class | `vdc.xf.ml.Fjm` |
| Q32 | Documented C2 opcodes | `30` |
| Q33 | C2 command starting VNC (HEX) | `0x30` |
| Q34 | Target-app package list function (4 chars) | `m31p` |

---

## Question 1: What is the package name of the malicious application?

**Where to go:** `sample/AndroidManifest.xml`.

**What I found:** The `package` attribute of the root `<manifest>` tag gives the name:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android" ... package="org.roughalphalab5605" ...>
```

The same manifest requests `REQUEST_INSTALL_PACKAGES` and `INTERNET`.

**Answer:** `org.roughalphalab5605`

---

## Question 2: What application name is displayed when the malicious application is launched?

**Where to go:** `sample/res/values/strings.xml`.

**What I found:** The manifest sets `android:label="@string/app_name"`, and `strings.xml`
resolves it:

```xml
<string name="app_name">Фото (24)</string>
```

`Фото` is Russian for "Photo", so the app poses as a set of photos.

**Answer:** `Фото (24)`

---

## Question 3: What is the main activity class of the malicious application?

**Where to go:** `app.base.DefaultDelegate` in jadx-gui, and `sample/AndroidManifest.xml`.

**What I found:** `DefaultDelegate` imports `base.data.PipeRunner` and casts its
`Activity` to it:

```java
((PipeRunner) this.mA).attachFrame();
```

The manifest confirms it: `base.data.PipeRunner` is the activity with the
`android.intent.action.MAIN` and `android.intent.category.LAUNCHER` intent filter.

**Answer:** `base.data.PipeRunner`

---

## Question 4: What asset file contains the operator JSON configuration?

**Where to go:** `sample/assets/`.

**What I found:** The operator configuration is stored in `sample/assets/mod_init.idx`.
The file is encrypted, and Questions 5 to 8 cover how it is decrypted into JSON.

**Answer:** `mod_init.idx`

---

## Question 5: What password string is used to decrypt the operator configuration in mod_init.idx?

**Where to go:** `sample/smali/app/port/SlimMonitor.smali` and `sample/assets/mod_init.idx`.

**What I found:** The strings in Stage-1 smali are not written plainly. The author hides
them with a `charAt` index obfuscator: there is a junk `const-string v11` seed with the real
letters mixed into filler text, then a list of `const/16 v13, <index>` instructions
(sometimes followed by `add-int/lit8 v13, v13, <offset>`), each feeding `charAt(v13)` into
a `StringBuilder`, and finally `toString()`. I wrote a small script to replay those indices:

```python
import re
lines = open('SlimMonitor.smali', encoding='utf-8').read().splitlines()
i = 0
while i < len(lines):
    m = re.match(r'\s*const-string v11, "(.*)"', lines[i])
    if not m:
        i += 1
        continue
    s, j, ops = m.group(1), i + 1, []
    while j < len(lines):
        l = lines[j].strip()
        if 'toString()' in l:
            break
        if l.startswith('const/16 v13,'):
            val = l.split()[-1]
            val = int(val, 16) if '0x' in val else int(val)
            k = j + 1
            while k < len(lines) and lines[k].strip() == '':
                k += 1
            if k < len(lines) and lines[k].strip().startswith('add-int/lit8 v13, v13,'):
                add = lines[k].strip().split()[-1]
                val += int(add, 16) if '0x' in add else int(add)
                j = k
            ops.append(val)
        j += 1
    if ops:
        print(''.join(s[k] for k in ops if k < len(s)))
    i = j
```

Running it over `SlimMonitor` gave me the password, the salt text `f80de14d57f04af4`, and
the crypto names `SHA-256`, `UTF-8`, `AES`, `AES/CBC/PKCS5Padding`, `mod_init.idx`.

**Answer:** `vxZ1bJpCUVvEkaRJBVNlNpRe0_9-pOuf`

---

## Question 6: What is the derived key (in hexadecimal) used to decrypt mod_init.idx?

**Where to go:** The `MessageDigest.update()` calls in `sample/smali/app/port/SlimMonitor.smali`.

**What I found:** The salt text is hashed together with the password using SHA-256, but the
order matters: for the encryption key the salt goes in first and the password second. For
the IV the order is flipped and only the first 16 bytes are used. The salt is used as ASCII
hex text bytes, not converted to raw bytes, and there is no IV prepended to the file. That
gave clean JSON (68 keys) when I decrypted the whole asset:

```python
from Crypto.Cipher import AES
from Crypto.Hash import SHA256
import json
pw, salt = "vxZ1bJpCUVvEkaRJBVNlNpRe0_9-pOuf", "f80de14d57f04af4"
key = SHA256.new(salt.encode() + pw.encode()).digest()
iv  = SHA256.new(pw.encode() + salt.encode()).digest()[:16]
pt  = AES.new(key, AES.MODE_CBC, iv).decrypt(open('sample/assets/mod_init.idx', 'rb').read())
cfg = json.loads(pt[:-pt[-1]])
```

The IV came out as `006535da9e64c462fb28f22030c4c366`, and the key is the answer.

**Answer:** `52086992b7a53788f0c91a257425d727ebdae0825b3a4d79751e698114684c5b`

---

## Question 7: What encryption algorithm is used to decrypt the operator configuration?

**Where to go:** Still `sample/smali/app/port/SlimMonitor.smali`, at the `Cipher` calls.

**What I found:** It calls `Cipher.getInstance("AES/CBC/PKCS5Padding")`, then
`Cipher.init(0x2, v5, v6)` where `0x2` is `DECRYPT_MODE`, passing a
`SecretKeySpec(key, "AES")` built from the 32-byte SHA-256 digest and an
`IvParameterSpec(iv)`, then decrypts the whole `mod_init.idx` blob with `doFinal`.
SHA-256 is only the key derivation step, not the cipher.

**Answer:** `AES-256-CBC` (specifically `Cipher.getInstance("AES/CBC/PKCS5Padding")` with a 32-byte key)

---

## Question 8: What Java field stores the complete operator configuration loaded from mod_init.idx?

**Where to go:** Right after `Cipher.doFinal()` in `SlimMonitor.smali`, and then
`sample/smali/base/data/PipeRunner.smali`.

**What I found:** The decrypted bytes are turned into a UTF-8 `String`, wrapped in
`new org.json.JSONObject(...)`, and saved with
`iput-object v12, p0, Lbase/data/PipeRunner;->sFlag:Lorg/json/JSONObject;`.
`PipeRunner.smali:11` declares it `public`, and `PipeRunner` reads it back around line
1224. If decryption fails, an empty `JSONObject()` is stored instead.

**Answer:** `sFlag` (the field `base.data.PipeRunner.sFlag`)

---

## Question 9: What class is registered as the JavaScript interface in the WebView?

**Where to go:** `sample/smali/ext/bind/HyperHandler.smali`.

**What I found:** This class creates the `WebView`, turns JavaScript on, and calls
`WebView.addJavascriptInterface(new Lapp/base/MiniManager;, v5)`. The WebView itself is
kept in `base.data.PipeRunner.mDst`. Inside `app.base.MiniManager` there are six
`@android.webkit.JavascriptInterface` methods. For example `emitFrame()` calls
`lib.data.AsyncRunner.drainScope`, and `syncToken()` returns `sFlag.toString()`.
So the bridge hands the WebView access to the operator config and the payload loader.

**Answer:** `MiniManager` (the full class is `app.base.MiniManager`)

---

## Question 10: Under what name is the JavaScript interface exposed to the WebView?

**Where to go:** The second argument `v5` of `addJavascriptInterface` in
`HyperHandler.smali`, plus the decrypted HTML from `lib_setup.dat`.

**What I found:** `v5` is another `charAt`-obfuscated string. The junk seed is
`rcegi_story.provider_6dispeatcrher` and the indices `1, 14, 13, 32, 5, 21` pick out
`c o r e _ 6`. The decrypted HTML in `assets/lib_setup.dat` confirms it because the page
calls `core_6.syncToken()` and `core_6.flushHandle()`.

**Answer:** `core_6`

---

## Question 11: What is the 16-byte IV used to decrypt lib_setup.dat?

**Where to go:** `sample/smali/net/base/EventProvider.smali` and `sample/assets/lib_setup.dat`.

**What I found:** `EventProvider` carries another password and salt pair:
`Nknah02QocK_TAywIisI9VBMK` and `e357400fffefaefb`. The same key and IV derivation
pattern applies:

```python
from Crypto.Hash import SHA256
pw, salt = "Nknah02QocK_TAywIisI9VBMK", "e357400fffefaefb"
key = SHA256.new(salt.encode() + pw.encode()).digest()
iv  = SHA256.new(pw.encode() + salt.encode()).digest()[:16]
```

With `AES/CBC/PKCS5Padding` over the whole file I got valid HTML
(`<!DOCTYPE html><html lang="ru">...`) which is what gets passed to
`loadDataWithBaseURL`. The same key and IV also decrypt `lib_registry.idx` and
`mod_init.bin`.

**Answer:** `9bcc8d9786aa0a6944aee7e13e2772d5`

---

## Question 12: What is the name of the file that contains the encrypted Stage-2 APK?

**Where to go:** `sample/smali/rx/flow/MetaBuilder.smali` (`findPayload`),
`sample/smali/lib/data/AsyncRunner.smali`, and `sample/assets/`.

**What I found:** Both `MetaBuilder` and `AsyncRunner` hide the asset name behind the same
`charAt` index obfuscator. Replaying the `const/16 v13` indices against the junk
`const-string v11` seed at `MetaBuilder.smali:1157` (and `AsyncRunner.smali:1147`) spells
out `io_setup.db`, sitting next to the salt `fe2eb861db3f7f59` decoded at line 339 / 327.
The asset `sample/assets/io_setup.db` is 5,629,360 bytes. Decrypting it with
`AES/CBC/PKCS5Padding` using the derived key and IV from the next question gives
`PK\x03\x04`, a 5,629,358-byte ZIP file that is the Stage-2 APK
(`AndroidManifest.xml`, `classes.dex`, `assets/jh1`, `lib/arm64-v8a/libbaseflutter16.so`).
`MetaBuilder.findPayload` then wraps those bytes in a `ByteArrayInputStream` and hands
them to the `PackageInstaller` install chain.

**Answer:** `io_setup.db`

---

## Question 13: What is the derived key (in hexadecimal) used to decrypt io_setup.db?

**Where to go:** `sample/smali/lib/data/AsyncRunner.smali` (`drainScope`) and
`sample/smali/rx/flow/MetaBuilder.smali` (`findPayload`), then
`sample/assets/io_setup.db`.

**What I found:** These two methods use password `PvDA5kzaGM2qUvj25wI-ypawk6k1jP70nob`
and salt text `fe2eb861db3f7f59`:

- key = `SHA-256(salt_utf8 || password_utf8)`, which is the answer
- IV = `SHA-256(password_utf8 || salt_utf8)[:16]` =
  `a92c32f56c22d93122c09cec026b0813`

Decrypting all of `io_setup.db` gives `PK\x03\x04`, a ZIP file that is actually the
Stage-2 APK. Inside it I found `AndroidManifest.xml`, `assets/jh1`, `classes.dex`
(ZipCrypto protected), and `lib/arm64-v8a/libbaseflutter16.so`.

**Answer:** `ef3dbc23d318fe05aebb1ca8a6452560d9789e9ae50472809b27a7555be57ebd`

---

## Question 14: Which Android system API is used to install the Stage-2 APK?

**Where to go:** The chain from `MetaBuilder.findPayload` through
`app/hook/AsyncObserver`, `ext/bridge/EventWrapper`, and `net/util/UltraHandler`.

**What I found:** It is a session install, not `ACTION_VIEW` or `ACTION_INSTALL_PACKAGE`:

1. `MetaBuilder.findPayload` decrypts `io_setup.db` and wraps the ZIP APK in a
   `ByteArrayInputStream`, then calls `app/hook/AsyncObserver(Activity, InputStream)`.
2. `AsyncObserver` calls `getPackageManager().getPackageInstaller()`, builds
   `new PackageInstaller.SessionParams(MODE_FULL_INSTALL=1)`, sets
   `setRequireUserAction(2)` on API 34+, then `createSession(params)` and
   `openSession(sessionId)`.
3. `EventWrapper` writes the APK bytes via `Session.openWrite(name, 0, -1)`,
   `Session.fsync(out)`, and closes it.
4. `UltraHandler` creates a status `PendingIntent`, gets its `IntentSender`, and calls
   `Session.commit(IntentSender)` followed by `Session.close()`.

**Answer:** `PackageInstaller` (`android.content.pm.PackageInstaller` session-based install)

---

## Question 15: What SessionParams flag is used to skip user confirmation on Android 14 (API 34+)?

**Where to go:** `sample/smali/app/hook/AsyncObserver.smali`.

**What I found:** After `new PackageInstaller$SessionParams(0x1)` (`MODE_FULL_INSTALL`), it
checks `const/16 v2, 0x22` (34) with `if-lt SDK_INT, v2, :cond_0`. On API 34 or newer it
sets `const/4 v2, 0x2` and calls this reflectively:

```java
Class.forName("android.content.pm.PackageInstaller$SessionParams")
    .getMethod("setRequireUserAction", Integer.TYPE)
    .invoke(params, Integer.valueOf(2));
```

`2` is the constant `USER_ACTION_NOT_REQUIRED`. It is an integer value, not a bitmask.

**Answer:** `USER_ACTION_NOT_REQUIRED` (value `2`, via `SessionParams.setRequireUserAction(2)`)

---

## Question 16: Which class reads the payload information from sFlag and launches the Stage-2 APK?

**Where to go:** `base.data.PipeRunner`, `api.hub.MetaDispatcher`, and
`sample/smali/io/pool/ProxyProcessor.smali`.

**What I found:** The decrypted `mod_init.idx` JSON contains
`payload_package_name = dev.smartmetamini4723`,
`payload_entry_activity = vdc.xf.ml.I`, and `package_name = org.roughalphalab5605`.
`PipeRunner` reads `sFlag.optString("payload_package_name")` around line 1224 and calls
`runHandle(pkg)`, which goes through `MetaDispatcher` into `ProxyProcessor`.
`ProxyProcessor` then reads `sFlag.optString("payload_entry_activity")`, builds an
`Intent` with `setClassName(pkg, entryActivity)` and flags `0x10008000`
(`FLAG_ACTIVITY_NEW_TASK | FLAG_ACTIVITY_CLEAR_TASK`), and calls
`Activity.startActivity(intent)`.

**Answer:** `ProxyProcessor` (the full class is `io.pool.ProxyProcessor`)

---

## Question 17: What package name does the Stage-2 APK use?

**Where to go:** The decrypted `mod_init.idx` JSON and `aapt dump badging` on the
Stage-2 APK recovered from `io_setup.db`.

**What I found:** Both agree. The JSON has `payload_package_name = dev.smartmetamini4723`,
and `aapt dump badging` reports
`package: name='dev.smartmetamini4723' versionCode='1' versionName='1.0'`.
For reference, the Stage-1 loader is `org.roughalphalab5605`.

**Answer:** `dev.smartmetamini4723`

---

## Question 18: What is the entry-point Activity specified for the Stage-2 payload?

**Where to go:** `payload_entry_activity` in `mod_init.idx`, `ProxyProcessor`, and the
Stage-2 `AndroidManifest.xml`.

**What I found:** `ProxyProcessor` passes `"dev.smartmetamini4723"` and
`"vdc.xf.ml.I"` to `Intent.setClassName(...)` before `startActivity`. The manifest
declares `vdc.xf.ml.I` as `android:exported="true"` with
`android.intent.action.MAIN` and `android.intent.category.INFO`, so it can be launched by
explicit component but has no launcher icon. It also sets
`android:excludeFromRecents="true"`.

**Answer:** `vdc.xf.ml.I`

---

## Question 19: Which application class is executed before the declared entry activity when the Stage-2 APK starts?

**Where to go:** `aapt dump xmltree /tmp/opencode/stage2.apk AndroidManifest.xml`.

**What I found:** The `<application>` tag has a custom class name:

```
E: application (line=78)
  A: android:name(0x01010003)="dev.smartmetamini4723.Ryk"
```

Android creates this `Application` subclass before starting `vdc.xf.ml.I`. Since
`classes.dex` inside the Stage-2 ZIP has the ZipCrypto flag (`0x1`) set, the manifest is
the easiest reliable place to read the name.

**Answer:** `dev.smartmetamini4723.Ryk`

---

## Question 20: What native .so library is loaded during the Stage-2 application's initialization?

**Where to go:** `unzip -Z -1` on the Stage-2 APK recovered from `assets/io_setup.db`,
then `strings` on the native library.

**What I found:** The APK carries `lib/arm64-v8a/libbaseflutter16.so` (11,320 bytes, an
unencrypted AArch64 ELF), which is the library loaded by the Stage-2 `Application`
subclass `dev.smartmetamini4723.Ryk` before `vdc.xf.ml.I` starts. Its imports include
`JNI_OnLoad`, `fopen`, `fgets`, `strncmp`, and `atoi`, which already hints at
`/proc/self/status` parsing and anti-debug checks. `JNI_OnLoad` at `0x1a24` registers
the native method `clh` at `0x1b1c`, which `io/util/Cgqc.exec()` calls to decrypt the payload.

**Answer:** `libbaseflutter16.so`

---

## Question 21: What is the filename of the encrypted payload read by AssetManager.open()?

**Where to go:** `com/support/Punguxrk.smali` inside the Stage-2 DEX, and
`assets/jh1` inside the Stage-2 APK.

**What I found:** The filename is hidden with the same `charAt` trick and resolves to
`assets/jh1`, which is 5,403,056 bytes. Its first 16 bytes
`753c41301d070e2a0f05df429bcd37a5` are the AES IV and the rest is ciphertext. The
plaintext is 5,403,040 bytes: an 8-byte header `00000001 00527190` followed by a
`dex\n035\0` RAT DEX of 5,403,024 bytes. I ran
`baksmali d jh1_dex.bin -o rat_smali` and got 103 smali files under `vdc.xf.ml.*`.

**Answer:** `jh1` (`assets/jh1`)

---

## Question 22: What 16-byte validation key is constructed in Cgqc before the native routine is called?

**Where to go:** `io/util/Cgqc.exec()` in the Stage-2 DEX, and `.data:0x53a8` in
`libbaseflutter16.so`.

**What I found:** `Cgqc.exec()` takes two inline 16-byte arrays (`:array_40` and
`:array_4c`) and XORs them byte by byte. The result is the second argument to native
`clh([B[B)[B`. The same 16 bytes are stored in the native library at `.data:0x53a8`,
where the helper at `0x1f80` compares against them and sets `w23=1` on a match.

**Answer:** `d46a1bd1bc59d994ba56c30651585352`

---

## Question 23: Which class loader is used to load the decrypted DEX directly from memory?

**Where to go:** `io/base/Xhdlhyx.smali`.

**What I found:** Its constructor
`<init>([Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)V` at line 462 wraps the
decrypted DEX bytes in a `ByteBuffer` and passes it to `InMemoryDexClassLoader`, using
`Context.getClassLoader()` as the parent. No DEX file is ever written to disk.

**Answer:** `InMemoryDexClassLoader` (`dalvik.system.InMemoryDexClassLoader`)

---

## Question 24: Which native function performs the anti-debugger checks before processing the key? (Enter the last 2 bytes of its address)

**Where to go:** `libbaseflutter16.so`, starting from `JNI_OnLoad @ 0x1a24` and the
`.rela.dyn` `R_AARCH64_RELATIV` function pointer table at `0x5508..0x5528`.

**What I found:** `JNI_OnLoad` registers `clh` at `0x1b1c`. Instead of direct calls,
`clh` jumps through relocation slots (vaddr to file offset is `-0x3000`). Here is the
table I mapped out:

| Slot | Target | What it does |
|---|---|---|
| `0x5508` | `0x1de0` | Anti-debug: builds `/proc/self/status`, calls `fopen`, `fgets`, `strncmp(..., "TracerPid:", 10)`, `atoi`, nonzero means traced |
| `0x5510` | `0x1f58` | Increments a global counter at `0x5530` |
| `0x5518` | `0x1f80` | Validates the 16-byte key against `.data:0x53a8` = `d46a1bd1bc59d994ba56c30651585352` |
| `0x5520` | `0x2238` | Derives the real 32-byte AES-256 key |
| `0x5528` | `0x2580` | Extra key and state helper |

The quiz asks for the last 2 bytes of the address, so `0x1de0` becomes `1de0`.

**Answer:** `1de0`

---

## Question 25: Which native function derives the real AES-256 key before decryption? (Enter the last 2 bytes of its address)

**Where to go:** `clh` at `0x1b1c` in `libbaseflutter16.so`, specifically the call through
`.rela.dyn` slot `0x5520` (instruction at `0x1cac`).

**What I found:** After the anti-debug check at `0x1de0` and the validation-key check at
`0x1f80`, `clh` calls `0x2238` to derive the real AES-256 key. Only after that do
`0x2820` and `0x284c` run the AES-256-CBC-like decryption. I confirmed the derived key
with Unicorn emulation of the native routine and the dumped keystruct at
`keystruct+0x100`. Last 2 bytes of `0x2238` give `2238`.

**Answer:** `2238`

---

## Question 26: What is the AES-256 key used to decrypt the payload?

**Where to go:** The derived key from native `0x2238` (also dumped in `keystruct.bin`),
then verify it against `work/jh1_dex.bin`, which is a copy of `assets/jh1`.

**What I found:** `clh` checks that the blob length is at least `0x20` and a multiple of
`0x10`, takes `ct[:16]` as the IV (stored at `keystruct+0xe0`) and `ct[16:]` as the
ciphertext, and decrypts with standard AES-256-CBC:

```python
from Crypto.Cipher import AES
key = bytes.fromhex("7438c4db57705f3d60c54d61091cfe4ad098cf1541eaf139d9502552b8064023")
blob = open('work/jh1_dex.bin', 'rb').read()
iv, ct = blob[:16], blob[16:]
pt = AES.new(key, AES.MODE_CBC, iv).decrypt(ct)
# pt[:8] == 00000001 00527190 ; pt[8:12] == 6465780a ; pt[8:] is the RAT DEX
```

The 8-byte header `00000001 00527190` followed by `dex\n035\0` proved the key was right.

**Answer:** `7438c4db57705f3d60c54d61091cfe4ad098cf1541eaf139d9502552b8064023`

---

## Question 27: What are the first 4 magic bytes in hex that identify a DEX file?

**Where to go:** Offset `0x8` of the decrypted `assets/jh1` plaintext.

**What I found:** Right after the 8-byte `00000001 00527190` header the decrypted payload
starts with `dex\n035\0`, so the first 4 bytes are `64 65 78 0a`, which is ASCII `dex\n`.
The full DEX 035 magic is `6465780a30333500`.

**Answer:** `6465780a` (full DEX 035 magic: `6465780a30333500`)

---

## Question 28: Which Android API does the RAT use to hide itself from the Recent Apps list?

**Where to go:** `rat_smali/L.smali` (`LL.run()`, called from `vdc/xf/ml/I`), and the
Stage-2 manifest.

**What I found:** `L.run()` gets `"activity"` from `getSystemService`, casts it to
`ActivityManager`, takes `getAppTasks().get(0)`, and calls
`ActivityManager$AppTask.setExcludeFromRecents(true)`. The Stage-2 manifest backs this up
with `android:excludeFromRecents="true"` on `vdc.xf.ml.I`.

**Answer:** `setExcludeFromRecents` (`ActivityManager.AppTask.setExcludeFromRecents(true)`)

---

## Question 29: What are the IP address and port configured for the RAT's C2 server?

**Where to go:** `work/rat_smali/vdc/xf/ml/Vcp.smali:9` (field `scfФ`), reached through
`Ls;->d(Context)`.

**What I found:** `Ls` ("ConfigManager") calls `Vcp;->Τs("config.json")`, and `Vcp.Τs`
returns the static base64 field `scfФ`. Base64 decoding it gives a JSON config:

```json
"server": {
  "host": "108.165.184.125",
  "port": 8888,
  "user_token": "OBL_WwXP58c7fbfU0u0zMJ99VWhDSwirySTd"
}
```

There is a `10.0.2.2:8888` (`0x22b8`) fallback in `Ls;->d`, but that is only an emulator
default if config loading throws, not the configured C2.

**Answer:** `108.165.184.125:8888`

---

## Question 30: What is the user token configured in the RAT's decrypted configuration for authenticating with the C2 server?

**Where to go:** The same base64 JSON in `Vcp;->scfФ`, field `server.user_token`.

**What I found:** It is `OBL_WwXP58c7fbfU0u0zMJ99VWhDSwirySTd`. Its length is 35
characters, which matches the quiz mask `***_********************************`.

**Answer:** `OBL_WwXP58c7fbfU0u0zMJ99VWhDSwirySTd`

---

## Question 31: Which foreground service class is responsible for handling the C2 communication loop?

**Where to go:** The Stage-2 `AndroidManifest.xml`, `vdc.xf.ml.Fjm`, and synthetic
`LA.run()`.

**What I found:** The manifest declares `vdc.xf.ml.Fjm` (extends `android.app.Service`)
with `android:foregroundServiceType=0x2` (`mediaPlayback`), and `Fjm.onStartCommand()`
calls `startForeground(0x3e9, φtfc())`. It owns the C2 socket and streams
`цΚyxх:Ljava/net/Socket;`, `vc:Ljava/io/DataOutputStream;`,
`зeξ:Ljava/io/DataInputStream;`. `LA.run()` opens `new Socket(host, port)` using the
`Ls` config and loops on `Lo0.s(Fjm.зeξ)` to read `Lp0` command packets. The other
foreground service, `vdc.xf.ml.Oh` (`mediaProjection`, `0x20`), is the screen capture
service for VNC, not the C2 loop.

**Answer:** `vdc.xf.ml.Fjm`

---

## Question 32: How many distinct C2 opcodes are documented in the C2 command handlers?

**Where to go:** Dispatcher `vdc.xf.ml.Fjm.sхrъ(Lp0;)V` at
`work/rat_smali/vdc/xf/ml/Fjm.smali:47068`.

**What I found:** `Lo0.s(DataInputStream)` calls `readByte()` and stores the opcode in
`Lp0;->a:B`. The dispatcher has **36 cases** (8 direct `if-eq`, 21 `sparse-switch`,
7 `packed-switch`), with 36 preloaded error-prefix registers `v5..v40`. That is why I
first guessed 36, and the quiz rejected it. The question asks for *documented* commands,
and only **30** have a `"<CMD> received from server"` debug string:

```
grep -c 'received from server' work/rat_smali/vdc/xf/ml/Fjm.smali   # -> 30
```

Here are all 36 dispatched opcodes. The 6 marked *(informal)* only log a description, so
they are not counted as documented names:

| Opcode | Command | Opcode | Command |
|---|---|---|---|
| 0x03 | PING/Pong queued (informal) | 0x50 | SMS_THREADS_REQUEST |
| 0x0E | QUICK_SNAPSHOT (informal) | 0x52 | SMS_MESSAGES_REQUEST |
| 0x30 | VNC_START (informal) | 0x54 | SMS_SEND_REQUEST |
| 0x31 | VNC_STOP (informal) | 0x56 | CONTACTS_REQUEST |
| 0x33 | VNC_INPUT (informal) | 0x58 | SMS_BULK_SEND_REQUEST |
| 0x41 | RequestPushAccess | 0x60 | FILE_LIST_REQUEST |
| 0xA0 | INFO_REQUEST | 0x62 | FILE_DOWNLOAD_REQUEST |
| 0xB0 | SCREEN_WAKE | 0x64 | FILE_DELETE_REQUEST |
| 0xB1 | SCREEN_SLEEP | 0x66 | FILE_OPEN_REQUEST |
| 0xB2 | SCREEN_UNLOCK | 0x68 | FILE_PREVIEW_REQUEST |
| 0xB3 | STEALTH_MODE_START | 0x70 | APP_LIST_REQUEST |
| 0xB4 | STEALTH_MODE_STOP | 0x72 | APP_ICON_REQUEST |
| 0xB5 | SET_PRIORITY_PIN | 0x74 | APP_OPEN_REQUEST |
| 0xB6 | BLOCK_SETTINGS_TOGGLE | 0x76 | APP_UNINSTALL_REQUEST |
| 0xC0 | SCREEN_READER_REQUEST | 0xC2 | SCREEN_READER_START |
| 0xC3 | SCREEN_READER_STOP (informal) | 0xD0 | FAKE_NOTIFICATION |
| 0xF0 | CAMERA_START | 0xF1 | CAMERA_STOP |
| 0xF5 | MIC_START | 0xF6 | MIC_STOP |

Unknown opcodes log `"Unknown message received: type=0x%02X"` via
`La0;->a("ConnectionService", ...)`.

**Answer:** `30`

---

## Question 33: Which C2 command is responsible for starting the VNC session? (HEX)

**Where to go:** `work/rat_smali/vdc/xf/ml/Fjm.smali`, dispatcher `sхrъ(Lp0;)V` at
line 47068.

**What I found:** At line 47203 `iget-byte v13, v2, Lp0;->a:B` loads the opcode.
Lines 47235 and 47237 do `const/16 v14, 0x30` and `if-eq v13, v14, :cond_5e7`, which
jumps to the VNC-start handler at line 48836. That handler reads `p0.b[0]` (quality) and
`p0.b[1]` (mode: `1` means `"MediaProjection"`, otherwise `"Accessibility"`), logs
`"VNC Start received, quality: ..."`, sets `Fjm;->ЯwΦ:Z = true`, stores `Хtlqx:I` and
`Βγv:B`, and calls `H.ΝΓcj(Lvdc/xf/ml/Fjm;IB)V` with error prefix
`"Error starting VNC: "`. Right after it, `0x31` is the VNC stop command.

**Answer:** `0x30`

---

## Question 34: Which function builds the list of target application package names from the obfuscated strings?

**Where to go:** `work/rat_smali/vdc/xf/ml/Fjm.smali:55876-59367` and
`q34_explanation.md` (the JADX-resolved writeup).

**What I found:** The method is `Fjm.θГpЙ()Ljava/util/ArrayList;`, which JADX renames to
`m31p()`. The author's hint says `S.m135k()`, and that is the JADX rename of
`S.kСυ(Ljava/lang/String;)Ljava/lang/String;` (`work/rat_smali/vdc/xf/ml/S.smali:254`).
`m135k` does not literally appear in the raw smali or DEX, so the hint is written in
JADX naming. That is why the 4-letter answer is the JADX name `m31p`, not the raw smali
descriptor or the DEX name `θГpЙ`.

The decoder itself is Base64 NO_WRAP of `[key_byte] || (plaintext XOR key_byte)`:

```python
b = base64.b64decode(s)
bytes(x ^ b[0] for x in b[1:]).decode('utf-8')
```

For example `"z7264bytqr2trqGkoqCtpqOq"` becomes `ru.sberbankmobile`, and
`"4jJDMlMyVzNi"` becomes `Сбер`. Inside `m31p()` there are 254 `S.kСυ` calls and 132
`filled-new-array` instructions building four `String[][]` tables of
`{package, label}` pairs, roughly 127 to 128 targets across banks and crypto (58),
marketplaces (23), microloans (15), and government services (32). Each table goes into
`Fjm;->ξюЯ([[Ljava/lang/String;)Ljava/util/ArrayList;` (JADX `m36`), which creates
`T` records `(a=package, b=label, c=installed)` using
`PackageManager.getPackageInfo(pkg, 0)`. `m31p()` deduplicates with a `HashSet` on the
package name and returns an `ArrayList<LT>`.

Its caller is `Fjm;->pχp()[B` (JADX `m24pp()`, line 39929), which calls `θГpЙ()` at line
40401 and serializes the `Apps section` for `INFO_RESPONSE`. I checked all 59 methods in
`Fjm`: `m31p`/`θГpЙ` is the only 4-character name that has `filled-new-array` and returns
an `ArrayList`. The other `ArrayList` methods are decoys (`m29tqr` for SMS, `m43gqv` for
SIM/telephony, `m36` which takes already-decoded arrays), `Fjm.Юtvw()` lists *all*
installed apps, and `H.<clinit>` decodes UI/OEM hide lists. If you ever need the raw DEX
name instead, the exact 4 characters are `θГpЙ` with **Latin `p` (U+0070)**:
`work/jh1_dex.bin` has one occurrence of `ceb8d09370d099` and zero of the Cyrillic
`п` variant `θГпЙ`.

**Answer:** `m31p`

---

## Files I used

| Path | What is in it |
|---|---|
| `sample.apk` | Stage-1 loader (`org.roughalphalab5605`) |
| `sample/smali/` | Stage-1 smali (168 files, `charAt` string obfuscation) |
| `work/stage2.apk` | Stage-2 APK decrypted from `assets/io_setup.db` (`dev.smartmetamini4723`) |
| `work/jh1_dex.bin` | Copy of `assets/jh1` (IV plus AES-256-CBC RAT DEX payload) |
| `work/rat_smali/` | Stage-3 RAT baksmali output (103 files under `vdc.xf.ml.*`) |
| `q34_explanation.md` | Full JADX-resolved writeup of `m31p` / `θГpЙ` |

I also keep persistent notes in `~/.opencode/kb/kb.db` (`kb ctx "Echelon"`,
`kb search "echelon"`).
