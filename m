Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7060606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1fIIK+/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08F3010FE23;
	Thu, 17 Dec 2026 04:45:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB5810FE23
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:45:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A72FC43699;
 Thu, 17 Dec 2026 04:45:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733781F00936;
 Thu, 17 Dec 2026 04:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797482723;
 bh=J7VQ/odD0NqlQjfxZRleGrmueTgP5fiofKV/PrdSpjM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=m1fIIK+/gPYaCXye85IdpFdM5SllCEql/30ZQe/1kpeWjwvnWLzhIcOAsIu6hLi0e
 QX3GIykkk8tg/CtNlgW/2pQTeTVvdx8aSInObBkIUwUvAdLcJuoPvFCkOD90VtAJbS
 DhyW0xDp6265d4cA9NZcC5L5mGNqi0dWvGaKsjZ9x1tiwexEgwe6NxkwDFxTJXt/gD
 Ntvi/Ynn6b4479xYC4frW1xrgDdlPQyHQJ/tctskH2qX+FvOQr3Eij17NHFmOB/gQA
 9clevS/rp0mMH/zikdE0CdX3BDy/BxOU/GDQeqlJ2ZU0Tf7qnH+RNowizYXKjnx4he
 3KXULHTZzZbNQ==
Message-ID: <sashiko-outbox-274475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/edid: Don't prefer reduced blanking for standard
 timings on EDID < 1.4
To: "Eriksen Xie" <xiaolu.xie@intel.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217043148.1355264-1-xiaolu.xie@intel.com>
References: <20261217043148.1355264-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:45:23 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/edid: drm_mode_std() ignores unspecified max pixel clock
  in range limits
- [Low] drm/edid: missing Fixes trailer for introducing commit
  f6e252bac45c
- [Low] drm/edid: missing revision >=3D 1 guard in add_standard_modes()
- [Low] drm/edid: redundant DMT lookup and alloc/free cycle in
  drm_mode_std()
--

commit 6162430a77a2f78ea9a49f0f72cbabcd5841d4ad
Author: Eriksen Xie <xiaolu.xie@intel.com>

