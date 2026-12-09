Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EF5606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtdbpUCu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEB2A10E4C4;
	Wed,  9 Dec 2026 04:00:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66BA710E4C4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:00:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F3DC740E29;
 Wed,  9 Dec 2026 04:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76A01F00A11;
 Wed,  9 Dec 2026 04:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796788822;
 bh=G/5KxJI+hiJMd9GTW7ITJyYHPgmJnr4oxMY0bvt81r4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WtdbpUCuQrCeaGoGMqDNkcmKXbDoSi51fIinPyIT1bkj9yjFxLIbGxu/HGcA4Yz0P
 +i/nkl0zU4Kq7hlP3eqY58gYqWH6y2RC6ui4CkXgomgRGclrf9jOPOvDzC3BYGux1b
 thg5QBnS3CA/9GPGV5v9uQSvhJNRKQdsp+rnBiuqG8h9O3FPjhUV9t07MslzpAcqVZ
 wEYwEyO5nSn56QvTNCEf74msqXMIdPnE74Ko+S000rXD2B9U8KJwAITQ8rouKujSSm
 kL9ZGSc25pAUjh7NlyBwzyzH7rGRFBbra3aPWhVlzDR/QCiSKDlm/mrvdf10dsP087
 bJpLBybIyf6zg==
Message-ID: <sashiko-outbox-258009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/omap: reject one-line planes on interlaced managers
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209034517.18-1-shxzhaosr@163.com>
References: <20261209034517.18-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:00:22 +0000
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
- [Medium] drm/omap: userspace-triggerable WARN_ON_ONCE in
  dispc_ovl_setup_common()
--

commit 4339f03f7c96a7d5a01f4dac0b9fcfa26fa2757e
Author: Shirong Zhao <shxzhaosr@163.com>

drm/omap: reject one-line planes on interlaced managers

This commit rejects planes with a destination height below two on interlaced
modes in omap_plane_atomic_check() and adds a WARN_ON_ONCE() guard in
dispc_ovl_setup_common() when the adjusted input or output height is zero.

> diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdr=
m/dss/dispc.c
> index 2a23b4c59c29f..29a1a03e0eb8d 100644
> --- a/drivers/gpu/drm/omapdrm/dss/dispc.c
> +++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
> @@ -2625,6 +2625,9 @@ static int dispc_ovl_setup_common(struct dispc_devi=
ce *dispc,
>  			pos_y /=3D 2;
>  			out_height /=3D 2;
> =20
> +			if (WARN_ON_ONCE(!in_height || !out_height))
> +				return -EINVAL;
> +
>  			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
>  				in_height, pos_y, out_height);
>  		}

[Severity: Medium]
Can userspace trigger this WARN_ON_ONCE() with a sub-pixel source height?

On an interlaced mode, a plane with src_h =3D 0x8000 and crtc_h =3D 2 has a
vertical scale of 0x4000, which passes drm_atomic_helper_check_plane_state()
and the new crtc_h < 2 check in omap_plane_atomic_check().

At commit time, omap_framebuffer_update_scanout() truncates state->src_h >>=
 16
to zero, so dispc_ovl_setup_common() sees in_height =3D=3D 0 and fires the
warning.

Before this patch, dispc_ovl_calc_scaling() rejected this silently with
-EINVAL.  Now userspace can trigger a kernel warning and panic systems
configured with panic_on_warn=3D1.

Rejecting sub-pixel source dimensions (src_w < (1 << 16) or src_h < (1 << 1=
6))
in omap_plane_atomic_check() would catch these planes (including rotated on=
es)
at check time and keep this warning unreachable from userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209034517.18-1=
-shxzhaosr@163.com?part=3D1
