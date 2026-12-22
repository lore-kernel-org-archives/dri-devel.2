Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A160606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6FTWcI4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9376110EB86;
	Tue, 22 Dec 2026 18:45:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A069510EB86;
 Tue, 22 Dec 2026 18:45:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD0CF6057A;
 Tue, 22 Dec 2026 18:45:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD1A1F000DA;
 Tue, 22 Dec 2026 18:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965106;
 bh=zIW0ICty42Q00YemWqLta01XLcQ9pYOzcLlHgEcRQDA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=G6FTWcI48cqNQlogeqffzmILCN/Gs+XgoaQnEeLqy64iSHf1ERivgo6nSWrDAqzMm
 bMn+vdBR2IL6cMT3bhHH0vYJh2lXsJsdZhwColkZseHYZ788Tk2iR7X34KkNbA7nPi
 q8lDZX8484hBEcnyzbYPz+FEJM5FAOXP7N4Bg7qSrUaJFCtstg1GiCFJ4jT9SWp8As
 SbeivbUPABTeeniUtrPgMnAJxLXoI/tX5O5A/RKH27lIgzmZBZVD3jRgpcKtYC8Tsv
 58Gw8oHrAzXJ+/RlOTU7nhQ+VOmqD/02gBLU8XUHgAwIeHq5vTf3enLB1TWBB0w10Y
 glyE+MaB87UOw==
Message-ID: <sashiko-outbox-284840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/20] drm/i915/alpm: Account for USB4 CL1 exit time
 in AUX-less wake time
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-12-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-12-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:45:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/alpm: silent 0 us fallback on USB4 CL1 exit time
  read error
- [Medium] drm/i915/alpm: stale ALPM state kept in
  intel_alpm_init_dpcd() on error
--

commit b1c92e3ec5ea66d818b68fa0be13f7f4a728932a
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Account for USB4 CL1 exit time in AUX-less wake time

This commit reads the USB4 CL1 exit time from the DP tunneling DPCD for
external sinks supporting AUX-less ALPM and adds it to the AUX-less wake
time calculation.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index 6f9a00defe863..8ebe6bd5b159c 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -50,6 +50,29 @@ static bool intel_alpm_source_supported(struct intel_d=
p *intel_dp)
>  	return intel_dp_is_edp(intel_dp) || DISPLAY_VER(display) >=3D 35;
>  }
> =20
> +/*
> + * With DP tunneling the USB4 CL1 exit time has to be accounted for in t=
he
> + * AUX-less wake time. Returns the exit time in us, 0 if the sink is not
> + * behind a DP tunnel.
> + */
> +static int read_usb4_cl1_exit_time(struct intel_dp *intel_dp)
> +{
> +	u8 val;
> +
> +	if (intel_dp_is_edp(intel_dp) ||
> +	    !intel_alpm_aux_less_wake_supported(intel_dp))
> +		return 0;
> +
> +	if (drm_dp_dpcd_read_byte(&intel_dp->aux, DP_TUNNELING_CAPABILITIES, &v=
al) < 0 ||
> +	    !(val & DP_TUNNELING_SUPPORT))
> +		return 0;
> +
> +	if (drm_dp_dpcd_read_byte(&intel_dp->aux, DP_USB4_CL1_EXIT_TIME, &val) =
< 0)
> +		return 0;
> +
> +	return (val & DP_USB4_CL1_EXIT_TIME_MASK) * 10;
> +}

[Severity: Medium]
Should a failed AUX read on DP_TUNNELING_CAPABILITIES or
DP_USB4_CL1_EXIT_TIME silently fall back to 0 us?

If either read fails on a tunneled USB4 sink, intel_alpm_init_dpcd() still
keeps DP_ALPM_AUX_LESS_CAP in intel_dp->alpm_dpcd with
alpm_usb4_cl1_exit_time set to 0.

_lnl_compute_aux_less_wake_time() then omits up to 630 us of USB4 CL1 exit
latency and under-programs ALPM_CTL_AUX_LESS_WAKE_TIME, risking ALPM wake
timeouts.  Propagating the read error or disabling AUX-less ALPM on failure
would avoid programming an insufficient wake time.

> +
>  int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
>  {
>  	u8 dpcd;
> @@ -63,6 +86,7 @@ int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
>  		return ret;
> =20
>  	intel_dp->alpm_dpcd =3D dpcd;
> +	intel_dp->alpm_usb4_cl1_exit_time =3D read_usb4_cl1_exit_time(intel_dp);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can intel_dp->alpm_dpcd and intel_dp->alpm_usb4_cl1_exit_time retain stale
values from a previous sink when reading DP_RECEIVER_ALPM_CAP fails?

intel_dp_detect() only clears these fields on connector_status_disconnected
and ignores the return value of intel_alpm_init_dpcd().  On a sink swap
across suspend/resume without an intervening disconnect, this early return
leaves the prior sink's ALPM caps and CL1 exit time in place for modesets.

Clearing both fields on entry to intel_alpm_init_dpcd() or on its error
path would prevent stale state from persisting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D11
