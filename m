Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D945C606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZELdkAe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482CE10E5BE;
	Wed, 23 Dec 2026 12:53:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 449FD10F127
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:53:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1847943DB7;
 Wed, 23 Dec 2026 12:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA001F000DA;
 Wed, 23 Dec 2026 12:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030409;
 bh=g+AwFAyBwXa5BrnflNAl0fFQxunYIag19flwj+HdYlM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZZELdkAe9If3Xe+EMqtwzBYxs64uYNp1kTvPTkk30ZjtLuBRgop0SAO4tROg6hFWE
 kioSgnCvY2KjdRtH0IQxSGVVwST7OBxtB0jb00dpUWbBsb91gMNTkibm4Y8IZ9IKOH
 ixBMbLiwdXKl6+5Qa9+fUepqiRmqkoh7Re7oBjWa91A/346l3yZzUqvOeK+pVfMKrF
 gx7V/+Zz/YMDF+3q+ehVkCcnhcQ/nrUvPjghXC9gQ4fJFM93lAimum/CS11zXlUrwp
 DpnR/gLcfRqQU43ZpmN3P+OTPLwiBOkGLO+N0VlnGpAz5QteF9Jz5gqwWhoAY4CDB/
 C58/o/hcllm3A==
Message-ID: <sashiko-outbox-286157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/27] drm/connector: hdmi: Add custom hook to filter
 FRL rates
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-7-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-7-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:53:28 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/hdmi: missing mode_changed check for FRL rate/lanes
--

commit abb2abae4c0891951072a871e641265816cc678b
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/connector: hdmi: Add custom hook to filter FRL rates

This commit adds an optional .frl_rate_valid() callback to struct
drm_connector_hdmi_funcs so drivers can constrain the negotiated FRL rate
range or supply a preferred FRL rate.

> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gp=
u/drm/display/drm_hdmi_state_helper.c
> index 19b174fd4b5ae..1074e1147ede6 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c

[ ... ]

> @@ -578,21 +580,36 @@ hdmi_clock_valid(const struct drm_connector *connec=
tor,
>  		if (ret)
>  			return MODE_CLOCK_HIGH;
> =20
> +		if (funcs && funcs->frl_rate_valid) {
> +			status =3D funcs->frl_rate_valid(connector, mode, min_frl_gbps,
> +						       max_frl_gbps, &pref_frl_gbps);
> +			if (status !=3D MODE_OK)
> +				return status;
> +		}
> +
> +		if (!frl_gbps_out)
> +			return MODE_OK;
> +
> +		if (pref_frl_gbps &&
> +		    hdmi_frl_config_from_bandwidth(pref_frl_gbps, &rate_per_lane, &lan=
es))
> +			pref_frl_gbps =3D 0;
> +
>  		/*
> -		 * Use the highest FRL bandwidth allowed by both source and sink,
> -		 * as the minimum one above is only an estimate that doesn't
> -		 * account for the FRL link layer overhead beyond the 16b/18b
> -		 * encoding.
> +		 * Unless the driver has a preference, use the highest FRL
> +		 * bandwidth allowed by both source and sink, as the minimum one
> +		 * above is only an estimate that doesn't account for the FRL
> +		 * link layer overhead beyond the 16b/18b encoding. A preferred
> +		 * rate is clamped to the offered range, as anything below
> +		 * cannot carry the mode, while anything above exceeds the
> +		 * source or sink capabilities.
>  		 */
> -		if (frl_gbps_out)
> -			*frl_gbps_out =3D max_frl_gbps;
> +		*frl_gbps_out =3D clamp(min_not_zero(pref_frl_gbps, max_frl_gbps),
> +				      min_frl_gbps, max_frl_gbps);

[Severity: Medium]
Should drm_atomic_helper_connector_hdmi_check() also set
crtc_state->mode_changed when frl_rate_per_lane or frl_lanes changes?

With .frl_rate_valid(), a driver can return a different pref_frl_gbps
while mode, broadcast_rgb, output_bpc, and output_format stay unchanged.
drm_atomic_helper_connector_hdmi_check() only compares broadcast_rgb,
output_bpc, and output_format when setting crtc_state->mode_changed.

Without comparing frl_rate_per_lane and frl_lanes, a commit with
allow_modeset cleared succeeds instead of returning -EINVAL, and a commit
with allow_modeset set skips the CRTC disable/enable cycle and FRL link
retraining, leaving connector->state out of sync with the hardware link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D7
