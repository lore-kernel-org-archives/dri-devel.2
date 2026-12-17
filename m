Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EE6606A683
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzzTF/1C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32DF910EFE7;
	Thu, 17 Dec 2026 13:35:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A266E10EFCB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:35:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E1974038D;
 Thu, 17 Dec 2026 13:35:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8601F00936;
 Thu, 17 Dec 2026 13:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514541;
 bh=uNA0dR2qp6BJ85Cv5TV3foNYcomUijg2BW5X9GQzExc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LzzTF/1Cw7/PVuklPSq/GKwuFoLjQpB6v5bmOnqEdlqQgSMYNfePixR+lkZmP5pzy
 M6ybNL1uZS/VngNrNGbIJT3ONTk0nZIaXskS5EW9TjAz+BFdcArPwMrRRyMzjv64vW
 Cp1QhZkqBOG034rUFayqcVDDCHPoff4zScH2tBG+2IbshgGYEPM1M6SNg4QyKWjdsn
 W96Qb9u3p4s3pm1D1EdPVPIV4xn4mJ937EBCOCsz39sn6L/s/XQJMXG2JTsLmwFPWF
 9wHnODMa+OHQ5jmt7V89ThQyu1LBmFeHDsb8KHiC3teOmAaLHjCiw1zr0ZZhWfaeAk
 oj6XXQ4RuFCew==
Message-ID: <sashiko-outbox-275370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/24] drm/tests: hdmi: Add SPD InfoFrame
 vendor/product coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-19-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-19-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:35:40 +0000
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
- [Low] drm/tests: leaked modeset locks on abort in
  drm_test_check_spd_infoframe()
--

commit ef80cb1e8e0336fca220f4a1880aab5d272c3cc8
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add SPD InfoFrame vendor/product coverage

This commit adds parametrized KUnit tests verifying that vendor and product
strings are properly zero-padded and packed into the HDMI SPD InfoFrame in
both the connector state and the buffer passed to .write_infoframe().

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index c2433c2db7dbc..325ad781b5315 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -3473,6 +3476,167 @@ static void drm_test_check_infoframes(struct kuni=
t *test)

[ ... ]

> +static void drm_test_check_spd_infoframe(struct kunit *test)
> +{

[ ... ]

> +	drm_modeset_acquire_init(&ctx, 0);
> +
> +retry_conn_enable:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, drm,
> +						     crtc, conn,
> +						     preferred,
> +						     &ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_conn_enable;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	KUNIT_ASSERT_EQ(test, priv->hdmi_update_failures, 0);
> +
> +	conn_state =3D conn->state;
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +	KUNIT_ASSERT_TRUE(test, conn_state->hdmi.infoframes.spd.set);
> +
> +	frame =3D &conn_state->hdmi.infoframes.spd.data.spd;
> +
> +	KUNIT_EXPECT_MEMEQ(test, frame->vendor, param->expected_vendor,
> +			   sizeof(frame->vendor));
> +	KUNIT_EXPECT_MEMEQ(test, frame->product, param->expected_product,
> +			   sizeof(frame->product));
> +
> +	KUNIT_ASSERT_EQ(test, priv->spd_infoframe_len, HDMI_INFOFRAME_SIZE(SPD)=
);
> +	KUNIT_EXPECT_EQ(test, priv->spd_infoframe[0], HDMI_INFOFRAME_TYPE_SPD);
> +
> +	payload =3D priv->spd_infoframe + HDMI_INFOFRAME_HEADER_SIZE;
> +	KUNIT_EXPECT_MEMEQ(test, payload, param->expected_vendor,
> +			   HDMI_SPD_INFOFRAME_VENDOR_LEN);
> +	KUNIT_EXPECT_MEMEQ(test, payload + HDMI_SPD_INFOFRAME_VENDOR_LEN,
> +			   param->expected_product,
> +			   HDMI_SPD_INFOFRAME_PRODUCT_LEN);
> +	KUNIT_EXPECT_EQ(test,
> +			payload[HDMI_SPD_INFOFRAME_VENDOR_LEN +
> +				HDMI_SPD_INFOFRAME_PRODUCT_LEN],
> +			HDMI_SPD_SDI_PC);
> +
> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);
> +}

[Severity: Low]
Can a failing KUNIT_ASSERT_* here leak the modeset locks held in ctx?

drm_kunit_helper_enable_crtc_connector() returns with the modeset ww_mutex
locks still held in ctx.  If any of the KUNIT_ASSERT_* checks fail, KUnit
aborts the test kthread via kthread_exit(0), skipping
drm_modeset_drop_locks() and drm_modeset_acquire_fini().

Exiting with held locks triggers debug_check_no_locks_held() (disabling
lockdep for subsequent tests) and causes KUnit teardown to hit
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini() while the
locks remain linked to the exited thread's stack ctx.

Dropping the locks before failing (or registering a KUnit cleanup action
for ctx) would avoid this, and the spd_infoframe checks do not need the
modeset locks held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D19
