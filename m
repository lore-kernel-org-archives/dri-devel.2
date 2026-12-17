Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E232606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8QUZnXW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2F7C113075;
	Thu, 17 Dec 2026 13:38:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0673113075
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:38:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 259F362527;
 Thu, 17 Dec 2026 13:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1261F00936;
 Thu, 17 Dec 2026 13:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514727;
 bh=xbpVub2g/HYtyUFM/zX0p6qVWm6w7mnt9ely0wgJQ94=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m8QUZnXWvIpQD/3yNyITBid0OGCzXigEvrDKs+4HLwPwhuw9ixYjVpV0+c4yj2EU2
 36HulU5ltuaIQdpoDNXSyAT9gXpdu1egv95JDnbRrxuLFLqXGimDTppDPz252Rewon
 JfNSdrV8wh4iQ29EI58Q6/BU/x/SPZNlBSoPfJe0j+9h8lSwAeIro1JMnxD8L9wvjN
 K2+IBsnNN4Jwl4kfZbRW0AewfywmYjgIy4txo3e3yIDX01Fvk6k+tlVcres/99fUCQ
 U57LvhGbX8M0VW+dPnohH5LXERtbxiqpt/r01O6m3+jmmChZPNjVwwa941rI2gVmG/
 2wiKN2k7ZrEdQ==
Message-ID: <sashiko-outbox-275376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/24] drm/tests: hdmi: Verify SCDC resync on hotplug
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-21-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-21-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:38:46 +0000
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
- [Low] drm/tests: KUNIT_ASSERT in sync_scdc tests leaks held modeset
  locks
--

commit 193ebd897cbcbb3de4e38c7a6eca631a20e1bd39
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Verify SCDC resync on hotplug

This commit adds KUnit tests verifying SCDC scrambling recovery and CRTC
resets through drm_connector_hdmi_sync_scdc(),
drm_atomic_helper_connector_hdmi_hotplug(), and
drm_atomic_helper_connector_hdmi_force_ctx().

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index bfa72824cc16f..1fb8041e0287e 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -4817,12 +4820,326 @@ static struct kunit_suite drm_atomic_helper_conn=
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

[Severity: Low]
Can these KUNIT_ASSERT_EQ() calls exit the test kthread while holding the
modeset locks in ctx?

drm_kunit_helper_enable_crtc_connector() acquires mode_config.connection_mu=
tex
and crtc->mutex into ctx.  If either assertion fails, KUNIT_ASSERT_* aborts
the kthread immediately via kthread_exit() without calling
drm_modeset_drop_locks() or drm_modeset_acquire_fini().

This triggers debug_check_no_locks_held() in do_exit() (disabling lockdep f=
or
the rest of the run) and hits WARN_ON(!list_empty(&lock->head)) in
drm_modeset_lock_fini() during KUnit teardown.

The same applies to the KUNIT_ASSERT_* checks after sync_scdc_test_init() in
drm_test_hdmi_sync_scdc(), drm_test_hdmi_sync_scdc_hotplug(), and
drm_test_hdmi_sync_scdc_force_ctx().  Dropping the locks before failing (or
using KUNIT_EXPECT_* with a cleanup path) would avoid exiting with locks he=
ld.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D21
