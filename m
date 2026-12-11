Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB14606A32C
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=hVhsYdGU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA5A510EBD8;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
Received: from mail-106110.protonmail.ch (mail-106110.protonmail.ch
 [79.135.106.110])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88FC210EE52
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797012860; x=1797272060;
 bh=h7DVBAbooWoZJBMoPO6aW6Zr+vD1xkJ0scgr6cnSqYg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=hVhsYdGUTvr1GwdhrWsxZ8608LTm+HHPYLagauxR1VgCFWvVTGiJhBvKIZRW8f8Kw
 JRN3aArJuLSvuqmoaGk9ClKs68dukZMDuD+g+4o0ITeKL+7Eq/IzSAmwO527IWYjIm
 pP1tHK0KrLdK1ZaH01Rq1BiKxc9C01ZTYcif4V6Zj4beaQCkdMYszTMwH9b85iJdYC
 js1aRyZP4CpasIlS9+SFbw6wLJ+aQjDpnSkBwigVp4Hkd6D26xiFGeANsrpTVVFhAY
 Ed2KMDLiGad77mZj8SwhpUHNdBUbvPO+shqqvcet/ZLZQPuOjS/iRfjAquEpmaJhAv
 iLCv450kLJJ8A==
Date: Fri, 11 Dec 2026 18:14:13 +0000
To: "j@gnu.org" <j@gnu.org>
From: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across restore,
 hotplug and pan
Message-ID: <jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
In-Reply-To: <yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
References: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
 <yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
Feedback-ID: 4313314:user:proton
X-Pm-Message-ID: 7db607c19c160ab4cfb531963081419a0571d58f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Anush and DRM maintainers,

On December 11, System76's package repositories supplied a kernel update fr=
om revision ed6a3da to 85665d8:

Previous:
7.2.15-76070215.202611011338~1794956642~26.04~ed6a3da

Updated:
7.2.15-76070215.202611011338~1796324496~26.04~85665d8

I installed the update through the normal APT package upgrade process. The =
NVIDIA kernel modules were successfully rebuilt through DKMS, and I reboote=
d into the newly installed kernel, verifying the running build through /pro=
c/version.

The proprietary NVIDIA driver remains at 580.178.04. The COSMIC compositor =
was also updated from revision 0681eaf to aef7e8b.

As predicted by my previous source-code inspection of 85665d8, the framebuf=
fer reactivation defect remains reproducible on the updated kernel.

The reproduction occurred following a fresh boot, without preceding experim=
ental hardware reassignment or NVIDIA module reloading. COSMIC was running =
exclusively on Intel integrated graphics, and all 63 virtual consoles were =
mapped to Intel.

With modeset=3DY and fbdev=3DY, I repeated the explicit sysfs framebuffer p=
owerdown procedure, sampling debugfs DRM state before, during and after ope=
ning /dev/dri/card1 with O_RDWR and closing the descriptor.

| Measurement | Initial | Powerdown | Open | Closed |
|---|---:|---:|---:|---:|
| fb0/blank | 4 | 4 | 4 | 4 |
| CRTC 59 enable/active | 1/1 | 1/0 | 1/0 | 1/1 |
| CRTC 69 enable/active | 1/1 | 1/0 | 1/0 | 1/1 |

The other two CRTCs remained disabled and inactive throughout. No explicit =
modesetting ioctl was issued. Kernel taint remained unchanged at 12289.

These results match those obtained on ed6a3da and establish that prior expe=
rimental hardware reassignment and NVIDIA module reloading are not necessar=
y prerequisites for reproduction.

The observations remain consistent with the suspected last-close framebuffe=
r restoration mechanism. However, I have not directly traced the kernel cal=
l sequence or conclusively excluded concurrent device activity. My explicit=
 sysfs blanking procedure also remains distinct from the automatic fbcon bl=
anking procedure described in the upstream discussion.

I subsequently reloaded only nvidia_drm with modeset=3D1 fbdev=3D0 and repe=
ated the descriptor-open and descriptor-close experiment.

All four NVIDIA display controllers remained disabled and inactive througho=
ut.

The runtime mitigation also produced the following changes in sampled NVIDI=
A telemetry:

| Measurement | fbdev=3D1 | fbdev=3D0 |
|---|---:|---:|
| Display activity | On | Off |
| Performance state | P0 | P8 |
| Power consumption | 26 W | 9 W |
| Graphics memory | 35 MiB | 3 MiB |
| Active display controllers | 2 | 0 |

These are individual graphics card telemetry samples, rather than sustained=
 or whole-system power measurements.

I subsequently completed additional regression testing on the updated kerne=
l with framebuffer emulation disabled:

- NVIDIA computation and computation context release.
- Native NVIDIA graphics and audio hardware detachment and restoration.
- Successful computation following hardware restoration.
- Hardware-accelerated NVIDIA-exclusive dual-monitor operation at 3840x2160=
 on both monitors.
- Graceful return to Intel-exclusive desktop operation.
- Preservation of all 63 Intel virtual console mappings.
- No additional kernel taint.

The independent Intel emergency console and recovery shortcut were also suc=
cessfully tested following the reboot, including authentication through the=
 recovery console.

The runtime mitigation therefore remains effective on both tested System76 =
kernel revisions without preventing normal accelerated NVIDIA desktop opera=
tion or computation on this hardware.

This is additional physical-hardware evidence on an unpatched kernel, not a=
 Tested-by result for the proposed upstream correction. Persistent framebuf=
fer configuration and the proposed patch itself have not yet been tested.

I remain available to test a revised or backported correction and provide a=
dditional diagnostics if useful.

System76 issue:
https://github.com/pop-os/linux/issues/494

Thank you,

G. Scott Wells


