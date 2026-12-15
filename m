Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC676606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBB8BePv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CD0410E2B4;
	Tue, 15 Dec 2026 13:08:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B5C210FE84
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:08:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C542E61543
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CF51F01564;
 Tue, 15 Dec 2026 13:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340102;
 bh=GlYhEWhpdE81Y/3NjV89Dt0t6ZwKs6BBYAfnPRWFojc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KBB8BePvxAyZUHnpWdjibC7228RThQ2McC6lk+pA8z5t3CrwQv3VEhlm8HAFCVgM2
 miLGIdoE0aW6lrdFjumjjj1NeVGytbPT64XPhNccajQ+/cnDygl+rRV91OklVVXUcF
 VQUdPTXWyezHygHIDbDwIhfFIw7MAgrcLdFJeL1uZgUyk4CDCq5dyqkA3okk73fcSs
 ux06e6SRo7VefygmpEqhbqdEgbgHubdBWxUbB7jUJDT0NQvN9BlhgelqnE6purPq/e
 IAOj39OlvcpmS+18yu7HnC7cAcBEjEvQJTeyyJoupXxW6YA66hxo1CwfcCoKIrcSKw
 nmecME01AF0xQ==
Message-ID: <sashiko-outbox-270640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 05/10] drm/tests: atomic: Add tests for
 drm_atomic_commit_fill_with_defaults()
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-5-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-5-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:08:21 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tests: modeset locks unlocked from separate KUnit cleanup
  kthread
--

commit 2f78e1e33c2a4928e926c7da1de5184531c1f4fb
Author: Maxime Ripard <mripard@kernel.org>

drm/tests: atomic: Add tests for drm_atomic_commit_fill_with_defaults()

This commit adds six KUnit tests covering
drm_atomic_commit_fill_with_defaults(), checking output reset, commit
execution, zpos normalization, color management flags, and no-modeset
re-application.

> diff --git a/drivers/gpu/drm/tests/drm_atomic_test.c b/drivers/gpu/drm/te=
sts/drm_atomic_test.c
> index 5e156d09e56f1..fb609068d3aca 100644
> --- a/drivers/gpu/drm/tests/drm_atomic_test.c
> +++ b/drivers/gpu/drm/tests/drm_atomic_test.c

[ ... ]

> @@ -142,13 +148,432 @@ static struct kunit_case drm_atomic_get_connector_=
for_encoder_tests[] =3D {

[ ... ]

> +static void drm_test_check_fill_with_defaults(struct kunit *test)
> +{

[ ... ]

> +	ctx =3D drm_kunit_helper_acquire_ctx_alloc(test, 0);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx);
> +
> +retry_enable:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, drm,
> +						     priv->crtc,
> +						     &priv->connector,
> +						     mode, ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(ctx);
> +		if (!ret)
> +			goto retry_enable;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	state =3D drm_kunit_helper_atomic_state_alloc(test, drm, ctx);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
> +
> +retry_fill:
> +	ret =3D drm_atomic_commit_fill_with_defaults(NULL, state);
> +	if (ret =3D=3D -EDEADLK) {
> +		drm_atomic_commit_clear(state);
> +		ret =3D drm_modeset_backoff(ctx);
> +		if (!ret)
> +			goto retry_fill;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[ ... ]

> +	new_conn_state =3D drm_atomic_get_new_connector_state(state, &priv->con=
nector);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_conn_state);
> +	KUNIT_EXPECT_NULL(test, new_conn_state->crtc);
> +}

[Severity: Medium]
Do all six new tests exit while still holding the modeset locks on ctx?

drm_kunit_helper_acquire_ctx_alloc() defers drm_modeset_drop_locks() and
drm_modeset_acquire_fini() to a KUnit cleanup action, but
kunit_run_case_catch_errors() runs the test case and its cleanup in two
separate kthreads.

On every run, the test kthread exits via do_exit() still holding
ctx->ww_ctx and the modeset ww_mutexes, tripping
debug_check_no_locks_held() under CONFIG_LOCKDEP.

The cleanup kthread then unlocks those mutexes from a different task,
hitting MUTEX_WARN_ON(__owner_task(owner) !=3D current) in
__mutex_unlock_slowpath() under CONFIG_DEBUG_MUTEXES.

Dropping the locks and finalizing the acquire context in the test kthread
before returning (and before any KUNIT_ASSERT_*() that can abort the
thread) would avoid both splats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D5
