Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DABC606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=spCjK3fa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94BE61131A1;
	Fri, 11 Dec 2026 08:00:31 +0000 (UTC)
X-Greylist: delayed 26466 seconds by postgrey-1.36 at gabe;
 Fri, 11 Dec 2026 04:53:10 UTC
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch
 [109.224.244.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F76610E0C5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 04:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1796964788; x=1797223988;
 bh=k5tqhxNy5ysr70O+D8RQDMJfDr7piwmhYlHv5WakDHs=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=spCjK3fajx62EV4fPYkr7t6LFWLj2kPIAxKXf9UE59n+wfFGH/HTuF7XPbXj1rQ/Z
 iIRRTilnTP44vsZMrlsiJfuEBlb1tuB3vkk/qsXsJg0xmJO/+KAIYX0P2wdgBAlB64
 UnXDHpzgO/rOHN5qsEIOqE2LTJJN4XCV5cL5s4nVhnd6VuZD4Qw31iPQ22/grYakJl
 vuFl/vraW0Su+s5Luo4ypS6Vp1ak9JKToYf5d7dDGWEVK1gI43AD9xU8WkXw08Pzb3
 qZ6z4AflhLuhylbhSZFIHA3Axb+7kRlCUN36USb+eNOqzvkdZ7itNJt8AGBZnY6O3F
 YVwlxPCK251wg==
Date: Fri, 11 Dec 2026 04:53:01 +0000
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
Message-ID: <yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
In-Reply-To: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
References: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
Feedback-ID: 4313314:user:proton
X-Pm-Message-ID: 264da01cd3507a9ccdf45096c6351cd1eaa750af
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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

A follow-up to my earlier GTX 1060 reproduction on Pop!_OS
7.2.15-76070215-generic with NVIDIA 580.178.04: I restored
modeset=3D1 fbdev=3D1 by reloading nvidia_drm and sampled DRM state
while the device descriptor remained open, as well as after close.
The desktop remained on Intel during the test.

After explicit sysfs framebuffer powerdown (blank=3D4), the two
configured CRTCs remained enable=3D1 active=3D0. Opening card1 with
os.open(..., os.O_RDWR) did not change that state at the open
snapshot. After os.close(fd), both were enable=3D1 active=3D1; the
sysfs blank value remained 4 throughout. No explicit modesetting
ioctl was issued. The other CRTCs remained disabled/inactive.
Kernel taint was 12289 throughout.

This is consistent with the last-close restore mechanism discussed
in the thread. It is not a runtime call trace; concurrent events
have not been excluded. My explicit sysfs blanking procedure is
still distinct from the automatic fbcon blanking experiment.

Three ordinary application launch sequences (Proton Mail, Heroic,
and Noita through Heroic/Proton) also reactivated the outputs after
explicit blanking. Actual app device access has not been traced.
Explicit blanking with Proton Mail still running reduced sampled
NVIDIA power from 27 W/P0 to 9 W/P8 (35 MiB unchanged), and the
monitor reported no signal.

With nvidia_drm reloaded using modeset=3D1 fbdev=3D0, all CRTCs stayed
disabled/inactive through the same open/close test and application
launches. The Intel console, NVIDIA-exclusive dual-monitor desktop
and a CUDA smoke test worked with this runtime workaround.

The earlier visual corruption did not recur after module reload,
even with fbdev=3D1; I am treating that symptom separately. There
has been no intervening fresh boot, candidate kernel runtime test,
patch test or kernel call tracing. This is corroborating evidence,
not a Tested-by result.

System76 issue: https://github.com/pop-os/linux/issues/494

Thank you,

G. Scott Wells


Sent with Proton Mail secure email.

On Thursday, December 10th, 2026 at 2:31 PM, Scott Wells <gscottwells@proto=
nmail.com> wrote:

> Hello Anush and DRM maintainers,
>=20
> I reproduced the blanked-output reactivation behavior on physical
> NVIDIA hardware. This is a corroborating observation on an unpatched
> kernel, not a test of your proposed correction.
>=20
> Environment:
> - Pop!_OS 26.04, kernel 7.2.15-76070215-generic
> - Proprietary NVIDIA driver 580.178.04, GTX 1060 6GB (10de:1c03)
> - Intel UHD 770 (8086:a780), Core i7-14700K, MSI MPG Z790 Carbon WiFi
> - nvidia_drm modeset=3DY, fbdev=3DY
> - Two NVIDIA DisplayPort outputs, 3840x2160 at approximately 60 Hz
> - COSMIC exclusively on Intel; all virtual consoles mapped to Intel
> - No NVIDIA DRM clients or checked device consumers reported before
>   the controlled test
>=20
> After verifying that fb0 and card1 belonged to the NVIDIA device, I
> requested framebuffer power-down:
>=20
>     echo 4 | sudo tee /sys/class/graphics/fb0/blank
>=20
> Both enabled CRTCs became inactive. I then opened and closed the DRM
> primary device without issuing explicit modesetting requests:
>=20
>     python3 -c 'import os; fd =3D os.open("/dev/dri/card1", os.O_RDWR); o=
s.close(fd)'
>=20
> Debugfs state (/sys/kernel/debug/dri/1/state):
>=20
>                         before open/close    after open/close
>     crtc-0 enable              1                    1
>     crtc-0 active              0                    1
>     crtc-1 enable              1                    1
>     crtc-1 active              0                    1
>=20
> The framebuffer sysfs blank value remained 4. Kernel taint remained
> 12289. The outputs became active without an explicit unblank request.
> The sysfs blank value is not an independent TIOCL_BLANKEDSCREEN
> measurement; my test differs from the automatic fbcon blanking test.
> State was sampled before and after the open/close pair, not between
> those operations.
>=20
> The NVIDIA device had previously been detached and reattached during
> this boot. I have not yet repeated the test following a fresh boot,
> traced the kernel call path, or tested the proposed patch.
>=20
> The available System76 candidate (85665d8) still uses the older
> DRM helper layout. Its unforced framebuffer restore calls the ordinary
> modeset commit, which passes active=3Dtrue on atomic drivers, without
> checking the previous blanking request. The candidate has not been
> booted or runtime-tested.
>=20
> I would be interested in testing a revised correction on this hardware.
> Please let me know if additional measurements would be useful.
>=20
> Regards,
>=20
> G. Scott Wells, Security+, A+
> Senior Systems Engineer =E2=80=94 Enterprise Endpoint & Directory Service=
s
>=20
> Savvy Mac Systems, LLC
> Cross-platform systems engineering (Windows =C2=B7 macOS =C2=B7 Linux)
>=20
> Website: https://savvymacsystems.com
> GitHub: https://github.com/SavvyMac
> LinkedIn: https://linkedin.com/in/scott-wells-7b4b615
>=20
>=20
>=20
> Sent with Proton Mail secure email.
