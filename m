Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984AB606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nClElEbs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06E9B10E0BC;
	Thu, 24 Dec 2026 08:03:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC6310E0BC;
 Thu, 24 Dec 2026 08:03:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A55A042292;
 Thu, 24 Dec 2026 08:03:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620561F000DA;
 Thu, 24 Dec 2026 08:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798099389;
 bh=C1slrOQ1Ge+qou8nqL8bxL7+1PX+4TXtmJ1rVdH7Ik4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nClElEbsXih3YrEIJthmoEgZx4xm7v6eKKy7gJx0cArJ7+kmvwLmPPt1M3YC09rPN
 tscnm7he7/xYBpLPB6AdYyivXCieJXPl2xBDnvIrbmev1mXNyeSm0GWw/BvtrhLwiM
 /NwQcPE0fPa4M2UfEgrlhTgrQET0QlHFUUnWPgUaZwY3Cl8hKlDa7vFaqYoUOFTyGS
 zGHJsnrktYohYA4UIWUIN5G0QWhQgL5w9JFi/BS5ylEXSACD/3TSG3EK3JoyG8aTc9
 qprlxebv/zftgu1V3+UXdtTwppRP5FbouH4KZ+ZvoU1ffoTqjlZJHxQK2wr5zU+8fY
 JFMWzdx76VnVg==
Message-ID: <sashiko-outbox-287047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/client: Pick lower refresh rates of each output
 when probing
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261224075133.3183419-3-suraj.kandpal@intel.com>
References: <20261224075133.3183419-1-suraj.kandpal@intel.com>
 <20261224075133.3183419-3-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:03:09 +0000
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
- [Low] drm/client: signed overflow and wraparound in lower refresh rate
  sorting
--

commit 421bc21892c754d9d5f7c1041eaa7ef6b7b761de
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/client: Pick lower refresh rates of each output when probing

This commit collects lower-refresh-rate modes of the same resolution for
each connector during drm_client_modeset_probe() and stores them on
struct drm_client_dev for atomic drivers.

> diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_c=
lient_modeset.c
> index ba33440f156ba..ac7285a774f81 100644
> --- a/drivers/gpu/drm/drm_client_modeset.c
> +++ b/drivers/gpu/drm/drm_client_modeset.c

[ ... ]

> @@ -802,6 +825,70 @@ static bool drm_client_firmware_config(struct drm_cl=
ient_dev *client,
>  	return ret;
>  }
> =20
> +static int drm_client_lower_mode_cmp(void *priv, const struct list_head =
*lh_a,
> +				     const struct list_head *lh_b)
> +{
> +	const struct drm_display_mode *a =3D list_entry(lh_a, struct drm_displa=
y_mode, head);
> +	const struct drm_display_mode *b =3D list_entry(lh_b, struct drm_displa=
y_mode, head);
> +
> +	if (drm_mode_vrefresh(a) !=3D drm_mode_vrefresh(b))
> +		return drm_mode_vrefresh(b) - drm_mode_vrefresh(a);
> +
> +	return a->clock - b->clock;
> +}
> +
> +static void drm_client_pick_lower_modes(struct drm_device *dev,
> +					struct drm_connector *connectors[],
> +					unsigned int connector_count,
> +					const struct drm_display_mode *modes[],
> +					struct list_head lower_modes[])
> +{

[ ... ]

> +		list_for_each_entry(probed, &connector->modes, head) {
> +			if (probed->hdisplay !=3D mode->hdisplay ||
> +			    probed->vdisplay !=3D mode->vdisplay ||
> +			    (probed->flags ^ mode->flags) &
> +			    (DRM_MODE_FLAG_INTERLACE | DRM_MODE_FLAG_3D_MASK) ||
> +			    (probed->picture_aspect_ratio !=3D mode->picture_aspect_ratio &&
> +			     probed->picture_aspect_ratio !=3D HDMI_PICTURE_ASPECT_NONE &&
> +			     mode->picture_aspect_ratio !=3D HDMI_PICTURE_ASPECT_NONE) ||
> +			    drm_mode_vrefresh(probed) + 1 >=3D drm_mode_vrefresh(mode) ||
> +			    probed->clock >=3D mode->clock)
> +				continue;

[Severity: Low]
Can drm_client_lower_mode_cmp() overflow a signed int when comparing
refresh rates from drm_mode_vrefresh()?

drm_mode_vrefresh() truncates its DIV_ROUND_CLOSEST_ULL() result to a
signed int.  A DisplayID Type I mode with a multi-GHz pixel clock and
minimal total timings on a driver without a pixel-clock cap (such as
bochs) can therefore return a negative value.

Because drm_client_pick_lower_modes() does not reject non-positive
refresh rates, such a mode passes the vrefresh check and enters
lower_modes even though its actual refresh rate is higher.

When list_sort() compares that negative value against a positive refresh
rate, drm_mode_vrefresh(b) - drm_mode_vrefresh(a) overflows signed int and
breaks comparator transitivity.  Rejecting non-positive vrefresh values
and using cmp_int() instead of subtraction avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224075133.3183=
419-1-suraj.kandpal@intel.com?part=3D2
