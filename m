Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5943D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqKVULri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF7D810ED1E;
	Mon, 28 Dec 2026 07:01:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8A7610ED1E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:01:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF1C560DED;
 Mon, 28 Dec 2026 07:01:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740661F000D9;
 Mon, 28 Dec 2026 07:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798441269;
 bh=cBr8MPbxrz/3yE5+Z2/bIFcc0q/8MqUz5SHtKDz4JhA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jqKVULriVNZ4oRGDyy/nrtyFvyv4DCZ8V2m/MDmbyxm1mlr9Gacd+oK5RvTOdtpSX
 pjXxaw6YyOfracUMkeIvp0oQWvUFsuqsTbP3I27nNJ/Pvc8HjBI+vw4UbjfJ8zW06m
 Y62PzWkYiRW8ykdywqT3+SKN0fJhB+e5nqJqDitk5ktSPZ26K48F1h2EZZHXRizbxE
 n+b/z4wFv4olguYwFGuV31ajA5o5WagIlVos9ghEN5sMhEtW9IZT9pZF/3woQOeJlB
 6JeYEG6FTZlKmDz/mieiL89zYKvDbZ5qGTNjrNnS8WWv90tX6XVsAmcAuD9r5H0WEC
 ocRpjjZHw3EUg==
Message-ID: <sashiko-outbox-290090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/bridge: analogix-anx6345: enable the panel
 after link training
To: "Vasily Khoruzhick" <anarsoul@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228064814.2216800-4-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
 <20261228064814.2216800-4-anarsoul@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:01:09 +0000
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/bridge: analogix-anx6345: missing Fixes trailer for bug fix
- [Low] drm/bridge: anx6345_dp_link_training() lacks upper bound check
  on lane_count
- [Low] drm/bridge: missing poweroff/return on
  anx6345_config_dp_output() failure
--

commit 61ad515eb6fb5a4937b50bce71fcb32931eb13cf
Author: Vasily Khoruzhick <anarsoul@gmail.com>

> drm/bridge: analogix-anx6345: enable the panel after link training
>
> anx6345_bridge_enable() calls drm_panel_enable() before the panel is even
> powered up, so the backlight is turned on long before there is any video.
> If link training has to be retried, it is visible as an extra blink.
>
> It also means that the backlight is off only for tens of milliseconds if
> the display is disabled and then enabled again right away, while the
> datasheet of the panel used in Pinebook requires at least 100 ms.
>
> Enable the panel once the link is trained and video output is enabled.
> Disable it first in anx6345_bridge_disable(), before video is turned off.
>
> The panel is not enabled now if the bridge fails to start, so don't try to
> disable it in this case.
>
> Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>

[Severity: Low]
This fixes the panel enable/disable ordering introduced in the initial
driver.  Should this include:

  Fixes: 6aa192698089 ("drm/bridge: Add Analogix anx6345 support")

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers=
/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 06c759407920f..14ff88c6137e9 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c

[ ... ]

> @@ -700,9 +704,6 @@ static void anx6345_bridge_enable(struct drm_bridge *=
bridge,
>  	struct anx6345 *anx6345 =3D bridge_to_anx6345(bridge);
>  	int err;
> =20
> -	if (anx6345->panel)
> -		drm_panel_enable(anx6345->panel);
> -
>  	err =3D anx6345_start(anx6345);

[Severity: Low]
Can anx6345_dp_link_training() (reached via anx6345_start() ->
anx6345_start_once(), updated in commit "drm/bridge: analogix-anx6345:
check link status and retry on failure") read past link_status[]?

drivers/gpu/drm/bridge/analogix/analogix-anx6345.c:anx6345_dp_link_training=
() {
	...
	lane_count &=3D DP_LANE_COUNT_MASK;

	if ((value & SP_LT_ERROR_TYPE_MASK) || !lane_count ||
	    !drm_dp_channel_eq_ok(link_status, lane_count)) {
	...
}

lane_count is masked with DP_LANE_COUNT_MASK (up to 15) and only checked
for zero, while drm_dp_channel_eq_ok() indexes the 6-byte stack array
link_status[lane >> 1] without bounds checking.  A non-conforming sink or
faulting I2C read reporting 13..15 lanes causes a 2-byte stack over-read.

Checking !drm_dp_lane_count_is_valid(lane_count) (or rejecting values
above 4) prevents both the stack over-read and misreading unrelated
status bytes for lane counts 5..12.

[ ... ]

> @@ -712,6 +713,10 @@ static void anx6345_bridge_enable(struct drm_bridge =
*bridge,
>  	err =3D anx6345_config_dp_output(anx6345);
>  	if (err)
>  		DRM_ERROR("Failed to enable DP output: %d\n", err);
> +
> +	/* Turn on the backlight only when there is something to show */
> +	if (anx6345->panel)
> +		drm_panel_enable(anx6345->panel);
>  }

[Severity: Low]
Should this skip drm_panel_enable() when anx6345_config_dp_output()
fails?

Video output stays muted and disabled (SP_VIDEO_MUTE set, SP_VIDEO_EN
cleared in anx6345_dp_link_training()) until anx6345_config_dp_output()
succeeds.  Falling through on an I2C error turns on the panel and
backlight with a blank display, contradicting the comment above.

To avoid a panel enable/disable imbalance in anx6345_bridge_disable(),
the error path would need to power down the bridge modules and call
anx6345_poweroff(anx6345) before returning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064814.2216=
800-1-anarsoul@gmail.com?part=3D3
