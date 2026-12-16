Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C38606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9zi7bFE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7D3511283B;
	Wed, 16 Dec 2026 12:41:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2D8311283B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:41:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64DFD400E5;
 Wed, 16 Dec 2026 12:41:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020401F00936;
 Wed, 16 Dec 2026 12:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797424890;
 bh=YP6dE8UCgCkBpeton9naCSHjsb8IQtfhDUTzdKrfqG4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m9zi7bFEguBKVM/vpkffivp5YU9JKI1dlRK5fa4pwo44UeHqAwGacWTkRWnVo9puk
 1z2RrLNjEJFBzaA4o2b+QLJo6OtSxnmCtLyI+nn/3gUp3A6Oi0B1mfHDijFUsmD0YY
 fHL1n3aX3QtKtbkZ8ipZ1ThEJS+/neKJOspbpcuUt6PT0PsRI2ZCSjoMek15u0gXr+
 pzvUej4Br2tOZ2t8haU4VLUzvdR0m1gkB+QvUjEgM7PibPaMRzZRot7F9JmVYAY4Bk
 nOqAlaScfE7AuGVmvYrHxcE2IwotLKuxu6hEvtQ3kHh5CIs0A9sSqKHtFQAi4e5flL
 Zi0KZm6sZ4AsQ==
Message-ID: <sashiko-outbox-273027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:41:29 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panthor: unreachable arch >=3D 14 guard in
  panthor_hw_sysc_alloc_disabled()
--

commit a0de7700a6058c6730cb23ecc8a751f1f3a57779
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

drm/panthor: Support disabling system cache allocation

This commit adds a sysc_alloc_disabled flag to struct panthor_soc_data
and programs all GPU_SYSC_ALLOC registers to NEVER_ALLOC before L2
power-on on GPU architectures 11.0.3 to 13.x.

> diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panth=
or/panthor_hw.h
> index 8d61a1099aa5e..ae4b3d1d53c64 100644
> --- a/drivers/gpu/drm/panthor/panthor_hw.h
> +++ b/drivers/gpu/drm/panthor/panthor_hw.h

[ ... ]

> @@ -105,6 +107,35 @@ static inline bool panthor_hw_is_devfreq_disabled(st=
ruct panthor_device *ptdev)
>  	return data->devfreq_disabled;
>  }
> =20
> +static inline bool panthor_hw_has_sysc_alloc(struct panthor_device *ptde=
v)
> +{
> +	const struct panthor_gpu_id *gpu_id =3D &ptdev->gpu_id;
> +
> +	/*
> +	 * SYSC_ALLOC is available from arch 11.0.3 onwards, and is currently
> +	 * only programmed by panthor_gpu_l2_power_on() (arch < 14).
> +	 */
> +	return (gpu_id->arch_major >=3D 12 && gpu_id->arch_major < 14) ||
> +	       (gpu_id->arch_major =3D=3D 11 &&
> +		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >=3D 3));
> +}
> +
> +static inline bool panthor_hw_sysc_alloc_disabled(struct panthor_device =
*ptdev)
> +{
> +	const struct panthor_soc_data *data =3D ptdev->soc_data;
> +
> +	if (!data || !data->sysc_alloc_disabled)
> +		return false;
> +
> +	if (!panthor_hw_has_sysc_alloc(ptdev)) {
> +		drm_err_once(&ptdev->base,
> +			     "sysc_alloc_disabled is only supported on GPU architecture 11.0.=
3 to 13.x\n");
> +		return false;
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Can the arch_major < 14 check in panthor_hw_has_sysc_alloc() ever fail?

panthor_hw_sysc_alloc_disabled() is only called via
panthor_gpu_l2_power_on(), which panthor_hw_match[] binds strictly to
architectures 10 through 13.  Architectures 14 and 15 use
panthor_pwr_l2_power_on() instead and never reach this check.

If sysc_alloc_disabled is set on an architecture 14+ GPU, system-level
cache allocation is silently left enabled without emitting the intended
drm_err_once() message.  Validating soc_data->sysc_alloc_disabled in
panthor_hw_init() or panthor_pwr_l2_power_on() would make it reachable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216123226.1848=
422-1-cunyuan.liu@cixtech.com?part=3D2
