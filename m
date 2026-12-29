Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80486606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5mfOjoO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E910410F8F5;
	Tue, 29 Dec 2026 20:52:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB6C210F8F5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:52:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B525F400E2;
 Tue, 29 Dec 2026 20:52:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868FA1F000DE;
 Tue, 29 Dec 2026 20:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798577531;
 bh=bAy7WPN0icIqEYiIf++Blh5VE7DMjeNA7gUhRwsHjjk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=I5mfOjoOVgLKXWSo0Dr7MGK+rI92pud/dRlbB7P56JzF1xjXmrJtbpPPr7c3brzj4
 Z/i+fRm825JoyDHGe3gfzaHdw0JaPgeWFG6oNaPxc2+1w1srmmp3tjVMO3rVRsSLqm
 rbIMwDFLt5FSug/LR/tKf2U1ivHjDOKQkh6CPy4Z62vsI97bqX/V23GW3WYOXS8HSh
 Ffg8lNdM6nWWmki3RITiL7rKrXA36Wa96yxaem4lQhDPEzLNFM3zsfe01FKH0I9v0K
 PI2+lrEZ33Gz1cKYoYeEktP6RkDzsts77bys2/IaJb+PRXYnaes/o94HT9Y+RArQIw
 JYc/MwxM4BkVA==
Message-ID: <sashiko-outbox-292085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] drm/nouveau/kms/nv50-: reject DP modesets the
 link can't carry
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-relink-v2-2-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-2-7dd29fe01bb8@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:52:11 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau: 32-bit overflow in nv50_outp_atomic_fix_depth()
  bypasses check
- [Medium] drm/nouveau: nv50_outp_atomic_check_view() flips mode_changed
  on PIOR DP DPMS
--

commit 75c5beac7963f8d4c73c9b115abaa279b14b5864
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau/kms/nv50-: reject DP modesets the link can't carry

This commit changes nv50_outp_atomic_fix_depth() to return false when a DP
mode still exceeds the link capacity at 6 bpc, and has
nv50_outp_atomic_check() fail the modeset with -EINVAL except on plain DPMS
changes or duplicated state restores during resume.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Link: https://lore.kernel.org/all/20261123163407.637423-1-frederic.mahe@cir=
ad.fr/

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 74a7f01bcc6b0..cfccb80bc2e50 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -389,17 +390,26 @@ nv50_outp_atomic_fix_depth(struct drm_encoder *enco=
der, struct drm_crtc_state *c
>  		asyh->or.bpc =3D min_t(u8, asyh->or.bpc, 10);
> =20
>  		/* reduce the bpc until it works out */
> -		while (asyh->or.bpc > 6) {
> +		for (;;) {
>  			mode_rate =3D DIV_ROUND_UP(mode->clock * asyh->or.bpc * 3, 8);
>  			if (mode_rate <=3D max_rate)
>  				break;
> =20
> +			if (asyh->or.bpc <=3D 6) {
> +				drm_dbg_kms(encoder->dev,
> +					    "[ENCODER:%d:%s] mode needs %u kB/s, link carries %u kB/s\n",
> +					    encoder->base.id, encoder->name, mode_rate, max_rate);
> +				return false;
> +			}
> +
>  			asyh->or.bpc -=3D 2;
>  		}

[Severity: High]
Can mode->clock * asyh->or.bpc * 3 overflow 32-bit int and bypass this
check?

drm_mode_convert_umode() allows userspace mode->clock values up to INT_MAX.
A mode with mode->clock =3D 536870912 at 8 bpc wraps mode->clock *
asyh->or.bpc * 3 to 0, yielding mode_rate =3D 0 and passing mode_rate <=3D
max_rate even when max_rate is 0.

On a connected DP output, nouveau_dp_train() hits the same 32-bit overflow
in khz * bpc * 3, so training succeeds with min_rate =3D 0.  Then
nv50_sor_dp_watermark_sst() wraps 32-bit asyh->mode.clock * 1000 to 0 and
triggers a kernel divide-by-zero in div_u64().

Computing mode_rate with DIV_ROUND_UP_ULL() in 64-bit arithmetic and
rejecting mode->clock <=3D 0 (along with widening the matching 32-bit clock
math in nouveau_dp_train() and pixel clock programming) would prevent the
bypass.

[ ... ]

> @@ -441,8 +451,15 @@ nv50_outp_atomic_check(struct drm_encoder *encoder,
>  	if (crtc_state->mode_changed || crtc_state->connectors_changed)
>  		asyh->or.bpc =3D nv50_outp_bpc(connector);
> =20
> -	/* We might have to reduce the bpc */
> -	nv50_outp_atomic_fix_depth(encoder, crtc_state);
> +	/* We might have to reduce the bpc.  If the link can't carry the mode
> +	 * at all, fail a modeset, but neither a plain DPMS on, which userspace
> +	 * expects to always succeed, nor the restore of a duplicated state on
> +	 * resume, which is a modeset from the reset state.
> +	 */
> +	if (!nv50_outp_atomic_fix_depth(encoder, crtc_state) &&
> +	    (crtc_state->mode_changed || crtc_state->connectors_changed) &&
> +	    !crtc_state->state->duplicated)
> +		return -EINVAL;
> =20
>  	return 0;
>  }

[Severity: Medium]
Can this reject plain DPMS commits on PIOR DP outputs?

On the initial modeset, nv50_pior_atomic_check() doubles
crtc_state->adjusted_mode.clock after nv50_outp_atomic_check().  On a
later plain DPMS toggle, mode_fixup() does not reset adjusted_mode from
mode, leaving adjusted_mode.clock doubled.

With a non-NULL nv_connector->native_mode, nv50_outp_atomic_check_view()
sees the clock mismatch in drm_mode_equal() and sets mode_changed =3D true.
If link capabilities have dropped below 6 bpc for the mode, this check
then fails the DPMS commit with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-relink-v2-0-7dd29fe01bb8@thelittleman.net?part=3D2
