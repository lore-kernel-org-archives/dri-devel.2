Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNdxftn6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D991E10EB73;
	Tue, 15 Dec 2026 15:18:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B28B10EB73;
 Tue, 15 Dec 2026 15:18:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EA46E43A80;
 Tue, 15 Dec 2026 15:18:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7ECF1F00936;
 Tue, 15 Dec 2026 15:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347883;
 bh=oMCDLCVFzTdUOnjc5TN44EnvBUp0Zp3q9EBIc7Lb/BQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iNdxftn6XZK8eFOH6VbLf/oAxyLuT1QeruFZtCDAGCLxzwtXe8/fUZGmL4W2NziSm
 hIlePPo9ZGzC3gjCizdcT84BOr5I1Uk/KbmzAY19Zrb4yEiw6BRCTTgEe8HpD0ITkp
 IU/pO3rRME9RfMJ5aPh5nB7KHF2nVxH1mdNI74RIHmuz4mp1UxDLxPNjAeVXU2OaEw
 zj1OhnkgHio2U9lf69L8TCzyhjrP5/mkcWqvr4U7q75BEHJSFWvTKmKqre7/T5/n4A
 vYHF985kGKq1um4uD7JM8IKO5OEX9LyNtEOJ6RMoapg2YGJ26M67nwlpOfBZlY+Ph3
 erM1X+thFuDeg==
Message-ID: <sashiko-outbox-270931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 09/11] drm/i915/cursor: Program the cursor tone mapping
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-10-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-10-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:18:03 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/cursor: stale CUR_COLOR_CTL on legacy fastpath
  cursor re-enable
--

commit c768e0624bccd6383f4a0bee7db45cc88b4d8862
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/cursor: Program the cursor tone mapping

This commit adds intel_color_load_cursor_tone_map() to program
CUR_COLOR_CTL on DISPLAY_VER >=3D 12 from the cursor multiplier colorop
state, and calls it from intel_color_cursor_program_pipeline().

> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm=
/i915/display/intel_color.c
> index 97ec07ae6d89d..54bd4309d64f2 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -4000,6 +4000,25 @@ intel_color_load_cursor_csc_matrix(struct intel_ds=
b *dsb,
>  			   coeffs[8] << 16);
>  }
> =20
> +static void
> +intel_color_load_cursor_tone_map(struct intel_dsb *dsb,
> +				 const struct intel_plane_state *plane_state)
> +{
> +	struct intel_display *display =3D to_intel_display(plane_state);
> +	enum pipe pipe =3D to_intel_plane(plane_state->uapi.plane)->pipe;
> +	u32 val =3D 0;
> +
> +	if (DISPLAY_VER(display) < 12)
> +		return;
> +
> +	/* The factor is U0.10, the multiplier is in [0, 1.0) in S31.32 */
> +	if (plane_state->hw.tm_enable)
> +		val =3D CUR_TONE_MAP_ENABLE |
> +			CUR_TONE_MAP_FACTOR(plane_state->hw.tm_multiplier >> 22);
> +
> +	intel_de_write_dsb(display, dsb, CUR_COLOR_CTL(display, pipe), val);
> +}

[Severity: Medium]
Can CUR_COLOR_CTL retain stale tone mapping when a cursor is re-enabled
through the legacy cursor fastpath?

If a visible cursor with tone mapping enabled is moved off-screen (with
its framebuffer still attached) and its COLOR_PIPELINE is cleared while
invisible, i9xx_cursor_update_arm() skips
intel_color_cursor_program_pipeline() and leaves CUR_COLOR_CTL set.

Moving the cursor back on-screen via DRM_IOCTL_MODE_CURSOR hits the
fastpath in intel_legacy_cursor_update() since uapi.color_pipeline is
NULL (even with commit "drm/i915/cursor: Use the slow path for legacy
updates with a color pipeline").

Unlike intel_plane_atomic_calc_changes(), the fastpath never sets
need_color_update on a !visible -> visible transition, so
i9xx_cursor_update_arm() skips intel_color_cursor_program_pipeline()
again and re-enables the cursor with stale tone mapping active.

Unlike MCURSOR_CSC_ENABLE in CURCNTR, CUR_TONE_MAP_ENABLE lives only in
CUR_COLOR_CTL.  Setting need_color_update when visibility changes in
intel_legacy_cursor_update() would ensure CUR_COLOR_CTL is reprogrammed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D9
