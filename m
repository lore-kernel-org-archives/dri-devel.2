Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46755606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUfCesoR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADE7310E16D;
	Sun,  6 Dec 2026 11:48:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11B3410E16D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:48:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15B86601BE;
 Sun,  6 Dec 2026 11:48:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B045F1F00A1C;
 Sun,  6 Dec 2026 11:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796557685;
 bh=0+TX0Dby/8AG5bOVb8ITmqKsCzeaKE9OihPFxL/vs5w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LUfCesoRJ+Gx6BggMTkUWuSYSnLAhwXXwpGQd5PfC6p+gh72kD4qPqhPlBCFNWR9q
 QjXUjlIcAmSdIAqc+CEvs6b4rwnmmjSfQd0AJUYNUzlPOVHFqMXUcjY66Tf98hjAzT
 1EYfh8gDrhJ8OCaX/ARMt8pZ66PUikpXGE7pfvLWgh+2LT8ZmdgaR9k6Go2T4Gqdlv
 lYtJ8astetgs5YODWqmndcg2nzTznovcxXMqVvsRgX6MdZdOXyBYqo1CGBfF2pDGdn
 hSi1EyOhZ4tVBjKCeauwkwg+kpKQeFaiikBV22lwj2rzqrc3hlz3UqBcDL0avZ5Xtr
 UPWrnXs+NZSMg==
Message-ID: <sashiko-outbox-252389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/nouveau/therm/gp100: wire up fan PWM and
 tachometer callbacks
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v1-1-62f07d557329@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v1-1-62f07d557329@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 11:48:05 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/nouveau: gp100 fanboost overwrites PMU PWM registers
- [Medium] drm/nouveau: gp100_therm wires gt215_therm_fan_sense()
  without tach init
- [Medium] drm/nouveau: gp100_therm applies GM107 PWM MMIO to Volta and
  Turing
- [Low] drm/nouveau/therm: commit message misstates fallback, tach, and
  chip scope
--

commit 1f249ed58aeddc9d0b5b8175bea9494b84f1129c
Author: Jakub Ludera <jakub_ludera@tuta.io>

drm/nouveau/therm/gp100: wire up fan PWM and tachometer callbacks

This commit exports the GM107 fan PWM callbacks and wires them up along
with gt215_therm_fan_sense in gp100_therm.

> causing nvkm_therm_fan_ctor() to fail creating a PWM fan instance and
> fall back to the dummy fannil implementation (reporting a hardcoded
> 100% duty cycle).
>
> Pascal uses the same 0x10eb10/0x10eb14/0x10eb20/0x10eb24 PWM register
> interface and GPIO tachometer sensing as GM107.

[Severity: Low]
Is this description accurate on the fallback path, tachometer sensing,
and chipset scope?

When nvkm_fanpwm_create() fails in nvkm_therm_fan_ctor(), it falls back
to nvkm_fantog_create() (which initializes fan->percent to 100), whereas
nvkm_fannil_get() returns -ENODEV.

gt215_therm_fan_sense() reads the PMGR hardware tachometer registers
(0x00e720/0x00e728) rather than polling a GPIO pin.  Also,
gp100_therm_new() is used by Volta (GV100) and Turing (TU102-TU117)
chipsets in nvkm/engine/device/base.c, not only Pascal.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c b/drivers/=
gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> index 5392833d36148..f0d37fd4ff1c0 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
> @@ -46,7 +46,12 @@ gp100_temp_get(struct nvkm_therm *therm)
> =20
>  static const struct nvkm_therm_func
>  gp100_therm =3D {
> +	.pwm_ctrl =3D gm107_fan_pwm_ctrl,
> +	.pwm_get =3D gm107_fan_pwm_get,
> +	.pwm_set =3D gm107_fan_pwm_set,
> +	.pwm_clock =3D gm107_fan_pwm_clock,

[Severity: High]
Can NVKM_THERM_THRS_FANBOOST overwrite PMU-owned PWM registers
0x10eb10/0x10eb14 on GP100+?

On all chipsets using gp100_therm_new(), nvkm_pmu_fan_controlled() is
true because the PMU owns the fan.  When temperature hits
thrs_fan_boost.temp (default 90 C), nvkm_therm_sensor_event() calls
nvkm_therm_fan_set(therm, true, 100) without checking PMU ownership.

Before this patch, nvkm_fanpwm_create() failed and fell back to fantog
(initial percent 100, so nvkm_fan_update() returned early) or fannil.
Now nvkm_fanpwm_set() invokes gm107_fan_pwm_set(), fighting the PMU
with unsynchronized MMIO writes.

Worse, nvbios_perf_fan_parse() leaves perf.pwm_divisor at 0 on perf
tables >=3D 0x40 and nvbios_fan_table() only parses v0x10.  When
bios.pwm_freq is also 0, nvkm_fanpwm_set() writes divs =3D 0 and duty =3D 0
to 0x10eb10/0x10eb14 during an overheat, risking loss of fan cooling.

Should gp100_therm omit .pwm_set, or should NVKM_THERM_THRS_FANBOOST
skip nvkm_therm_fan_set() when nvkm_pmu_fan_controlled() is true?

>  	.temp_get =3D gp100_temp_get,
> +	.fan_sense =3D gt215_therm_fan_sense,

[Severity: Medium]
Does gt215_therm_fan_sense() work reliably without an .init callback to
configure the PMGR tachometer registers?

Every other nvkm_therm_func using gt215_therm_fan_sense() pairs it with
gt215_therm_init() or gf119_therm_init() to route therm->fan->tach.line
in 0x00d79c, program a 1-second window in 0x00e724 so tach * 60 / 2
yields RPM, and enable 0x00e720 bit 0 only when tach is present.

Populating .fan_sense bypasses both the DCB_GPIO_UNUSED check and the
GPIO polling fallback in nvkm_therm_fan_sense().  Without init (at boot
or after resume), fan1_input can disappear if 0x00e720 bit 0 is clear,
report mis-scaled RPM if 0x00e724 differs, or appear on tachless boards.

Note that gf119_therm_init() cannot be reused directly because it also
calls g84_sensor_setup() for legacy G84 temperature sensors.

>  	.program_alarms =3D nvkm_therm_program_alarms_polling,
>  };

[Severity: Medium]
Are the GM107 PWM registers at 0x10eb10-0x10eb24 still valid on Volta
and Turing?

gp100_therm_new() is also used by GV100 (no GSP-RM) and TU102-TU117
(when NvGspRm=3D0 or GSP firmware is absent) in nvkm/engine/device/base.c.
The 0x10eb00 PGC6_SCI block moved to 0x118f00 on Volta (compare 0x10ebb0
in gp100_sor_new() with 0x118fb0 in gv100_sor_new()).

Because gm107_fan_pwm_get() ignores PRI errors and always returns 0,
nvkm_fanpwm_create() succeeds on Volta and non-GSP-RM Turing and reports
garbage pwm1 values, while fanboost writes to stale 0x10eb10/0x10eb14
offsets.  Should these callbacks be gated to Pascal or split out?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp100-=
hwmon-pwm-v1-0-62f07d557329@tuta.io?part=3D1
