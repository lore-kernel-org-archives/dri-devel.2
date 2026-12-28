Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF77606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKRfNEhK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AFFF10EBA1;
	Mon, 28 Dec 2026 06:59:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 977D610EBA1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:59:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 517E640103;
 Mon, 28 Dec 2026 06:59:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217AD1F000DA;
 Mon, 28 Dec 2026 06:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798441174;
 bh=AUvvbZQIaYdAqEt3CoiIKguXf+QeFxZ0cOVLVpXwS3U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XKRfNEhKGJWZS8/weogAmw1KtSg4oRp+MU7T1OpEw6tauNC/TPQDDcEbUEtYIyKky
 47NxJdEpYcNH4LhJU14/qwllj6pN1RhITT9YEbTR8A7eVZ0KzkNIc41YDOm5ySLxKM
 kStBlDX4qSbaj0uj4HdiAlnHBQyfUrdcQMSzFD2aHFHyPeBs0Xh9vseWDreVJeCQjk
 wvH0Crm9VCVIR0I53HmnUcqbeudYEwkEbdY2AuCnHYF3dNe0DJVSqmaEgN/sITp/9i
 ePKTA4mCmRwIp+/3vOh/a46Hqu/rEaxI3DuhbmAxZVGbtaosGJATc6yOhKQGU0FcKb
 0ZXae+mhnx+EQ==
Message-ID: <sashiko-outbox-290086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/bridge: analogix-anx6345: mark bridge as off if
 poweroff fails
To: "Vasily Khoruzhick" <anarsoul@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228064814.2216800-5-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
 <20261228064814.2216800-5-anarsoul@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:59:33 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/bridge: anx6345_poweroff() leaks regulator enable_count
  on disable error
- [Medium] drm/bridge: anx6345_poweroff() cuts dvdd12 while dvdd25
  disable failed
- [Medium] drm/bridge: stack OOB read in anx6345_dp_link_training()
  lane_count check
--

commit 8338e77a81796c053917049ff2aa1da8ba137f75
Author: Vasily Khoruzhick <anarsoul@gmail.com>

drm/bridge: analogix-anx6345: mark bridge as off if poweroff fails

This commit removes the early returns on regulator_disable() failures in
anx6345_poweroff() so that both regulators are attempted and
anx6345->powered is always cleared.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers=
/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 14ff88c6137e9..6f25a1e5ef5aa 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -418,21 +418,23 @@ static void anx6345_poweroff(struct anx6345 *anx634=
5)
>  	if (anx6345->panel)
>  		drm_panel_unprepare(anx6345->panel);
> =20
> +	/*
> +	 * There is no way to recover from a failed regulator_disable(), so
> +	 * carry on and mark the bridge as powered off. The reset is asserted
> +	 * and the panel is off at this point, so the next power on has to go
> +	 * through the whole sequence anyway.
> +	 */
>  	err =3D regulator_disable(anx6345->dvdd25);
> -	if (err) {
> +	if (err)
>  		DRM_ERROR("Failed to disable dvdd25 regulator: %d\n",
>  			  err);
> -		return;
> -	}
> =20
>  	usleep_range(5000, 10000);
> =20
>  	err =3D regulator_disable(anx6345->dvdd12);

[Severity: Medium]
Does continuing to disable dvdd12 after regulator_disable(dvdd25) fails
violate the ANX6345 power sequencing?

On boards with separate switchable rails (such as sun50i-a64-pinebook),
a failed dvdd25 disable leaves the 2.5V supply energized while dvdd12 is
cut.  Marking the bridge powered off then makes the next
anx6345_poweron() ramp dvdd12 up while dvdd25 is already live, violating
the T1 VDD12-before-VDD25 ordering.

> -	if (err) {
> +	if (err)
>  		DRM_ERROR("Failed to disable dvdd12 regulator: %d\n",
>  			  err);
> -		return;
> -	}
> =20
>  	usleep_range(1000, 2000);

[Severity: Medium]
Can ignoring a failed regulator_disable() and clearing anx6345->powered
leak regulator->enable_count?

When _regulator_disable() fails, it returns without decrementing
regulator->enable_count, leaving it at 1.  Clearing anx6345->powered
causes the next anx6345_poweron() to call regulator_enable() again and
bump enable_count to 2.

Every later anx6345_poweroff() then only drops enable_count from 2 to 1
and skips _regulator_do_disable(), leaving the rail permanently on and
triggering WARN_ON(regulator->enable_count) in _regulator_put() on unbind.

Tracking per-regulator enabled state and clearing it only when
regulator_disable() succeeds would avoid the leak and let later poweroff
calls disable the supply once the error clears.

[Severity: Medium]
Can anx6345_dp_link_training(), updated earlier in this series by commit
"drm/bridge: analogix-anx6345: check link status and retry on failure",
read past the stack buffer link_status?

drivers/gpu/drm/bridge/analogix/analogix-anx6345.c:anx6345_dp_link_training=
() {
	...
	lane_count &=3D DP_LANE_COUNT_MASK;

	if ((value & SP_LT_ERROR_TYPE_MASK) || !lane_count ||
	    !drm_dp_channel_eq_ok(link_status, lane_count)) {
	...
}

DP_LANE_COUNT_MASK allows values up to 15, while link_status is a 6-byte
stack array and drm_dp_channel_eq_ok() indexes link_status[lane >> 1]
without bounds checking.  If SP_DP_LANE_COUNT_SET_REG reports a lane
count of 13..15, this reads 1 to 2 bytes out of bounds on the stack.

Checking that lane_count does not exceed 4 before calling
drm_dp_channel_eq_ok() would prevent the out-of-bounds read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064814.2216=
800-1-anarsoul@gmail.com?part=3D4
