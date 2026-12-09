Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B63606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 03:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNZaNt2f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E21B10E32F;
	Wed,  9 Dec 2026 03:34:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A63D910E32F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5711A419B0;
 Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EA51F0092B;
 Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796787265;
 bh=h125yO5k2BtncLO69sD21mlV3Fbd6/TYIAzqx5KkjYI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BNZaNt2fi0ngPEYMW607KnZfzCJyqUlDseozQiw/Pt9wyaCPsIC/1cExOnWdhPjTy
 iIdEx4OipRmeNRdCXl0eux46siA8G+8NeT2jrAduuuu//nnxilOc8OlbRLLnCymr/q
 BCAew3MQKj+GhIiGStUP5+eBRYrmFXLsf5EuPwX6EveR2SGxKc2wfoyBYjuYZfFO5C
 SyyDvPKKUjfJAVlJrOJ6drYJ3FQpv3kfshASdwHDU4Wwn60gCkdI9G+241OhY+aXnN
 tiAbvrA2ETiJh0VAVl1/OQbw0MiEWx1/NHYdZQ3ZmTk0oDAu2YRbEpqA7+4V6idbUV
 XW73f74k+hRkA==
Message-ID: <sashiko-outbox-257975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/rockchip: vop: avoid divide-by-zero and shift UB
 in scaler helpers
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209032252.36-1-shxzhaosr@163.com>
References: <20261209032252.36-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:34:24 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/rockchip: vop2: signed left-shift UB in vop2_post_config()
--

commit 94f87a052381607743477c004d5036c4afc4cd21
Author: Shirong Zhao <shxzhaosr@163.com>

drm/rockchip: vop: avoid divide-by-zero and shift UB in scaler helpers

This commit adds bounds checks and u32 clamping to scl_cal_scale() and
scl_cal_scale2() to avoid dividing by zero when dst < 2 and left-shifting
negative values when src < 2.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h b/drivers/gpu/dr=
m/rockchip/rockchip_drm_vop.h
> index f04c9731ae7bf..679777f9bfe54 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.h
> @@ -355,12 +355,31 @@ enum vop_pol {

[ ... ]

>  static inline uint16_t scl_cal_scale2(int src, int dst)
>  {
> -	return ((src - 1) << 12) / (dst - 1);
> +	u32 fac;
> +
> +	/* must precede the dst < 2 test: a 1x1 plane is a 1:1 scale */
> +	if (src =3D=3D dst)
> +		return 1 << SCL_FT_DEFAULT_FIXPOINT_SHIFT;
> +	if (dst < 2)
> +		return 0xffff;

[Severity: Low]
Does returning 0xffff from scl_cal_scale2() introduce a signed left-shift
undefined behavior regression in vop2_post_config()?

drivers/gpu/drm/rockchip/rockchip_drm_vop2.c:vop2_post_config() {
	...
	vsize =3D rounddown(vsize, 2);
	...
	val =3D scl_cal_scale2(vdisplay, vsize) << 16;
	...
}

When a custom mode sets crtc_vdisplay to 1, vsize rounds down to 0 and
scl_cal_scale2(1, 0) now returns 0xffff instead of 0.  Because uint16_t
promotes to signed int before << 16, shifting 0xffff left by 16 shifts 1
into the sign bit and triggers a UBSAN shift-out-of-bounds splat.

Casting the scl_cal_scale2() result to u32 before shifting in
vop2_post_config() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209032252.36-1=
-shxzhaosr@163.com?part=3D1
