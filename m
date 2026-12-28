Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6A2606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl6zO2TX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6BD210E128;
	Mon, 28 Dec 2026 22:38:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA22310E128
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:38:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E9D2402C0;
 Mon, 28 Dec 2026 22:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2BF1F000D9;
 Mon, 28 Dec 2026 22:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798497482;
 bh=rkzRU+UFg+QCIawZnwaE3rZCaa2KuRDQPt5A0D2tXgo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Tl6zO2TX8eHdO/oE/iLgXYwyPBQeSz5u1Rebd399Lru9OYlSS0hxqSry8qT/208B3
 a7Kv792hNo4YStjc5t2385jHokp3rX052zVJONWHK/66Jf0NvGnVNeTMYqf807jlny
 aAGlb/2DLWh1kVPtVZJ4xKYlhr2SQoTCCrY6QBQ8tZf/D6Ke1N2QUcByZPh5OS4L1J
 w3nHf0VIP93mNi5cfvOsCUp7i5rTQ2hdebdJ3XHgHYS6PZDpRQidUhHwnUwJa9mgT3
 GSuWtS50biMA4DgDDVlc7ob1vJMrV8h8ltTlSa1wLZbmpr/kDZPxLd5XL03vGSj56i
 w0cTeXzIiq1wg==
Message-ID: <sashiko-outbox-290940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] drm/mipi-dbi: Send the damaged areas separately
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228222453.624081-5-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
 <20261228222453.624081-5-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 22:38:01 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/mipi-dbi: mipi_dbi_send_clips() omits setup_cost from
  max_cost
- [Low] drm/mipi-dbi: mipi_dbi_send_clips() checks setup_bits instead of
  setup_cost
--

commit 3782f7d3ff11e40286bfe3a35e705232d4b1a53d
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

drm/mipi-dbi: Send the damaged areas separately

This commit adds a cost heuristic in mipi_dbi_send_clips() to decide
whether flushing individual plane damage clips is cheaper than sending
the merged bounding rectangle, and updates
drm_mipi_dbi_plane_helper_atomic_update() to flush clips separately when
that heuristic succeeds.

> diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_db=
i.c
> index 0aa1a53f9ba37..9ddf3db0130f1 100644
> --- a/drivers/gpu/drm/drm_mipi_dbi.c
> +++ b/drivers/gpu/drm/drm_mipi_dbi.c

[ ... ]

> @@ -339,6 +340,41 @@ int drm_mipi_dbi_plane_helper_atomic_check(struct dr=
m_plane *plane,
>  }
>  EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
> =20
> +/*
> + * Most of the time to set the window of a clip doesn't depend on the bus
> + * speed. Count it as the pixels that the bus can send in this time, and=
 send
> + * the clips separately only if this looks cheaper than sending one rect=
angle
> + * around all of them. This is an estimate: MIPI_DBI_CLIP_SETUP_US is a =
bit less
> + * than the measured time, because the CPU needs some time for each pixe=
l too.
> + */
> +static bool mipi_dbi_send_clips(struct mipi_dbi_dev *dbidev,
> +				const struct drm_plane_state *old_plane_state,
> +				const struct drm_plane_state *plane_state,
> +				const struct drm_rect *merged)
> +{
> +	unsigned int bpp =3D drm_format_info(dbidev->pixel_format)->cpp[0] * 8;
> +	unsigned int speed_hz =3D dbidev->dbi.spi ? dbidev->dbi.spi->max_speed_=
hz : 0;
> +	unsigned int setup_bits =3D speed_hz / 1000 * MIPI_DBI_CLIP_SETUP_US / =
1000;
> +	int max_cost =3D drm_rect_width(merged) * drm_rect_height(merged);
> +	struct drm_atomic_helper_damage_iter iter;
> +	int setup_cost =3D setup_bits / bpp;
> +	struct drm_rect clip;
> +	int cost =3D 0;
> +
> +	/* Unknown bus speed, or not on SPI */
> +	if (!setup_bits)
> +		return false;

[Severity: Low]
Should this check !setup_cost instead of !setup_bits?

When speed_hz is low enough that 1 <=3D setup_bits < bpp (for example,
100 kHz on RGB565), the guard passes while setup_cost truncates to 0.
The loop then ignores per-clip window-setup overhead and splits nearby or
many small clips into separate SPI transfers instead of merging them.

> +
> +	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> +	drm_atomic_for_each_plane_damage(&iter, &clip) {
> +		cost +=3D setup_cost + drm_rect_width(&clip) * drm_rect_height(&clip);
> +		if (cost >=3D max_cost)
> +			return false;
> +	}

[Severity: Low]
Doesn't max_cost omit the setup_cost paid by the merged fallback?

The merged update also calls mipi_dbi_fb_dirty() once, so charging every
clip a setup_cost while leaving it out of max_cost overcharges separate
clips by one setup_cost and doubles the pixel savings needed for two
clips.  Adding setup_cost to max_cost still rejects a single clip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222453.6240=
81-1-angelo.compagnucci@gmail.com?part=3D4
