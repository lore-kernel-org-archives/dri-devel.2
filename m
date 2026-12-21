Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BD4606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNoHtwDo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7123110F5BA;
	Mon, 21 Dec 2026 12:25:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E33DD10E8EA;
 Mon, 21 Dec 2026 12:24:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9E347406AE;
 Mon, 21 Dec 2026 12:24:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CF7A1F000DA;
 Mon, 21 Dec 2026 12:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797855893;
 bh=J3Boak74dHsoaR7hDKj/NWcWakUngCL4wTe6PAAySjU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NNoHtwDo/mM3nKawBeFsV5zPinbVnkSePTlMkMEKM9VbvL+iHwOI8TYMz1o5xQbm4
 Z9vHeDW5szWKnvqt2Lx3f1qEOhpwVatFtHEZQJTKtYuA7H1CAkatBizPVcewslctVU
 V+su1iLUwCrl0ZbytfAwf0vOhmap7FeWS0xbzqYjoJVoeHLeti9xp5d+/0K7qxFkG9
 tq2Uwy9hFnIRwxQ03sQQCNLWxToOqWq7fM5puY4ZAJ1SdZw6c/fBuNzuJHGGss52X1
 I8THWmaL+gS/FlHQd1KONSLvSDiYvQrakiA1nlgYB1WaveMHYBz6QTGcScA3FofiQn
 EhV641Gn4YBxQ==
Message-ID: <sashiko-outbox-281604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221120750.3224261-2-cengjianeng@huaqin.corp-partner.google.com>
References: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261221120750.3224261-2-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:24:53 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: panel_anchor_fixed_mode() fails to reject
  pipe-joiner-only anchors
--

commit f30659c1e96fd293b20e6f282be1602503e5de9e
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit anchors VRR on the highest refresh rate fixed mode during full
modesets on quirked multi-refresh-rate panels with LRR support, and adds a
transcoder vtotal limit check for VRR vblank stretching.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..0df14e2a04ef9 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> @@ -82,6 +85,155 @@ static bool is_vrr_compatible(const struct drm_displa=
y_mode *mode1,

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{

[ ... ]

> +		/*
> +		 * The anchor must be drivable by a single pipe: a joined
> +		 * pipe disables VRR and LRR, and mode_valid() can not know
> +		 * whether the adjacent pipes are available for a joined
> +		 * modeset at commit time. Skip candidates which would only
> +		 * pass the link validation with pipe joiner.
> +		 */
> +		if (connector->base.connector_type =3D=3D DRM_MODE_CONNECTOR_DisplayPo=
rt ||
> +		    connector->base.connector_type =3D=3D DRM_MODE_CONNECTOR_eDP) {
> +			if (!intel_dp_joiner_candidate_valid(connector,
> +							     fixed_mode->hdisplay,
> +							     1))
> +				continue;
> +		}
> +
> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;

[Severity: Medium]
Can panel_anchor_fixed_mode() still select a fixed mode that requires pipe
joiner?

intel_dp_joiner_candidate_valid(..., 1) only checks hdisplay and
force_joined_pipes without limiting mode_valid() to one pipe.  In
intel_dp_mode_valid_format(), for_each_joiner_candidate() falls back to
multiple pipes and returns MODE_OK if single-pipe dotclock or DSC fails.

Picking a joiner-only anchor during a full modeset for a lower refresh rate
either fails the commit when an adjacent pipe is busy or enables pipe joine=
r,
which clears crtc_state->vrr.in_range in intel_vrr_compute_config() and
disables VRR and LRR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221120750.3224=
261-1-cengjianeng@huaqin.corp-partner.google.com?part=3D2
