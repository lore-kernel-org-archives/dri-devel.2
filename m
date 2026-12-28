Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C1A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0GoSF7h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E7D910ED05;
	Mon, 28 Dec 2026 06:59:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D08F10ED05
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:59:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8639940027;
 Mon, 28 Dec 2026 06:59:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B731F000D9;
 Mon, 28 Dec 2026 06:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798441186;
 bh=ray18Eg+XOo6qNMbL74WPDZ6+SlREjF0uSOQ/4ZX54Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=V0GoSF7hwAeapYbSbk7+Io6SSmwKJ8iw4KdUZgX4c/ZOlApx89rIdqGenhoOiGVGc
 erZND73q749Dkxk2U4b0ZAAchUWeg7a4Bx+JyZKq2foaKMt86qcV4nx3adebH09MIf
 0PY7GTBm6JmZSIEEJBA35Hjr8+RWuxUtUKlpKSae8Qnnwk8BboYsE51HQ6keuQmIbj
 0pqi/C860DyAUg7gNbpemTQpa+y9vHJSr6AFqS2nO1gPIK+lHaw7TD6E2/mrIhCViZ
 XZco60TlgtKGFd4f9UAdXBLwRx4wdjZgMd+1825L+4Xka8LSY2JVPAzk1YOdlyu20Z
 Ak9porYi7dzVw==
Message-ID: <sashiko-outbox-290088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/bridge: analogix-anx6345: check link status and
 retry on failure
To: "Vasily Khoruzhick" <anarsoul@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228064814.2216800-3-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
 <20261228064814.2216800-3-anarsoul@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:59:45 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: analogix-anx6345: unbounded lane_count causes
  stack OOB read
- [Low] drm/bridge: analogix-anx6345: missing Fixes trailer for commit
  6aa192698089
--

commit bc5b4543e0a21ecf13fb9d371c8a2358649ab9a1
Author: Vasily Khoruzhick <anarsoul@gmail.com>

> drm/bridge: analogix-anx6345: check link status and retry on failure
>
> If channel equalization fails, the bridge doesn't report any error in
> SP_DP_LT_CTRL_REG. The driver enables video output on a link that is not
> trained, and the display stays black without any message in the log.
>
> Check link status on the sink after training, and power cycle the bridge
> and the panel and try again if the link is not trained. Check the lanes
> that the bridge reports in SP_DP_LANE_COUNT_SET_REG after training, not
> the maximum that the sink supports, in case the lane count was reduced.
>
> While at it, fix waiting for the end of training. SP_DP_LT_INPROGRESS is
> not set when the register is read for the first time, so the driver
> doesn't wait at all. SP_LT_EN is cleared by the chip once training is
> done, which takes about 3 ms, so wait for it as well and poll more often.
> Lower the timeout to 500 ms, since the driver now retries and waiting for
> 5 seconds on every attempt would stall the modeset for too long.
>
> Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>

[Severity: Low]
This fixes the link training wait and missing status checks.  Should this
include:

  Fixes: 6aa192698089 ("drm/bridge: Add Analogix anx6345 support")

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers=
/gpu/drm/bridge/analogix/analogix-anx6345.c
> index a5bf5853c645d..06c759407920f 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c

[ ... ]

> @@ -268,10 +271,42 @@ static int anx6345_dp_link_training(struct anx6345 =
*anx6345)

[ ... ]

> +	/* The chip may have reduced the lane count during training */
> +	err =3D regmap_read(anx6345->map[I2C_IDX_DPTX], SP_DP_LANE_COUNT_SET_RE=
G,
> +			  &lane_count);
> +	if (err)
> +		return err;
> +
> +	lane_count &=3D DP_LANE_COUNT_MASK;
> +
> +	if ((value & SP_LT_ERROR_TYPE_MASK) || !lane_count ||
> +	    !drm_dp_channel_eq_ok(link_status, lane_count)) {

[Severity: Medium]
Can this read past the end of link_status[] on the stack?

DP_LANE_COUNT_MASK allows lane_count up to 15, and earlier in
anx6345_dp_link_training() the sink's DP_MAX_LANE_COUNT is written to
SP_DP_LANE_COUNT_SET_REG without validation.

If SP_DP_LANE_COUNT_SET_REG reads back a value above 4,
drm_dp_channel_eq_ok() indexes link_status[lane >> 1] into non-lane
status bytes for 5..12 lanes and past the 6-byte stack array for 13..15
lanes.

Checking !drm_dp_lane_count_is_valid(lane_count) instead of !lane_count
would restrict it to 1, 2, or 4 lanes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064814.2216=
800-1-anarsoul@gmail.com?part=3D2
