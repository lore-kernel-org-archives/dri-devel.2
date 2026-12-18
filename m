Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C90B606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFxd1I8S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1D4910E0CB;
	Fri, 18 Dec 2026 09:18:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CF9B11350E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:18:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3720041FDD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:18:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074991F000D9;
 Fri, 18 Dec 2026 09:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585523;
 bh=+N9gIMVWkOoHiiX3EV0GsSjnhKyu1xxJjJr+Kdh07O4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MFxd1I8SCu7Oi0M908MnX9AncsEg2p33hFq7PqLmFmKWgGUKxJqczjIcSCSxawDlM
 HJWMKA5jyiIc7ZXnO/gDkZT1gUNHl0Hd5zkKhunyvYkjLNXgXHB7XwNteaOfgxKxS+
 bpo2VC4UkGtE3qptO3T+ueqID161biIaxXXlkAY79uI3oghPVksj2pnPwQtBtWv9JT
 n+Mco1BnD6MlgbttWBswy2mRH0+oHoKNiFkkEABlalZYlvH/wsnd2DWSqzM2fM9not
 RdC88MEnBEVh2awvUL+Jwpb/eUVfLONHNKVShyQlpxaHatD3uD8uCUH37jldJd3BKi
 E2ZgVDUF4DTtA==
Message-ID: <sashiko-outbox-277143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 14/29] drm/tests: Add tests for the atomic state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-14-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-14-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:18:42 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/tests: unsynchronized writes to global
  drm_atomic_sro_status race with DRM
- [Low] drm/tests: uninitialized dma_obj read after
  kunit_warning_suppress()
- [Low] drm/tests: wrong mode comment for CEA VIC 4 in
  SRO_TEST_OTHER_MODE_VIC
- [Low] drm/tests: UAF in drm_mode_config_cleanup() on cropped plane
  test OOM
- [Low] drm/tests: leak of sro_state, drm_device ref, and states on
  KUNIT_ASSERT abort
- [Low] drm/tests: KUNIT_ASSERT abort leaks modeset locks and
  ww_acquire_ctx
--

commit 09dbe8985e4117dbe64553453295a4fd672e7827
Author: Maxime Ripard <mripard@kernel.org>

drm/tests: Add tests for the atomic state readout

This commit adds KUnit test suites covering the DRM atomic state readout
container API, state check and comparison helpers, readout modes, initial
state creation, and GEM DMA helper.

> diff --git a/drivers/gpu/drm/tests/drm_atomic_state_readout_test.c b/driv=
ers/gpu/drm/tests/drm_atomic_state_readout_test.c
> new file mode 100644
> index 0000000000000..c29baa2860845
> --- /dev/null
> +++ b/drivers/gpu/drm/tests/drm_atomic_state_readout_test.c

[ ... ]

> +#define SRO_TEST_MODE_VIC	16	/* 1920x1080@60Hz */
> +#define SRO_TEST_OTHER_MODE_VIC	4	/* 640x480@60Hz */

[Severity: Low]
CEA VIC 4 is 1280x720@60Hz (as documented in SRO_TEST_SCALED_MODE_VIC later
in this file), while 640x480@60Hz is CEA VIC 1.  Should either the VIC value
or the comment be updated to match?

[ ... ]

> +static void drm_test_sro_state_install(struct kunit *test)
> +{

[ ... ]

> +	sro_state =3D drm_atomic_sro_state_alloc(&priv->drm);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, sro_state);
> +
> +	plane_state =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_state);

[ ... ]

> +	drm_atomic_helper_sro_install_state(sro_state);
> +
> +	/* The read out states are now owned by the objects */
> +	KUNIT_ASSERT_PTR_EQ(test, priv->plane->state, plane_state);
> +	KUNIT_ASSERT_PTR_EQ(test, priv->crtc->state, crtc_state);
> +	KUNIT_ASSERT_PTR_EQ(test, connector->state, conn_state);
> +	KUNIT_ASSERT_PTR_EQ(test, obj->state, obj_state);
> +	KUNIT_EXPECT_TRUE(test, priv->crtc->state->active);
> +
> +	/*
> +	 * Freeing the container after the installation must not destroy
> +	 * the installed states.
> +	 */
> +	drm_atomic_sro_state_free(sro_state);

[Severity: Low]
Can a failing KUNIT_ASSERT_* here leak sro_state and its drm_device
reference?

drm_atomic_sro_state_alloc() takes a drm_dev_get() reference that is only
dropped by drm_atomic_sro_state_free().  If one of the KUNIT_ASSERT_PTR_EQ()
checks or earlier state allocations aborts the test, drm_managed_release()
never runs during teardown, leaking priv->drm and the vblank worker kthread
started by drm_vblank_init().

The same pattern appears in drm_test_sro_state_set_get(),
drm_test_sro_state_install_replaces_state(),
drm_test_sro_state_install_partial(), and the drm_atomic_sro_compare tests
for manually created object states.  Registering cleanup with
kunit_add_action_or_reset() would avoid leaking them on assertion failures.

[ ... ]

> +static void drm_test_sro_readout_and_compare(struct kunit *test)
> +{

[ ... ]

> +	drm_modeset_acquire_init(&ctx, 0);
> +
> +	commit =3D drm_kunit_helper_atomic_state_alloc(test, &priv->drm, &ctx);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, commit);
> +
> +	crtc_state =3D drm_atomic_get_crtc_state(commit, priv->crtc);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);

