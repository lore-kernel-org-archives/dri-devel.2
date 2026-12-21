Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAA8606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO5CZ+nj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E012110F198;
	Mon, 21 Dec 2026 09:09:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D90C110F154;
 Mon, 21 Dec 2026 09:09:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E12C417EE;
 Mon, 21 Dec 2026 09:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74A121F000D9;
 Mon, 21 Dec 2026 09:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797844190;
 bh=xIYavczDOKW3y3uWxr+SspDvjVfkteAbTKl9z9eDsjU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TO5CZ+nj+wkNE4vMQOUC5ittf6sVjdSh+1ef9dgMDAuVcSaVt63elAU6romHJnCsl
 yYBdNoN9TQwIzYrAFNbDo7JGgQ5Qy1NfHiZmte7fZgIbhURqD3WCSNPuECnw8rC1I+
 NvuVA6kVdVx7klr+60alu5ke9QaKgXXIfsMLs5tGtPi9fGOiQfoEMVo1ooTwYkQo+s
 SLnZ5GG6mBwhakb3g3UQ52b+5IYQg4i3nKX2ODHgUpbdfJbJ+q3JcnFO05aYuvQZIx
 jt5DQ9zs5uXvUBJi2VWpJWxCxRb49I067Y/yT4Bha7x7ZeWY1ybsL3kYJGCAW5TDWG
 Gw6KjamNKTHBw==
Message-ID: <sashiko-outbox-281311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <e1392fa1b2badfec611424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:09:49 +0000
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
- [High] drm/edid: build error in _drm_edid_connector_add_modes() on
  list_head
- [Medium] drm/edid: _drm_edid_connector_add_modes() reverts DisplayID
  preferred mode
--

commit 6baa5305eb203efd03a1ca95956f548d24c4a595
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE quirk
for five eDP panels so mode probing promotes the highest refresh rate
timing descriptor matching the preferred mode's native resolution.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..0bce5c9fbdf6f 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -7274,6 +7441,8 @@ static int add_displayid_detailed_modes(struct drm_=
connector *connector,
>  static int _drm_edid_connector_add_modes(struct drm_connector *connector,
>  					 const struct drm_edid *drm_edid)
>  {
> +	struct list_head *base_last_mode, *detailed_last_mode, *last_mode;
> +	struct drm_display_mode *preferred_mode =3D NULL;
>  	int num_modes =3D 0;

[ ... ]

> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE) &&
> +	    !list_empty(&connector->probed_modes) &&
> +	    last_mode->next !=3D &connector->probed_modes) {
> +		if (preferred_mode)
> +			edid_fixup_preferred_max_vrefresh(connector,
> +				list_entry(last_mode->next,
> +					   struct drm_display_mode, head),
> +				&connector->probed_modes, preferred_mode);
> +		else
> +			preferred_mode =3D
> +				edid_fixup_preferred_max_vrefresh(connector,
> +					list_entry(last_mode->next,
> +						   struct drm_display_mode, head),
> +					&connector->probed_modes, NULL);
> +
> +		if (preferred_mode &&
> +		    base_last_mode->next !=3D detailed_last_mode->head.next)
> +			edid_fixup_preferred_max_vrefresh(connector,
> +				list_entry(base_last_mode->next,
> +					   struct drm_display_mode, head),
> +				detailed_last_mode->head.next, preferred_mode);
> +	}

[Severity: High]
Does this fail to compile because detailed_last_mode is a struct
list_head *, which has no head member?  Both detailed_last_mode->head.next
references should be detailed_last_mode->next.

[Severity: Medium]
Can this revert a promoted DisplayID preferred mode back to the lower
refresh rate base detailed timing?

When add_detailed_modes() already found a preferred_mode, the
if (preferred_mode) branch discards the promoted DisplayID mode returned
by edid_fixup_preferred_max_vrefresh().

The following if then runs unconditionally outside the else branch with
the stale preferred_mode, rescanning only the base detailed range.
edid_fixup_preferred_max_vrefresh() clears DRM_MODE_TYPE_PREFERRED across
all probed_modes and re-applies it to the lower refresh rate base mode.

Moving the base-range rescan into the else branch (so it only runs when
DisplayID supplied the initial preferred_mode) avoids overwriting the
DisplayID promotion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e1392fa1b2badfec611=
424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
