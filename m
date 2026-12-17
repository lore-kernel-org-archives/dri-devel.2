Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396E606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0U5LrE0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFE1110E08D;
	Thu, 17 Dec 2026 21:38:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CB5010E08D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:38:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD04361276;
 Thu, 17 Dec 2026 21:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553E41F000DB;
 Thu, 17 Dec 2026 21:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543499;
 bh=rEGqJwQXUZrytLPA+wqhr5LkgS58WRCKYq2JVdMun8Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m0U5LrE03HR/Iz1LM0CC7p/bL4X1aRRXQir4trrvC+9wEIamb0xXUW4Fri/j/wPi4
 PLOB0UN95q7gyWx21cjaZzrhjx7kuBXNC1fH1coCNEX8/9Z3vpudF0IoAtkhcBid2J
 cCPssnu24Q4uMQLjHYooB1OuONEx1J9nilpZ6C4c3PXtLaD6Qbt37mO43htAJXzfdh
 t6WS1stAAwCz3O3et8c1crPbt7vMJXQkZO9LMekBkYAEhjFIuYJGAWSf8zE8hCdcpX
 bjgGKPcB21aYABzgUlB1HUl2lwWJicNJa3qs8jYYokPTl6X0lIYg0i63u5DBGAXlr3
 u+P1lKir4RFBg==
Message-ID: <sashiko-outbox-276270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/24] drm/tests: hdmi: Verify scrambler_needed
 computation
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-18-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v4-18-47945d3f6b71@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:38:17 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tests: modeset locks leaked on KUNIT_ASSERT failure in
  scrambler tests
--

commit 29e79ca8427e4360d700b77c747d2125e79b369c
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Verify scrambler_needed computation

This commit adds five KUnit tests to drm_hdmi_state_helper_test.c to verify
that scrambler_needed is computed from the TMDS character rate across
different modes, formats, and color depths, and is cleared when switching
back to a low-rate mode.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 3437a0a528c0e..c2433c2db7dbc 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -2264,6 +2292,363 @@ static void drm_test_check_disable_connector(stru=
ct kunit *test)

[ ... ]

> +static void drm_test_check_scrambler_needed_cleared(struct kunit *test)
> +{

[ ... ]

> +	drm_modeset_acquire_init(&ctx, 0);
> +
> +retry_conn_enable:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, drm, crtc, conn,
> +						     preferred, &ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_conn_enable;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_GT(test, conn->state->hdmi.tmds_char_rate,
> +			HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
> +	KUNIT_ASSERT_TRUE(test, conn->state->hdmi.scrambler_needed);
> +
> +retry_conn_low_rate:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, drm, crtc, conn,
> +						     low_rate_mode, &ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_conn_low_rate;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_LE(test, conn->state->hdmi.tmds_char_rate,
> +			HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
> +	KUNIT_EXPECT_FALSE(test, conn->state->hdmi.scrambler_needed);
> +
> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);
> +}

[Severity: Low]
Can these KUNIT_ASSERT_* calls leak the modeset locks held in ctx?
drm_kunit_helper_enable_crtc_connector() acquires connection_mutex and
crtc->mutex under ctx and leaves them held until the cleanup at the end of
the test.

If an assertion fails while those locks are held, KUnit aborts the test
kthread via kthread_exit() without running drm_modeset_drop_locks(&ctx).
do_exit() then reports a lockdep splat, and kunit_cleanup() hits
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini().

The other four scrambler tests added here have the same issue.  Using
KUNIT_EXPECT_* and jumping to drm_modeset_drop_locks(&ctx) and
drm_modeset_acquire_fini(&ctx) on failure (or dropping locks before
asserting) would avoid exiting with locks held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v4-0-47945d3f6b71@collabora.com?part=3D18
