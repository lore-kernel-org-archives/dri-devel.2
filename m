Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFB1606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJkYNXtj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05D6210EBE3;
	Mon, 21 Dec 2026 06:54:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8065B10EBCF;
 Mon, 21 Dec 2026 06:53:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A7DE61381;
 Mon, 21 Dec 2026 06:53:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC4E1F000D9;
 Mon, 21 Dec 2026 06:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797836032;
 bh=izHe1092tfltwDafyCgqlPXBP/hntu/ZBY3YJBlRBl4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JJkYNXtjbs12Us8N+pfXjnQ9ESQPwDrvNXNHd6FIOz3O9gFEF2iXAsX9jhyFV234Y
 rd/KuLRtOQCgsHQKgdEnivI0SK7gbfGpzfqYsIHC68IEMeZtvp4QR5mUDG8PudP0Zw
 LDtVE90c6wMC4asnCF0K6841CxWKYZ9ClO+FWlwRu+fo314US6FkpCJOnvOmaH0EEK
 WXN7Yg+bUdQrxQHR62KLMrULVhl6biKB3osXOJc0Q61xYLWn3DIOo8hk1eZvSIKJVL
 M94SaU7KLhRrQ6uu3qe8KPcXLr+NEnPrtwYYy00/f2NzsaxYI+nfFtaaCu8/KXlF54
 LLYK+6UDyAEtw==
Message-ID: <sashiko-outbox-281040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
References: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
 <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:53:52 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] drm/edid: uninitialized cur_mode in
  edid_fixup_preferred_max_vrefresh()
- [Medium] drm/edid: missing cur_mode reset in
  edid_fixup_preferred_max_vrefresh()
- [Low] drm/edid: _drm_edid_connector_add_modes() scans pre-existing
  probed_modes
--

commit cf846c1030858e02656ad1cf2f6a4b3484b8160f
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE EDID
quirk and applies it to five eDP panels so that mode probing promotes the
highest refresh rate timing descriptor matching the preferred mode's
resolution.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..94f90a2813667 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -3139,6 +3149,221 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)
>  	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
>  }

[ ... ]

> +static void
> +edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
> +				  struct drm_display_mode *first)
> +{
> +	struct drm_display_mode *cur_mode, *preferred_mode =3D NULL, *candidate=
 =3D NULL;
> +
> +	if (!first)
> +		return;
> +
> +	list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
> +			preferred_mode =3D cur_mode;
> +			break;
> +		}
> +	}

[Severity: Critical]
Is cur_mode ever initialized before list_for_each_entry_from()?

list_for_each_entry_from() does not initialize its cursor, so cur_mode is
dereferenced uninitialized (or as NULL under CONFIG_INIT_STACK_ALL_ZERO)
as soon as a quirked EDID with a timing descriptor is probed, causing an
immediate kernel oops.  Initializing cur_mode =3D first before the loop
fixes this.

[ ... ]

> +	list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->hdisplay !=3D preferred_mode->hdisplay ||
> +		    cur_mode->vdisplay !=3D preferred_mode->vdisplay)
> +			continue;

[Severity: Medium]
Does cur_mode need to be reset to first before this second loop?

After the first loop breaks on preferred_mode, cur_mode still points at
preferred_mode, so this loop skips all modes between first and
preferred_mode.  When the base EDID has no valid preferred timing and
DisplayID lists a higher-refresh non-preferred timing before a
lower-refresh preferred timing, the earlier higher-refresh mode is
skipped instead of being promoted as edid_prefer_displayid_mode()
expects.

[ ... ]

> @@ -7294,12 +7526,38 @@ static int _drm_edid_connector_add_modes(struct d=
rm_connector *connector,
>  	 * XXX order for additional mode types in extension blocks?
>  	 */
>  	num_modes +=3D add_detailed_modes(connector, drm_edid);
> +
> +	/*
> +	 * Do this right after the detailed timings were added, so that the
> +	 * candidates are limited to the panel's own timing descriptors.
> +	 */
> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE))
> +		edid_fixup_preferred_max_vrefresh(connector,
> +			list_first_entry_or_null(&connector->probed_modes,
> +						 struct drm_display_mode, head));

[Severity: Low]
Can connector->probed_modes already contain modes from an earlier probe
before add_detailed_modes() runs?

Callers such as cdv_intel_lvds_init() -> psb_intel_ddc_get_modes() leave
modes on connector->probed_modes before cdv_intel_lvds_get_modes() calls
drm_add_edid_modes() again.  Starting from the head of probed_modes lets
edid_fixup_preferred_max_vrefresh() scan pre-existing non-descriptor
modes and potentially promote one to preferred.  Snapshotting
connector->probed_modes.prev before add_detailed_modes(), as done for
add_displayid_detailed_modes() below, would restrict this pass to newly
added detailed timings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8c81d177a20c19497e2=
23f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
