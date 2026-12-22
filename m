Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E67606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deM1xU6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9052610E5F6;
	Tue, 22 Dec 2026 18:47:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45E7A10E5F6;
 Tue, 22 Dec 2026 18:47:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 004764382B;
 Tue, 22 Dec 2026 18:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AD81F000DA;
 Tue, 22 Dec 2026 18:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965222;
 bh=nrBrBvEZu8jY9RdicgHJhwuPCqGtFZrYbKgYc9RAdPk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=deM1xU6yK0FYXGu7QxkXEK1jI3rZAliYBjxpxtpM0Dk6E669qTpBkH5a4LsO2n7WW
 CxROMuYeKeQP3tsXgM010BqGkfxG0WpXYBQB6nZVOALg2/G8BvyV3c0mSzn1DpTcxo
 do3zZ589ldKfJi0dLzJHTJIS8RgG0DUoY+jyc2SGsdlGLgNIWxLuiqF7CiPkRNyJUC
 LfYTRBhHjJxphVkPXDLq7K9jS1mUQ3VQZoSq5RvKvHWm/8ProqnfCx+p7VNZVeXzVW
 1kBwI5p9Id4mgThWnEskRM0a3i0S1hdmxRD+rBk663TO+BbUOmKBO2U8NvzmJyu2tQ
 PqYlO5Gu2grkg==
Message-ID: <sashiko-outbox-284843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/20] drm/i915/alpm: Program LTTPR count for DP 2.1
 ALPM
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-15-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-15-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:47:02 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: intel_dp_update_lttpr_count() writes zero or stale
  LTTPR count
--

commit bd54c888fb60b67f696297d1179e58d1a5c58332
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Program LTTPR count for DP 2.1 ALPM

This commit writes the total LTTPR count to DPCD DP_TOTAL_LTTPR_CNT before
link training on DP links and programs the LTTPR count into ALPM_CTL2 on
display version 20 and newer.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..1226ff9c83a38 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -2279,6 +2279,24 @@ intel_dp_128b132b_link_train(struct intel_dp *inte=
l_dp,
>  	return passed;
>  }
> =20
> +static void intel_dp_update_lttpr_count(struct intel_dp *intel_dp)
> +{
> +	u8 val;
> +
> +	/*
> +	 * Program only for DP and return if LTTPR revision is less than 0x20
> +	 * where 0:3 represents minor rev and 4:7 represent major rev
> +	 */
> +	if (intel_dp_is_edp(intel_dp) ||
> +	    intel_dp->lttpr_common_caps[0] < 0x20)
> +		return;
> +
> +	val =3D intel_dp->lttpr_common_caps[DP_PHY_REPEATER_CNT -
> +					  DP_LT_TUNABLE_PHY_REPEATER_FIELD_DATA_STRUCTURE_REV];
> +	if (drm_dp_dpcd_write_byte(&intel_dp->aux, DP_TOTAL_LTTPR_CNT, val) < 0)
> +		lt_dbg(intel_dp, DP_PHY_DPRX, "Failed to write total LTTPR count\n");
> +}

[Severity: Medium]
Can intel_dp_update_lttpr_count() write zero or a stale value to
DP_TOTAL_LTTPR_CNT when no non-transparent LTTPRs are active?

When intel_dp_init_lttpr_phys() falls back to transparent mode,
intel_dp_reset_lttpr_count() zeroes only DP_PHY_REPEATER_CNT and leaves
lttpr_common_caps[0] >=3D 0x20 intact.  If intel_dp_read_dprx_caps() fails,
lttpr_common_caps also retains stale data from a previously connected sink.

intel_dp_start_link_train() clamps errors to lttpr_count =3D 0 and still ca=
lls
intel_dp_update_lttpr_count(), writing 0x00 or a stale count to
DP_TOTAL_LTTPR_CNT.  This can misconfigure LTTPR state or break link traini=
ng
on docks that reject LTTPR DPCD writes when no LTTPRs are active.

Passing lttpr_count from intel_dp_start_link_train() and returning early
when lttpr_count <=3D 0 would avoid these writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D14
