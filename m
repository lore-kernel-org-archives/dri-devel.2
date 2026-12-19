Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D81606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoQZHWec
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CD1810E4EA;
	Sat, 19 Dec 2026 13:21:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E220810E4EA
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:21:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 148CF601EE
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id BE1271F000DA
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797686488;
 bh=mPlsXdHVjxwxk9CuQIieNpjvdkO1rBABXRWmRMYfU7s=;
 h=From:To:Subject:Date;
 b=PoQZHWecgLeL2dWVPaQPgLmj/nOg8nU+cyKr5jxcYmqMPQruF+Ph68NHKLthv+6Rk
 r51j2kdah/UhDI3rxdujUmGlp7brjGLRGXDAdbeWSC3Xz5YxCcb08EHIaJt4Fjgzbg
 RPESq36F0sCHq7gPt4ihi6KRIL6Z43Hi5seq/grRlKM2OrfJJhmvESSCktWSmYchjB
 C/hWIo5yvoVvWtdM/dyVomQqOSyRDva9E9BfJeYfEyNFQqkjryKGs5aqSq+kBJhgul
 6J03t34qfqiFu44IzyGVyJU4UnOre7E6ppAE6B5cP7HuJKyM570DvoMJD6G1w1HfId
 f7Ekm0lmreoxw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix,
 from userid 48)
 id B3463240069F; Sat, 19 Dec 2026 13:21:28 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: dri-devel@lists.freedesktop.org
Subject: [Bug 222451] New: amdgpu: backlight actual_brightness does not match
 requested brightness (custom brightness curve) + 'failed to write
 reg' errors after 7.3.4 -> 7.3.9 on Ryzen 5 7530U
Date: Sat, 19 Dec 2026 13:21:28 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Video(DRI - non Intel)
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: bmaaquib@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_video-dri@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222451-2300@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugzilla.kernel.org/show_bug.cgi?id=3D222451

            Bug ID: 222451
           Summary: amdgpu: backlight actual_brightness does not match
                    requested brightness (custom brightness curve) +
                    'failed to write reg' errors after 7.3.4 -> 7.3.9 on
                    Ryzen 5 7530U
           Product: Drivers
           Version: 2.5
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Video(DRI - non Intel)
          Assignee: drivers_video-dri@kernel-bugs.osdl.org
          Reporter: bmaaquib@gmail.com
        Regression: No

Created attachment 311784
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311784&action=3Dedit
Diagnostics: uname, sysfs backlight values, KDE readback, amdgpu boot log,
register-write error count, vulkaninfo

Regression after updating the kernel from 7.3.4-3-MANJARO to 7.3.9-1-MANJARO
(18 Dec 2026). The backlight value read back from the kernel no longer matc=
hes
the value that was requested, and amdgpu logs register-write failures.

Hardware / software
- Laptop: ASUS Zenbook UM3402YA
- CPU/GPU: AMD Ryzen 5 7530U, Radeon iGPU (PCI 0000:04:00.0)
- Distro: Manjaro, KDE Plasma 6.8.4 (Wayland)
- Kernel: 7.3.9-1-MANJARO (last known good: 7.3.4-3-MANJARO)
- Mesa: 26.3.2
- Backlight device: /sys/class/backlight/amdgpu_bl1 (scale=3Dnon-linear,
max_brightness=3D400000), only backlight on the system

Steps to reproduce
1. Set the brightness to 20% (e.g. from the desktop slider).
2. cat
/sys/class/backlight/amdgpu_bl1/{brightness,actual_brightness,max_brightnes=
s}

Expected: actual_brightness close to brightness (about 80000, 20%).
Actual: brightness =3D 80001 (20%) but actual_brightness =3D 18045 (about 4=
.5%).
Same at 35% (see attachment): brightness =3D 140001, actual_brightness =3D =
65163
(about 16%).

Kernel log
- After boot: amdgpu 0000:04:00.0: [drm] Using custom brightness curve
- Repeated errors:
  amdgpu 0000:04:00.0: failed to write reg 1a6f4 wait reg 1a706
  amdgpu 0000:04:00.0: failed to write reg 28b4 wait reg 28c6
  (956 occurrences in the current boot, see attachment)

Possibly related: https://bugzilla.kernel.org/show_bug.cgi?id=3D219492
(register-write errors).

Side effect in userspace (reported separately to KDE): Plasma's brightness
readback is stuck at 40% and the panel is listed twice, which may come from=
 the
same mismatch.

Note: this is a Manjaro distribution kernel; I have not yet tested a vanilla
mainline build.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