[ ... ]

> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);
> +}

[Severity: Low]
Does a failing KUNIT_ASSERT_* between drm_modeset_acquire_init() and
drm_modeset_acquire_fini() exit the test kthread with modeset locks and
ww_acquire_ctx still held?

A failed KUNIT_ASSERT_* aborts via kthread_exit(0) without running
drm_modeset_drop_locks(&ctx) or drm_modeset_acquire_fini(&ctx).  Under
CONFIG_PROVE_LOCKING this trips debug_check_no_locks_held() in do_exit()
(disabling lockdep kernel-wide), and leaves acquired locks linked into dead
stack memory so drm_mode_config_cleanup() hits WARN_ON(!list_empty(&lock->h=
ead))
in drm_modeset_lock_fini().

drm_test_sro_readout_and_compare_scope(), drm_test_sro_readout_no_modeset(),
and drm_test_sro_readout_and_compare_blanked() have the same issue, includi=
ng
on functional KUNIT_ASSERT_* checks after drm_atomic_check_only() and
drm_atomic_helper_swap_state().

[ ... ]

> +static void drm_test_sro_readout_mode_exit(struct kunit *test)
> +{
> +	drm_atomic_sro_status =3D (unsigned long)test->priv;
> +}

[ ... ]

> +	drm_atomic_sro_status =3D DRM_ATOMIC_SRO_ENABLED;
> +	ret =3D drm_atomic_helper_sro_readout_state(&priv->drm);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOTSUPP);
> +	KUNIT_EXPECT_NULL(test, priv->plane->state);
> +	KUNIT_EXPECT_NULL(test, priv->crtc->state);
> +
> +	drm_atomic_sro_status =3D DRM_ATOMIC_SRO_SKIP_MISSING_READOUT;
> +	ret =3D drm_atomic_helper_sro_readout_state(&priv->drm);

[Severity: Medium]
Can these unsynchronized writes to global drm_atomic_sro_status race with
live DRM drivers?

CONFIG_DRM_KUNIT_TEST is tristate and can run on a live system (via module
load, debugfs, or built-in alongside async driver probes).  Because
drm.atomic_readout is a read-only module parameter, DRM core reads
drm_atomic_sro_status without locking on every blocking atomic commit
(commit_tail() -> drm_atomic_sro_readout_and_compare() ->
drm_atomic_sro_device_can_readout()) and during bridge attachment:

CPU0                                 CPU1
drm_test_sro_readout_mode_skip_...()
  drm_atomic_sro_status =3D
    DRM_ATOMIC_SRO_SKIP_MISSING_READOUT
                                     drm_bridge_attach()
                                       reads drm_atomic_sro_status
                                       binds ..._funcs_with_sro
                                         <-- wrong vtable for live bridge
  drm_atomic_sro_status =3D saved

Besides the KCSAN data race, a live bridge attaching concurrently can
permanently bind drm_bridge_priv_state_funcs_with_sro despite lacking SRO
hooks, and concurrent blocking commits can observe transient mode changes
even when booted with drm.atomic_readout=3D0.

[ ... ]

> +	expected =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, expected);
> +	drm_framebuffer_get(fb);
> +	expected->fb =3D fb;

[ ... ]

> +	actual =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, actual);

[Severity: Low]
Can an allocation failure for actual cause a use-after-free of fb during
teardown?

If KUNIT_ASSERT_NOT_ERR_OR_NULL(test, actual) aborts, expected is never
destroyed and keeps its extra reference on fb.  During LIFO KUnit teardown,
mock_fb_cleanup() drops fb's refcount from 2 to 1 so fb stays on
mode_config.fb_list, kunit_kzalloc()'s cleanup then frees fb, and
drm_mode_config_cleanup() hits WARN_ON(!list_empty(&dev->mode_config.fb_lis=
t))
and dereferences the freed fb.

[ ... ]

> +static void drm_test_sro_gem_dma_create_custom_driver(struct kunit *test)
> +{
> +	struct drm_gem_dma_object *dma_obj;
> +	struct drm_device *drm;
> +
> +	if (!IS_ENABLED(CONFIG_BUG))
> +		kunit_skip(test, "requires CONFIG_BUG");
> +
> +	drm =3D sro_test_gem_device_create(test, &sro_test_gem_custom_driver);
> +
> +	kunit_warning_suppress(test) {
> +		dma_obj =3D drm_atomic_helper_sro_create_gem_dma_object(drm,
> +								      SRO_TEST_DMA_ADDR,
> +								      PAGE_SIZE);
> +		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
> +	}
> +
> +	KUNIT_ASSERT_TRUE(test, IS_ERR(dma_obj));
> +	KUNIT_EXPECT_EQ(test, PTR_ERR(dma_obj), -EOPNOTSUPP);
> +}

[Severity: Low]
Can IS_ERR(dma_obj) read an uninitialized stack variable if
kunit_start_suppress_warning() fails?

kunit_warning_suppress() expands to a for loop that executes zero times when
kunit_start_suppress_warning() fails (which records a non-aborting
KUNIT_FAIL() and returns NULL), leaving dma_obj uninitialized and risking
-Wmaybe-uninitialized warnings with CONFIG_WERROR.  Initializing dma_obj to
NULL or moving the assertions inside the kunit_warning_suppress() block
avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D14
