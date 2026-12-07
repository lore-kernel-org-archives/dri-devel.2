Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C64606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMJiOMGB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E743710E5AB;
	Mon,  7 Dec 2026 14:33:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEA4210EA55
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:33:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE7BB6219E;
 Mon,  7 Dec 2026 14:33:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789951F00A11;
 Mon,  7 Dec 2026 14:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796654027;
 bh=OTvQivE1lIrBHqLkMwCiocluJM51ndc++sCYOn9ROT4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BMJiOMGByIbr857vU7jD9M20QcZ90LKy4U6OdRjih7+Oy8/cP4ptlLLUhkprzcqVQ
 pE0vBoFTCtbnj5BNowbG/4xxwNe5tUDLSWJ7Myq8pkg7ix+wMogXK/G3dlUR96+3T1
 2lDXAX7jWMd5KSIXT2soV5L0FbndD0yJynWiRaJJF4nm/F+Y/PVIiGdMSyEXplURgc
 Gs+TlAINkULP+920atKMMaYByHxH+WM8YUcdhDRDVod4yLVLNeUpwoZJJfFyM+QK3G
 ozhfWtFa/CMcQisEvSLU2DGoljyNYZKmGxK80TiKAV3a2jcnm+JkSWxtVaNMmwiXYh
 0APhLlpIA/zBQ==
Message-ID: <sashiko-outbox-254253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/nouveau/hwmon: propagate error codes from sensor
 readbacks
To: "Jakub Ludera" <jakub_ludera@tuta.io>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-hwmon-propagate-errors-v2-1-9e2244403140@tuta.io>
References: <20261207-hwmon-propagate-errors-v2-1-9e2244403140@tuta.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:33:47 +0000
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
- [Medium] drm/nouveau/hwmon: nouveau_power_read() leaks overflowed
  values as errnos
- [Low] drm/nouveau/hwmon: commit log omits MAX_ERRNO guard in
  nouveau_power_read()
--

commit 928d586ff2786c18bcf1ec1feda6f6246cc05207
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
> Fixes: bfb96e4c344e ("drm/nouveau/hwmon: Remove old code, add .write/.rea=
d operations")
> Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>

[Severity: Low]
Should the commit message explain the ret < -MAX_ERRNO check in
nouveau_power_read()?  The rationale for translating overflowed values
from nvkm_iccsense_read_all() to -EIO is only in the v2 changelog below
the --- line, which is stripped when the patch is applied.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/no=
uveau/nouveau_hwmon.c
> index 726397ab035d2..cf20b05145161 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c

[ ... ]

> @@ -505,7 +519,12 @@ nouveau_power_read(struct device *dev, u32 attr, int=
 channel, long *val)
>  	case hwmon_power_input:
>  		if (drm_dev->switch_power_state !=3D DRM_SWITCH_POWER_ON)
>  			return -EINVAL;
> -		*val =3D nvkm_iccsense_read_all(iccsense);
> +		ret =3D nvkm_iccsense_read_all(iccsense);
> +		if (ret < -MAX_ERRNO)
> +			return -EIO;
> +		if (ret < 0)
> +			return ret;
> +		*val =3D ret;
>  		break;
>  	case hwmon_power_max:
>  		*val =3D iccsense->power_w_max;

[Severity: Medium]
Can overflowed values from nvkm_iccsense_read_all() still bypass the
-MAX_ERRNO guard and be propagated as kernel-internal errnos?

nvkm_iccsense_poll_lane() computes vbus * vshunt * lsb / shunt in 32-bit
signed int, and nvkm_iccsense_read_all() accumulates result +=3D res across
rails without overflow checks.  Either overflow can wrap into
[-MAX_ERRNO, -1] ([-4095, -1]), passing straight through to hwmon/sysfs.

If the wrapped value lands in [-MAX_ERRNO, -512], it leaks internal codes
like -ERESTARTSYS without a pending signal, and -529 (-EIOCBQUEUED) hits
BUG_ON(ret =3D=3D -EIOCBQUEUED) in new_sync_read().  Valid high-power readi=
ngs
that overflow 32-bit arithmetic are also silently turned into -EIO.

Fixing the overflow at the source with 64-bit arithmetic in
nvkm_iccsense_poll_lane() and an INT_MAX check in nvkm_iccsense_read_all()
would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-hwmon-prop=
agate-errors-v2-1-9e2244403140@tuta.io?part=3D1