Sent with Proton Mail secure email.




On Thursday, December 10th, 2026 at 9:53 PM, Scott Wells <gscottwells@proto=
nmail.com> wrote:

> Hello Anush and DRM maintainers,
>=20
> A follow-up to my earlier GTX 1060 reproduction on Pop!_OS
> 7.2.15-76070215-generic with NVIDIA 580.178.04: I restored
> modeset=3D1 fbdev=3D1 by reloading nvidia_drm and sampled DRM state
> while the device descriptor remained open, as well as after close.
> The desktop remained on Intel during the test.
>=20
> After explicit sysfs framebuffer powerdown (blank=3D4), the two
> configured CRTCs remained enable=3D1 active=3D0. Opening card1 with
> os.open(..., os.O_RDWR) did not change that state at the open
> snapshot. After os.close(fd), both were enable=3D1 active=3D1; the
> sysfs blank value remained 4 throughout. No explicit modesetting
> ioctl was issued. The other CRTCs remained disabled/inactive.
> Kernel taint was 12289 throughout.
>=20
> This is consistent with the last-close restore mechanism discussed
> in the thread. It is not a runtime call trace; concurrent events
> have not been excluded. My explicit sysfs blanking procedure is
> still distinct from the automatic fbcon blanking experiment.
>=20
> Three ordinary application launch sequences (Proton Mail, Heroic,
> and Noita through Heroic/Proton) also reactivated the outputs after
> explicit blanking. Actual app device access has not been traced.
> Explicit blanking with Proton Mail still running reduced sampled
> NVIDIA power from 27 W/P0 to 9 W/P8 (35 MiB unchanged), and the
> monitor reported no signal.
>=20
> With nvidia_drm reloaded using modeset=3D1 fbdev=3D0, all CRTCs stayed
> disabled/inactive through the same open/close test and application
> launches. The Intel console, NVIDIA-exclusive dual-monitor desktop
> and a CUDA smoke test worked with this runtime workaround.
>=20
> The earlier visual corruption did not recur after module reload,
> even with fbdev=3D1; I am treating that symptom separately. There
> has been no intervening fresh boot, candidate kernel runtime test,
> patch test or kernel call tracing. This is corroborating evidence,
> not a Tested-by result.
>=20
> System76 issue: https://github.com/pop-os/linux/issues/494
>=20
> Thank you,
>=20
> G. Scott Wells
>=20
>=20
> Sent with Proton Mail secure email.
>=20
> On Thursday, December 10th, 2026 at 2:31 PM, Scott Wells <gscottwells@pro=
tonmail.com> wrote:
>=20
> > Hello Anush and DRM maintainers,
> >
> > I reproduced the blanked-output reactivation behavior on physical
> > NVIDIA hardware. This is a corroborating observation on an unpatched
> > kernel, not a test of your proposed correction.
> >
> > Environment:
> > - Pop!_OS 26.04, kernel 7.2.15-76070215-generic
> > - Proprietary NVIDIA driver 580.178.04, GTX 1060 6GB (10de:1c03)
> > - Intel UHD 770 (8086:a780), Core i7-14700K, MSI MPG Z790 Carbon WiFi
> > - nvidia_drm modeset=3DY, fbdev=3DY
> > - Two NVIDIA DisplayPort outputs, 3840x2160 at approximately 60 Hz
> > - COSMIC exclusively on Intel; all virtual consoles mapped to Intel
> > - No NVIDIA DRM clients or checked device consumers reported before
> >   the controlled test
> >
> > After verifying that fb0 and card1 belonged to the NVIDIA device, I
> > requested framebuffer power-down:
> >
> >     echo 4 | sudo tee /sys/class/graphics/fb0/blank
> >
> > Both enabled CRTCs became inactive. I then opened and closed the DRM
> > primary device without issuing explicit modesetting requests:
> >
> >     python3 -c 'import os; fd =3D os.open("/dev/dri/card1", os.O_RDWR);=
 os.close(fd)'
> >
> > Debugfs state (/sys/kernel/debug/dri/1/state):
> >
> >                         before open/close    after open/close
> >     crtc-0 enable              1                    1
> >     crtc-0 active              0                    1
> >     crtc-1 enable              1                    1
> >     crtc-1 active              0                    1
> >
> > The framebuffer sysfs blank value remained 4. Kernel taint remained
> > 12289. The outputs became active without an explicit unblank request.
> > The sysfs blank value is not an independent TIOCL_BLANKEDSCREEN
> > measurement; my test differs from the automatic fbcon blanking test.
> > State was sampled before and after the open/close pair, not between
> > those operations.
> >
> > The NVIDIA device had previously been detached and reattached during
> > this boot. I have not yet repeated the test following a fresh boot,
> > traced the kernel call path, or tested the proposed patch.
> >
> > The available System76 candidate (85665d8) still uses the older
> > DRM helper layout. Its unforced framebuffer restore calls the ordinary
> > modeset commit, which passes active=3Dtrue on atomic drivers, without
> > checking the previous blanking request. The candidate has not been
> > booted or runtime-tested.
> >
> > I would be interested in testing a revised correction on this hardware.
> > Please let me know if additional measurements would be useful.
> >
> > Regards,
> >
> > G. Scott Wells, Security+, A+
> > Senior Systems Engineer =E2=80=94 Enterprise Endpoint & Directory Servi=
ces
> >
> > Savvy Mac Systems, LLC
> > Cross-platform systems engineering (Windows =C2=B7 macOS =C2=B7 Linux)
> >
> > Website: https://savvymacsystems.com
> > GitHub: https://github.com/SavvyMac
> > LinkedIn: https://linkedin.com/in/scott-wells-7b4b615
> >
> >
> >
> > Sent with Proton Mail secure email.
