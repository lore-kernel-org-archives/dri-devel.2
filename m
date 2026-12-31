Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA92606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nm2DiIjv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85C0E10F0F9;
	Thu, 31 Dec 2026 01:29:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CBCB10F0F9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:29:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 60A8560233;
 Thu, 31 Dec 2026 01:29:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C991F000DA;
 Thu, 31 Dec 2026 01:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798680545;
 bh=t5rmDd7Ru308kfYmDSYg5EIeShp8VtHBt3D6BgQg0q8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nm2DiIjvQ8TskzygIw1NxCPjEisvfA7tYoZDqqQn+wYr3Cf6ksi6E6Swt7y4aHinU
 Mv9TsqkxH3LDytd/W3OC6DteaCkLBM+cETBAsAq14bkxa5CfkTZd0urbySPS3LOGXu
 kvQnxUF9eCkEgl1fq+WSv43KOYE91y7JjtIwgjvD309fUAIhu8rwSR1ryOupuvHEKj
 V1VLivpRFXcBK5mtWiMNJOetVlbvczW7ki7v0YWSHh8xJhNsX6K6HpbtJ93r29IqWn
 8cUi/MTG97i7r/Q/AbewjWgXo0+QbwRVnTWIEsu7alHEba4FNLgSnPk+jiRF83XdU7
 jhrTICUfrrW+Q==
Message-ID: <sashiko-outbox-293473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] drm/tests: hdmi: Add ALLM and AVI VIC override
 coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-hdmi21-allm-v1-10-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
 <20261231-hdmi21-allm-v1-10-e7318ba37732@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 01:29:04 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tests: modeset locks leaked on KUNIT_ASSERT abort in new
  HDMI tests
--

commit b95019a00fa865843664782e9cb7506a08829536
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add ALLM and AVI VIC override coverage

This commit adds KUnit tests to the HDMI state helper test suite covering
the "allm_mode" connector property, HF-VSIF selection, and the HDMI 1.4b
4Kx2K AVI VIC override.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 325ad781b5315..458f6c0b7add3 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -538,6 +540,139 @@ static void drm_test_check_broadcast_rgb_crtc_mode_=
not_changed(struct kunit *tes

[ ... ]

> +static void drm_test_check_allm_mode(struct kunit *test)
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
> +	KUNIT_ASSERT_FALSE(test, conn->state->hdmi.allm);
> +
> +	state =3D drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
> +	state->allow_modeset =3D false;
> +
> +retry_conn_state:
> +	new_conn_state =3D drm_atomic_get_connector_state(state, conn);
> +	if (PTR_ERR(new_conn_state) =3D=3D -EDEADLK) {
> +		drm_atomic_commit_clear(state);
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_conn_state;
> +	}
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
> +	new_conn_state->allm_mode =3D params->allm_mode;
> +
> +	ret =3D drm_atomic_check_only(state);
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[ ... ]

> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);
> +}

[Severity: Low]
Can a failing KUNIT_ASSERT_* here leak the modeset locks held in ctx?

drm_kunit_helper_enable_crtc_connector() returns with connection_mutex and
crtc->mutex held in ctx.  If an assertion such as KUNIT_ASSERT_EQ() after
drm_atomic_check_only() fails, KUnit aborts via kthread_exit(0) and skips
drm_modeset_drop_locks() and drm_modeset_acquire_fini().

Exiting with locks held triggers debug_check_no_locks_held() in do_exit(),
disabling lockdep for the rest of the run, and hits
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini() during KUnit
device teardown.

The same pattern appears in
drm_test_check_h14b_4k_avi_vic_override_with_hf_vsif(),
drm_test_check_h14b_4k_avi_vic_unchanged_on_non_4k_mode(), and
drm_test_check_allm_mode_hdmi_1_4().

Using a KUnit cleanup action for ctx, or dropping the locks before
assertions that do not need them, would avoid exiting with locks held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-hdmi21-all=
m-v1-0-e7318ba37732@collabora.com?part=3D10
