Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90116606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knW7ymFV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED74210E913;
	Mon, 21 Dec 2026 12:27:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDE2010E1E6;
 Mon, 21 Dec 2026 12:27:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A204343D02;
 Mon, 21 Dec 2026 12:27:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A001F000D9;
 Mon, 21 Dec 2026 12:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856035;
 bh=QdwvlBtwDS2lotfMpqKySG04ZRJa9xmglteHvlzEfEU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=knW7ymFV3QxUe5vvYBnZlg2j9FRPKroh+LB8y9RUPgWi/UAHuVzVywkJuE6PX7MRw
 Wv/ZGMGikQ06aGHioHy9XO5SgR1CJ2xLxVPw7rxfSDexZC0oYVN4tSsiTM3oCyjRPR
 Cw+9qVMN2F9AzUlc+sTOpgzhtqFWa3+AzkGXWq2Y0oZSzcLndwLtu04B1zZ4n2y06S
 U8GRg3S9Irs+M2JOuyzs0vVTJtUvkNa/8ovS7f2gB8xhyz1j8E6Vqcg8wYhy4kQljL
 Wk0bfDv4H9Jig0iCdVZzxgAwI2iMX+RAhtmzzn8BfyVI/VehD+toKPN0Mj8CvTbtA5
 MZnaedB5Ai1Xw==
Message-ID: <sashiko-outbox-281614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
References: <20261221120750.3224261-1-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:27:15 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/edid: keeping PREFERRED on replaced mode breaks mode
  selection
- [Medium] drm/edid: preferred_hint suppresses DisplayID native
  preferred promotion
--

commit 7a2234bb9407be7d27ceafa01686be09f7fa0de1
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE quirk and
a fixup during EDID and DisplayID mode probing that marks the highest refre=
sh
rate timing descriptor matching the preferred mode's resolution as preferred
for five quirked panels.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..8f77265f2f0ce 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -3139,6 +3149,161 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)

[ ... ]

> +	if (candidate !=3D preferred_mode) {
> +		drm_dbg_kms(connector->dev,
> +			    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
> +			    " replaced by " DRM_MODE_FMT "\n",
> +			    connector->base.id, connector->name,
> +			    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
> +
> +		preferred_mode =3D candidate;
> +	}
> +
> +	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +
> +	return preferred_mode;
> +}

[Severity: Medium]
Does leaving DRM_MODE_TYPE_PREFERRED set on the replaced mode defeat the
promotion for drivers that walk connector->probed_modes in insertion order?

For example, intel_panel_add_edid_preferred_mode() runs directly after
drm_edid_connector_add_modes() without sorting and breaks on the first
DRM_MODE_TYPE_PREFERRED entry, so intel_panel_preferred_fixed_mode() still
picks the original lower-refresh timing (nouveau_conn_native_mode() does
the same).

Even when drm_mode_sort() runs, drm_mode_compare() ties on
DRM_MODE_TYPE_PREFERRED and resolution, then compares integer-rounded
drm_mode_vrefresh() and breaks ties by pixel clock, so a lower-refresh mode
with larger blanking (such as 59.94 Hz vs 60.00 Hz) can still sort first.

Keeping the flag on replaced modes also breaks the single-preferred-mode
contract documented in include/drm/drm_modes.h and exposes two (or three,
when both the base and DisplayID passes promote) preferred modes to
userspace.

[ ... ]

> @@ -7293,13 +7460,76 @@ static int _drm_edid_connector_add_modes(struct d=
rm_connector *connector,

[ ... ]

> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE) &&
> +	    !list_empty(&connector->probed_modes) &&
> +	    last_mode->next !=3D &connector->probed_modes) {
> +		/* Was the preferred mode already found in the base block? */
> +		bool base_preferred =3D preferred_mode;
> +
> +		/*
> +		 * Scan the DisplayID detailed timings, keeping a preferred
> +		 * mode found in the base block scan, or finding one among
> +		 * the DisplayID timings.
> +		 */
> +		preferred_mode =3D
> +			edid_fixup_preferred_max_vrefresh(connector,
> +				list_entry(last_mode->next,
> +					   struct drm_display_mode, head),
> +				&connector->probed_modes, preferred_mode);

[Severity: Medium]
Can passing preferred_mode as preferred_hint here prevent promoting a
higher-refresh DisplayID native timing?

On EDID 1.4+, add_detailed_modes() unconditionally marks the first
base-block DTD as preferred, so preferred_mode is already non-NULL when the
DisplayID pass runs.  When the base block holds a smaller compatibility DTD
and the panel's native timings live in DisplayID,
edid_fixup_preferred_max_vrefresh() skips scanning for DisplayID's preferred
mode and ignores DisplayID timings at the larger resolution.

As a result, the higher-refresh DisplayID timing is never promoted, while
drm_mode_displayid_detailed() still leaves DRM_MODE_TYPE_PREFERRED set on
the lower-refresh DisplayID timing, letting it outrank the base DTD in
drm_mode_sort() and contradicting the commit message's claim that a
DisplayID mode only becomes preferred when it matches the current preferred
resolution at a higher refresh rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221120750.3224=
261-1-cengjianeng@huaqin.corp-partner.google.com?part=3D1