> drm/edid: Don't prefer reduced blanking for standard timings on EDID < 1.4
>
> drm_monitor_supports_rb() can only read the reduced blanking flag from
> the range limits descriptor on EDID 1.4. For older EDIDs it just assumes
> that every digital sink supports reduced blanking.
>
> drm_mode_std() uses that to prefer the reduced blanking variant of a
> standard timing. The preference was added by
> commit f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduc=
ed-blanking modes")
> and only took effect once
> commit 383a6d5fdd9a ("drm/edid: Add the reduced blanking DMT modes to the=
 DMT list")
> added the RB entries to the DMT table.
>
> As a result a sink that lists, for example, 1920x1200@60 as a standard
> timing (DMT 0x45, 193.25 MHz) gets DMT 0x44 (154.0 MHz, RB) instead,
> even if its EDID is 1.3 with only GTF range limits and never claims RB
> support. 1680x1050@60 and 1280x800@60 are replaced the same way. A DELL
> P2715Q (EDID 1.3) is one such sink.
>
> The EDID of that DELL P2715Q (edid-decode: EDID 1.3, standard timings
> include DMT 0x45 1920x1200@60, GTF range limits 29-75 Hz V, 31-140 kHz H,
> max dotclock 600 MHz, no reduced blanking flag):
>
>     00 ff ff ff ff ff ff 00 10 ac ce 40 4c 35 33 32
>     1d 1b 01 03 80 3c 22 78 ea ee 95 a3 54 4c 99 26
>     0f 50 54 a5 4b 00 d1 00 d1 c0 b3 00 a9 40 81 80
>     81 00 71 4f 01 01 b8 ce 00 50 f0 70 5a 80 18 10
>     8a 00 55 50 21 00 00 1e 00 00 00 ff 00 34 30 46
>     48 46 37 37 48 32 33 35 4c 0a 00 00 00 fc 00 44
>     45 4c 4c 20 50 32 37 31 35 51 0a 20 00 00 00 fd
>     00 1d 4b 1f 8c 3c 00 0a 20 20 20 20 20 20 01 ff
>     02 03 3b f1 55 61 60 5f 5e 5d 10 1f 20 05 14 04
>     13 12 11 03 02 16 15 07 06 01 23 09 1f 07 83 01
>     00 00 6d 03 0c 00 10 00 00 3c 20 00 60 03 02 01
>     67 d8 5d c4 01 78 c8 00 e2 0f 03 08 e8 00 30 f2
>     70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 04 74 00
>     30 f2 70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 02
>     3a 80 18 71 38 2d 40 58 2c 45 00 55 50 21 00 00
>     1e 00 00 00 00 00 00 00 00 00 00 00 00 00 00 43
>
> Where the support is only a guess, keep the plain DMT mode if it is
> within the sink's range limits and only fall back to the reduced
> blanking mode when it is not, or when there is no range limits
> descriptor. That keeps RB for sinks that need it to fit their pixel
> clock limit. EDID 1.4 sinks that explicitly declare reduced blanking are
> unchanged.
>
> Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>

[Severity: Low]
This fixes a bug introduced by commit f6e252bac45c ("drm/edid: Allow
drm_mode_find_dmt to hunt for reduced-blanking modes").  Should this
include:

  Fixes: f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduc=
ed-blanking modes")

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..bb4c3ac4056c7 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -3536,6 +3545,21 @@ static struct drm_display_mode *drm_mode_std(struc=
t drm_connector *connector,
> =20
>  	/* check whether it can be found in default mode table */
>  	if (drm_monitor_supports_rb(drm_edid)) {
> +		/*
> +		 * Before EDID 1.4 reduced blanking support is only guessed, so
> +		 * don't let the guess replace the timing the sink listed: keep
> +		 * the plain DMT mode if it is within the sink's range limits.
> +		 */
> +		if (range && drm_edid->edid->revision < 4) {
> +			mode =3D drm_mode_find_dmt(dev, hsize, vsize,
> +						 vrefresh_rate, false);
> +			if (mode) {
> +				if (mode_in_range(mode, drm_edid, range))
> +					return mode;

[Severity: Medium]
What happens when the monitor range limits descriptor leaves the maximum
pixel clock unspecified (byte 9 is 0 or 255)?

range_pixel_clock() returns 0 in that case, and mode_in_range() skips the
pixel clock check whenever max_clock is 0.  Since plain and RB 60 Hz DMT
pairs have the same vsync and nearly identical hsync, mode_in_range()
accepts the higher-clock plain DMT mode (for example 1920x1200@60 at
193.25 MHz instead of 154.0 MHz RB), which can exceed a single-link DVI
pixel clock limit and fail modeset.  Requiring range_pixel_clock() to be
non-zero before preferring the plain DMT mode would preserve the RB
fallback for those sinks.

> +				drm_mode_destroy(dev, mode);
> +			}
> +		}
> +
>  		mode =3D drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate,
>  					 true);
>  		if (mode)

[Severity: Low]
Can this avoid freeing and reallocating the plain DMT mode when no RB
variant exists?

If mode_in_range() fails for a mode without an RB entry (such as
1920x1080@60), drm_mode_destroy() frees the newly allocated mode, the RB
lookup returns NULL, and the fallback drm_mode_find_dmt(..., false)
immediately rescans drm_dmt_modes[] and reallocates the same mode.  A
timing not in drm_dmt_modes[] also scans the table twice with rb =3D false.
Keeping the plain mode across the RB lookup (or factoring a non-allocating
lookup helper out of drm_mode_find_dmt()) would avoid both the duplicate
scan and the extra allocation.

[ ... ]

> @@ -4110,10 +4144,15 @@ static int add_standard_modes(struct drm_connecto=
r *connector,
>  		.drm_edid =3D drm_edid,
>  	};
> =20
> +	/* Only EDID < 1.4 needs the range limits, see drm_mode_std() */
> +	if (drm_edid->edid->revision < 4)
> +		drm_for_each_detailed_block(drm_edid, find_range_limits,
> +					    &closure);

[Severity: Low]
Should this also require drm_edid->edid->revision >=3D 1?

Display descriptors such as EDID_DETAIL_MONITOR_RANGE were introduced in
EDID 1.1, not EDID 1.0 (revision 0).  The other display-descriptor walks
in this file, including do_standard_modes() right below in
add_standard_modes() and add_inferred_modes(), all guard on revision >=3D 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217043148.1355=
264-1-xiaolu.xie@intel.com?part=3D1
