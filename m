Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B50E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHyOU/gU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFFAC1128CB;
	Thu, 10 Dec 2026 09:15:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F2F7112852;
 Thu, 10 Dec 2026 09:15:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9290461EE4;
 Thu, 10 Dec 2026 09:15:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FCC51F0092B;
 Thu, 10 Dec 2026 09:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796894124;
 bh=fjRS0yvGHkTQ6OkF4V0dl5h3qjgdcAKQEV0L4v8A6U4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mHyOU/gUjlElenfenm/GPz3830MLGOs3J/UKpDeuKXLTCoVjxF/6Au+BRrPjekJa9
 FtGgLscghx6l8an5a1If3EpnWEGU60CAt0fu5vmio4Y3dAOC8ylujEw2U+62UUMTH4
 TOVbbv1QH3xuiK60Ot8zZqcsPuWB7S9uYpRiw9GBUeP4vIarL37aEu7MvtWVxQp/Mh
 gU61KXPfzed0U7v7LvWTX+fIfFfL6jWRgUyi/iD1wOMumpcrmoOLnuYx5yUvgfryHy
 0Zi8ZjLi3WsHpa0jPqQcLpwdSsnVxPQJ8ysV90oFSPD5oLAp2BFUhrRfgO5Lgr7hmb
 aI5pUWwh7E36w==
Message-ID: <sashiko-outbox-260646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] drm/edid: use container_of_const() to get at the
 enclosing displayid struct
To: "Jani Nikula" <jani.nikula@intel.com>, dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <4a6f78de8d55d054befa95244c567454e221aa8c.1796893097.git.jani.nikula@intel.com>
References: <cover.1796893097.git.jani.nikula@intel.com>
 <4a6f78de8d55d054befa95244c567454e221aa8c.1796893097.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:15:23 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/edid: missed container_of_const() in
  drm_displayid_parse_display_params()
--

commit c2a92d2325105c9bf7082af0761e8b5554a7ca5a
Author: Jani Nikula <jani.nikula@intel.com>

drm/edid: use container_of_const() to get at the enclosing displayid struct

This commit replaces direct casts from struct displayid_block pointers to
their enclosing DisplayID block structs with container_of_const() in
drivers/gpu/drm/drm_edid.c.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b0bfcd283b2c7..6292f8c3fb591 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -6800,8 +6800,8 @@ static void drm_get_monitor_range(struct drm_connec=
tor *connector,
>  static void drm_parse_vesa_mso_data(struct drm_connector *connector,
>  				    const struct displayid_block *block)
>  {
> -	struct displayid_vesa_vendor_specific_block *vesa =3D
> -		(struct displayid_vesa_vendor_specific_block *)block;
> +	const struct displayid_vesa_vendor_specific_block *vesa =3D
> +		container_of_const(block, typeof(*vesa), base);
>  	struct drm_display_info *info =3D &connector->display_info;
> =20
>  	if (block->num_bytes < 3) {

[Severity: Low]
Should drm_displayid_parse_display_params() also be converted to
container_of_const()?

It is the only remaining parser in drivers/gpu/drm/drm_edid.c that still
casts block directly to const struct displayid_display_params_block *,
even though that struct embeds struct displayid_block base.

Using container_of_const(block, typeof(*params), base) there keeps the
compile-time check consistent across all DisplayID block parsers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893097.gi=
t.jani.nikula@intel.com?part=3D6
