Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A405606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOq/8jga
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D06710E271;
	Fri, 18 Dec 2026 09:52:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AD2110E271
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:51:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5EDE261255
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:51:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049491F000DB;
 Fri, 18 Dec 2026 09:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587513;
 bh=L+FEB83YY1ODgGkdMkE6VlrA76jbuGQN0oaDdUS1iA8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iOq/8jgavFI+HBXkhePBA79pEx/IvKhDTdEqO3FwGxdRdIGm+pUvhXWT3ACoZAaBJ
 VL9H/3sj8MjS0Bt1hsoz29T+INoKJ+0FaQjNMdJV8M7fIETLFc59E9TtkDqhTOZR15
 bKPAR04AsRYjntbVwihB39PX8r1StdyzfUo6NUEzEnx4cJ+096s6KAqND5TtsF3t1u
 Ab8MVtna5M9cgTkdUCMyCg3HSrCJKR++pmKV/DnZYYtcX1NzVqCbzsZ5MfsDWw4HeA
 uexGjOlMyxs23MYtrJwuu2N91DZv33MtmBjJXFQsZ/Vj1hsTe8UDSN+XRWSirOye59
 j8mjP/HM9UqVg==
Message-ID: <sashiko-outbox-277235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 4/9] drm/tests: atomic: Add tests for
 drm_atomic_commit_fill_with_defaults()
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-reset-state-flag-v15-4-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
 <20261218-drm-reset-state-flag-v15-4-3e176d137240@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:51:52 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/tests: modeset locks leaked on KUNIT_ASSERT_* abort in
  atomic tests
- [Low] drm/tests: colorop leaked if drm_plane_colorop_curve_1d_init()
  fails
- [Low] drm/tests: unused drm_auth.h and drm_file.h includes in
  drm_atomic_test.c
--

commit 77e47e99f33c2e70172e35dd54fceda9aaad7538
Author: Maxime Ripard <mripard@kernel.org>

drm/tests: atomic: Add tests for drm_atomic_commit_fill_with_defaults()

This commit adds a KUnit test suite covering
drm_atomic_commit_fill_with_defaults(), including reset and commit behavior,
color management and color pipeline change flags, zpos normalization, and
preserving active configurations without a modeset.

> diff --git a/drivers/gpu/drm/tests/drm_atomic_test.c b/drivers/gpu/drm/te=
sts/drm_atomic_test.c
> index 5e156d09e56f1..69f9071fc2d39 100644
> --- a/drivers/gpu/drm/tests/drm_atomic_test.c
> +++ b/drivers/gpu/drm/tests/drm_atomic_test.c
> @@ -2,12 +2,17 @@
>  /*
>   * Kunit test for drm_atomic functions
>   */
> +
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_state_helper.h>
>  #include <drm/drm_atomic_uapi.h>
> +#include <drm/drm_auth.h>
> +#include <drm/drm_colorop.h>
>  #include <drm/drm_encoder.h>
> +#include <drm/drm_file.h>
>  #include <drm/drm_kunit_helpers.h>
>  #include <drm/drm_modeset_helper_vtables.h>
> +#include <drm/drm_property.h>

[Severity: Low]
Are drm/drm_auth.h and drm/drm_file.h needed here?  Nothing in this file
uses declarations from either header since every call to
drm_atomic_commit_fill_with_defaults() passes NULL for file_priv.

[ ... ]

> +static void drm_test_check_fill_with_defaults(struct kunit *test)
> +{

[ ... ]

> +	drm_modeset_acquire_init(&ctx, 0);
> +
> +retry_enable:
> +	ret =3D drm_kunit_helper_enable_crtc_connector(test, drm,
> +						     priv->crtc,
> +						     &priv->connector,
> +						     mode, &ctx);
> +	if (ret =3D=3D -EDEADLK) {
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_enable;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	state =3D drm_kunit_helper_atomic_state_alloc(test, drm, &ctx);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
> +
> +retry_fill:
> +	ret =3D drm_atomic_commit_fill_with_defaults(NULL, state);
> +	if (ret =3D=3D -EDEADLK) {
> +		drm_atomic_commit_clear(state);
> +		ret =3D drm_modeset_backoff(&ctx);
> +		if (!ret)
> +			goto retry_fill;
> +	}
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[ ... ]

> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);
> +}

[Severity: Low]
Can a failing KUNIT_ASSERT_* here leak the modeset locks held in ctx?

If an assertion fails after drm_kunit_helper_enable_crtc_connector() or
drm_atomic_commit_fill_with_defaults() acquires locks, KUnit exits the test
kthread immediately via kunit_try_catch_throw() without running
drm_modeset_drop_locks(&ctx) or drm_modeset_acquire_fini(&ctx).  That leaves
ww_mutex locks held on thread exit (tripping lockdep in do_exit()) and hits
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini() during KUnit
device teardown.

The same pattern appears in all six new tests.  Registering a KUnit action
to drop and finalize a test-managed acquire context, or using KUNIT_EXPECT_*
with a cleanup path before dropping locks, would avoid this.

[ ... ]

> +static void drm_test_check_fill_with_defaults_color_pipeline(struct kuni=
t *test)
> +{

[ ... ]

> +	/* Freed through the funcs destroy hook by drm_mode_config_cleanup() */
> +	colorop =3D kzalloc_obj(*colorop);
> +	KUNIT_ASSERT_NOT_NULL(test, colorop);
> +
> +	ret =3D drm_plane_colorop_curve_1d_init(drm, colorop, priv->plane,
> +					      &drm_atomic_test_colorop_funcs,
> +					      BIT(DRM_COLOROP_1D_CURVE_SRGB_EOTF),
> +					      DRM_COLOROP_FLAG_ALLOW_BYPASS);
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[Severity: Low]
Does this leak colorop if drm_plane_colorop_curve_1d_init() fails early?

If drm_mode_object_add() inside drm_plane_colorop_init() returns an error,
colorop is never added to dev->mode_config.colorop_list, so
drm_mode_config_cleanup() will not call colorop->funcs->destroy(colorop)
when KUNIT_ASSERT_EQ() aborts the test.  Freeing colorop when ret is
non-zero and !colorop->dev before the assertion would avoid the leak without
double-freeing a registered colorop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-reset-=
state-flag-v15-0-3e176d137240@kernel.org?part=3D4
