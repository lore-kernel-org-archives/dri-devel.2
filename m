Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9BE606A6AA
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxGw65iX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9633A10E972;
	Sun,  6 Dec 2026 11:36:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7084F10E95F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B57E460172;
 Sun,  6 Dec 2026 11:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9571F0093B;
 Sun,  6 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796556996;
 bh=IOfeYnHWmAMRULOHlI1YKi8UnU51i2YNvbhyX8rzIxk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AxGw65iXHxepNvmJrw/+Q6Whqc6LC9teeOd4LRPC27o2s5rfYMZrUz25CwNdjDkiC
 yHlLjs8q4SJf43oOl3beoTpO30mqGKxwaFQRZnWL92MqzpFnEeJ0rk4/JC2KuPy4dZ
 5D3tXzeusEcIFSCRN61WuPr9iz8uNeJf62HLYkWzAilmnEntVBogrtTdJD6kwyDciU
 0IG+evn1I/jQdXo5mnZcCYTV/XAuff+1CM8NO5+4cm6KdjZI+CwTfIKrlPwla0+8Lf
 g7d4mN9j/Ajs0tDHWENtZNQDRL5CFAIO1H6K3eQ9Ph52UzHhaBLnb3yDYwcsSXkhqY
 30d7xquH4Vsxw==
Message-ID: <sashiko-outbox-252379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/nouveau/hwmon: hide pwm1_enable and make pwm1
 read-only when fan mode is unavailable
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v1-2-62f07d557329@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v1-2-62f07d557329@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 11:36:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau/hwmon: mode < 0 check disables manual fan control
  without sensor
- [Low] drm/nouveau/hwmon: commit message misidentifies -1 as
  NVKM_THERM_CTRL_NONE
--

commit 5198c67892d35e5d7cfb778a95fd76fe4a05dfa6
Author: Jakub Ludera <jakub_ludera@tuta.io>

drm/nouveau/hwmon: hide pwm1_enable and make pwm1 read-only when fan mode i=
s unavailable

This commit checks NVKM_THERM_ATTR_FAN_MODE in nouveau_pwm_is_visible()
and hides pwm1_enable while making pwm1 read-only when the returned mode
is negative.

> When fan management is controlled by the GPU's VBIOS/PREOS PMU
> firmware, nvkm_therm_fan_mode() rejects software mode changes and
> leaves NVKM_THERM_ATTR_FAN_MODE at -1 (NVKM_THERM_CTRL_NONE).

[Severity: Low]
Is this description accurate?

In enum nvkm_therm_fan_mode, NVKM_THERM_CTRL_NONE is 0, while -1 is the
undefined initial value set in nvkm_therm_ctor().  nvkm_therm_fan_mode()
also permits NVKM_THERM_CTRL_NONE under PMU control, rejecting only
NVKM_THERM_CTRL_MANUAL and NVKM_THERM_CTRL_AUTO.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/no=
uveau/nouveau_hwmon.c
> index 726397ab035d2..264b1f028d47f 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
> @@ -297,15 +297,19 @@ nouveau_pwm_is_visible(const void *data, u32 attr, =
int channel)
>  {
>  	struct nouveau_drm *drm =3D nouveau_drm((struct drm_device *)data);
>  	struct nvkm_therm *therm =3D nvxx_therm(drm);
> +	int mode;
> =20
>  	if (!therm || !therm->attr_get || !therm->fan_get ||
>  	    therm->fan_get(therm) < 0)
>  		return 0;
> =20
> +	mode =3D therm->attr_get(therm, NVKM_THERM_ATTR_FAN_MODE);
> +
>  	switch (attr) {
>  	case hwmon_pwm_enable:
> +		return mode < 0 ? 0 : 0644;
>  	case hwmon_pwm_input:
> -		return 0644;
> +		return mode < 0 ? 0444 : 0644;
>  	default:
>  		return 0;
>  	}

[Severity: High]
Can checking mode < 0 disable manual fan control on non-PMU GPUs without
a working internal thermal sensor?

nvkm_therm_oneinit() only tries NVKM_THERM_CTRL_AUTO and ignores errors,
and nvkm_therm_fan_mode() rejects it when therm->func->temp_get() < 0
(such as on uncalibrated NV4x boards).  That leaves therm->mode at -1
even when nvkm_pmu_fan_controlled() is false and manual mode works.

On those GPUs, this regression hides pwm1_enable and makes pwm1
read-only, permanently disabling manual fan control.  Checking
nvkm_pmu_fan_controlled() directly, or falling back to
NVKM_THERM_CTRL_NONE in nvkm_therm_oneinit(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp100-=
hwmon-pwm-v1-0-62f07d557329@tuta.io?part=3D2
