Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE89606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyFPwxiI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76C3410F0D6;
	Thu, 17 Dec 2026 21:40:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26B8B10F0D6
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:39:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5D05A611D7;
 Thu, 17 Dec 2026 21:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011161F000DA;
 Thu, 17 Dec 2026 21:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543593;
 bh=3BmY+35IlTKxaHPxqRn/xzL94eGkqMbuL8X7RcaWOGY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AyFPwxiIX2id2dRJcdDoBVj5fy6RUwthVCDiwaFarH6fq7VHnZ8RFhHI4D/HfBPU3
 C+kng/GzLC2odG2MiPmvVM6tawg+NsXyd7pquv1hATULOvfvRfN+Pvn1sVZYQuWzQl
 waaNHoJzhccwUbl2C+jzNVDfy21ImW92LXt+iWKHdM393pp/fJ2AJ7Her2Rk73clCs
 Lwb3NzaOVsD1cOl6k7/zHJCg026ZhgKwHgHOFJH9Md4rY7V/ydt8514CNx+mOYBdia
 cvHsPAb6VgoiYrw0n3scKcVSJR3E1cGt/ghbVyUc9anyb53M04uF/ZA51A+84FpLyk
 kQOobuKIOi6fw==
Message-ID: <sashiko-outbox-276275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/24] drm/tests: hdmi: Verify SCDC resync on hotplug
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-21-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v4-21-47945d3f6b71@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:39:52 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tests: KUNIT_ASSERT in sync_scdc tests leaks held modeset
  locks
- [Low] drm/tests: sync_scdc tests omit clock ratio bit in
  SCDC_TMDS_CONFIG
--

commit 4bbfe3e3ea55a35f2d08b5e7e6391ef80ccea0cd
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Verify SCDC resync on hotplug

This commit adds KUnit tests for drm_connector_hdmi_sync_scdc() and the
HDMI hotplug and .force_ctx() helpers, using an encoder enable counter to
detect CRTC resets.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 82ae4a86c850a..bf5f974c938ef 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -4836,12 +4839,326 @@ static struct kunit_suite drm_atomic_helper_conn=
ector_hdmi_scrambling_test_suite

[ ... ]

> +static struct drm_atomic_helper_connector_hdmi_priv *
> +sync_scdc_test_init(struct kunit *test,
> +		    const struct drm_connector_hdmi_funcs *hdmi_funcs,
> +		    u8 vic, bool xfer_err, struct drm_modeset_acquire_ctx *ctx)
> +{

[ ... ]

> +	drm_modeset_acquire_init(ctx, 0);
> +
> +retry_conn_enable:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, &priv->drm,
> +						     priv->crtc,
> +						     &priv->connector,
> +						     mode, ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(ctx);
> +		if (!ret)
> +			goto retry_conn_enable;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	KUNIT_ASSERT_EQ(test, priv->encoder_enable_count, 1);
> +
> +	return priv;
> +}

[Severity: Low]
Can these KUNIT_ASSERT_EQ() calls leak the modeset locks held in ctx?

drm_kunit_helper_enable_crtc_connector() leaves modeset locks held in the
stack-allocated ctx.  If an assertion fails here, or later in the callers
before drm_modeset_drop_locks(), KUnit aborts the test kthread without
releasing the locks or finalizing ctx.

That hits debug_check_no_locks_held() in do_exit() and
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini() during
teardown, as the locks stay linked on the exited stack.  Releasing ctx
at the end of sync_scdc_test_init() or via a KUnit action avoids this.

[ ... ]

> +static const struct drm_hdmi_sync_scdc_test drm_hdmi_sync_scdc_params[] =
=3D {
> +	{
> +		.desc =3D "scrambling lost",
> +		.vic =3D 97,
> +		.plugged =3D true,
> +		.expected_reset =3D true,
> +	},
> +	{
> +		.desc =3D "scrambling active",
> +		.vic =3D 97,
> +		.plugged =3D true,
> +		.tmds_config =3D SCDC_SCRAMBLING_ENABLE,
> +	},

[Severity: Low]
Should this use SCDC_TMDS_CONFIG_SCRAMBLED instead of
SCDC_SCRAMBLING_ENABLE alone?

VIC 97 (594 MHz) also requires SCDC_TMDS_BIT_CLOCK_RATIO_BY_40, which
SCDC_TMDS_CONFIG_SCRAMBLED includes earlier in this file.

Expecting no CRTC reset here and in drm_test_hdmi_sync_scdc_hotplug() with
only SCDC_SCRAMBLING_ENABLE set will fail once
drm_connector_hdmi_sync_scdc() checks both bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v4-0-47945d3f6b71@collabora.com?part=3D21
