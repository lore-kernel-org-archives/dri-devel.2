Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E92606A68B
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRxd6mBu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B72CC10E1BE;
	Mon,  7 Dec 2026 12:39:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F19E210E1BE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE670403E8;
 Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F96A1F00A1E;
 Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796647165;
 bh=z0YGgh0IRjkulg6wSZbY3DTsdVaNsOEVAhzgLUT+yfI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aRxd6mBu76XY8iAJ06+JXCR8/QQyZOtYCj3Oj8UwR7OMbebf5VgE0I8gS0D3THJDv
 4hj3OBKzrEvAZ0s4u4GTWV6J8MCoAsJ05t1mSpoziatmv5K9BfSTFFqoHeVnQDqLfq
 9LCpg36AnzXftuZudPipRaPyqHd0r4bvjJgMU3JwjVUH/x5USKPK8POUJ8fKoWr6IB
 /s1nEqavU1mfU/xHaLohu87aX8TR1MYaMh3sdAQhL2E2fvVpDwhRxLby80HtxIyYx7
 VCuteQrDxxN5FNN7pJQGS8AUj5nG3qnOzKWmWqXfbyCiEFL9y/Cn1barsLUM1a81o4
 ZiYoEKaEPca6g==
Message-ID: <sashiko-outbox-254036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/hwmon: propagate error codes from sensor
 readbacks
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-hwmon-propagate-errors-v1-1-8b66429176fb@tuta.io>
References: <20261207-hwmon-propagate-errors-v1-1-8b66429176fb@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:39:25 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau/hwmon: nouveau_power_read() propagates overflow
  as non-errno
- [Low] drm/nouveau/hwmon: missing Fixes trailer for commit bfb96e4c344e
--

commit e706c52b6d506b0851cfddf1a12262793262ad9b
Author: Jakub Ludera <jakub_ludera@tuta.io>

> drm/nouveau/hwmon: propagate error codes from sensor readbacks
>
> The nvkm sensor readback helpers (nvkm_therm_temp_get(),
> nvkm_therm_fan_sense(), nvkm_volt_get(), therm->fan_get(), and
> nvkm_iccsense_read_all()) all return negative errno values on failure.
>
> Currently, nouveau_temp_read() and nouveau_in_read() store the negative
> error code directly into *val while still returning 0, and the fan,
> PWM, and power read callbacks assign the negative return value to *val
> without checking for errors. As a result, userspace receives bogus
> negative sensor readings instead of a proper sysfs read error.
>
> Check for negative return values across all sensor input readbacks and
> propagate the error code directly to the hwmon core.
>
> Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>

[Severity: Low]
This fixes a regression from the hwmon API conversion where the new
.read callbacks started storing negative error codes in *val instead of
returning them.  Should this include:

  Fixes: bfb96e4c344e ("drm/nouveau/hwmon: Remove old code, add .write/.rea=
d operations")

> diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/no=
uveau/nouveau_hwmon.c
> index 726397ab035d2..a3787939c3f01 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c

[ ... ]

> @@ -505,7 +518,10 @@ nouveau_power_read(struct device *dev, u32 attr, int=
 channel, long *val)
>  	case hwmon_power_input:
>  		if (drm_dev->switch_power_state !=3D DRM_SWITCH_POWER_ON)
>  			return -EINVAL;
> -		*val =3D nvkm_iccsense_read_all(iccsense);
> +		ret =3D nvkm_iccsense_read_all(iccsense);
> +		if (ret < 0)
> +			return ret;
> +		*val =3D ret;
>  		break;

[Severity: Medium]
Can this propagate a non-errno negative value from
nvkm_iccsense_read_all() to read(2)?

nvkm_iccsense_poll_lane() reads the two's-complement shunt register
without sign-extending it and multiplies in 32-bit signed int:

drivers/gpu/drm/nouveau/nvkm/subdev/iccsense/base.c:nvkm_iccsense_poll_lane=
() {
    ...
	vshunt >>=3D shunt_shift;
	vbus >>=3D bus_shift;

	return vbus * vshunt * lsb / shunt;
}

On an INA3221 at 12 V (vbus =3D 1500, lsb =3D 320), a -1 LSB shunt offset
(0xfff8 -> vshunt =3D 8191) overflows INT_MAX to a large negative number
below -MAX_ERRNO (-4095), which nvkm_iccsense_read_all() returns
directly.

Previously nouveau_power_read() stored that value in *val and returned
0.  Returning ret directly passes a value below -MAX_ERRNO through
hwmon_attr_show() -> sysfs_kf_seq_show() to userspace read(2), breaking
the syscall ABI since libc does not map values below -4095 to errno.

Sign-extending vshunt and using 64-bit arithmetic in
nvkm_iccsense_poll_lane() (or checking that ret is a valid errno before
returning it) would avoid propagating non-errno values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-hwmon-prop=
agate-errors-v1-1-8b66429176fb@tuta.io?part=3D1
