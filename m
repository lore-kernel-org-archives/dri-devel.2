Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D795606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZv1684Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E448610E67D;
	Fri, 11 Dec 2026 18:45:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70EA810E36A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:45:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 59567628B2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:45:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09EF1F01562;
 Fri, 11 Dec 2026 18:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797014704;
 bh=PfU6ooaWuEKfeXFJiJv8b3DxkCfutzpB2rC9fDRsmYk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bZv1684QjE3fO/DmSExY00SuLEAjMz3YjRaMEuxyRYGbetMkaa98Ku81qnoke3zwK
 gX2+JxxFGxn2mQM386gyN5IEiXN5wyk0QP6dgEMFSIICYTAIksR+ULggSGMftC2suo
 se67AvEhdAk2hX3qgfVLiKvKRPvPXXCt5aEmbN/U0lyxVK+BVLCjAm1y5pS//mVoby
 uFVVgQYxqqFXAeXKCRoqcYTmlvPnRGyn2KiWmo5KWreJGZbNIRn+uRWoYcnviUDVk4
 SCEES8OyE2SuZTibKF09p8VblCtFLQDOLfRoOpJndG+F9EFgbaDBNnUeQdMzRZ+YSM
 baN2uy+4paLMw==
Message-ID: <sashiko-outbox-264310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/30] drm/tests: Add tests for the atomic state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-14-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-14-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:45:03 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/tests: NULL deref on non-aborting KUNIT_EXPECT in
  readout/install tests
- [Medium] drm/tests: unsynchronized mutation of global
  drm_atomic_sro_status
- [Medium] drm/tests: unchecked kunit_add_action_or_reset() in cropped
  plane test
- [Low] drm/tests: uninitialized dma_obj read after
  kunit_warning_suppress()
- [Low] drm/tests: compare tests never verify drm_printer mismatch
  output
- [Low] drm/tests: UAF in drm_mode_config_cleanup() on cropped plane
  test OOM
- [Low] drm/tests: leak of sro_state and object states on KUNIT_ASSERT
  abort
- [Low] drm/tests: KUNIT_ASSERT abort leaks modeset locks and
  ww_acquire_ctx
--

commit 1c2ddf669454065e9b1ab965478013074a8c5b48
Author: Maxime Ripard <mripard@kernel.org>

drm/tests: Add tests for the atomic state readout

This commit adds KUnit test suites for the DRM atomic state readout
infrastructure, covering the state container, readout and comparison
helpers, initial state creation, and the GEM DMA readout helper.

> diff --git a/drivers/gpu/drm/tests/drm_atomic_state_readout_test.c b/driv=
ers/gpu/drm/tests/drm_atomic_state_readout_test.c
> new file mode 100644
> index 0000000000000..0eaee73e7d8f8
> --- /dev/null
> +++ b/drivers/gpu/drm/tests/drm_atomic_state_readout_test.c
> @@ -0,0 +1,2121 @@

[ ... ]

> +static void drm_test_sro_state_set_get(struct kunit *test)
> +{

[ ... ]

> +	sro_state =3D drm_atomic_sro_state_alloc(&priv->drm);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, sro_state);
> +
> +	plane_state =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_state);
> +
> +	crtc_state =3D priv->crtc->funcs->atomic_create_state(priv->crtc);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);

[Severity: Low]
Can a failed assertion here leak sro_state and the previously created
object states?

drm_atomic_sro_state_alloc() takes a reference on priv->drm that is only
released by drm_atomic_sro_state_free().  If a later KUNIT_ASSERT_* aborts
the test kthread, sro_state is never freed, keeping priv->drm alive past
teardown and leaking the device along with its vblank worker kthread.

The same pattern appears in drm_test_sro_state_install(),
drm_test_sro_state_install_replaces_state(),
drm_test_sro_state_install_partial(), and the drm_test_sro_compare_*()
tests where state1 and state2 are not cleaned up via KUnit actions.

[ ... ]

> +static void drm_test_sro_readout_state(struct kunit *test)
> +{
> +	struct mock_privobj_state *privobj_state;
> +	struct sro_test_priv *priv =3D mock_device_with_sro_create(test);
> +	int ret;
> +
> +	ret =3D drm_atomic_helper_sro_readout_state(&priv->drm);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	/* The states read out have been installed on the objects */
> +	KUNIT_EXPECT_TRUE(test, priv->crtc->state->enable);
> +	KUNIT_EXPECT_TRUE(test, priv->crtc->state->active);
> +	KUNIT_EXPECT_TRUE(test, priv->plane->state->visible);
> +	KUNIT_EXPECT_EQ(test, priv->plane->state->crtc_x, SRO_TEST_CRTC_X);
> +	KUNIT_EXPECT_EQ(test, priv->plane->state->crtc_y, SRO_TEST_CRTC_Y);
> +	KUNIT_EXPECT_PTR_EQ(test, priv->connector.state->crtc, priv->crtc);

[Severity: Medium]
Should KUNIT_EXPECT_EQ(test, ret, 0) be KUNIT_ASSERT_EQ(test, ret, 0) to
avoid a NULL pointer dereference?

If drm_atomic_helper_sro_readout_state() fails, for example with -ENOTSUPP
when booted with drm.atomic_readout=3D0, KUNIT_EXPECT_EQ() continues and
dereferences priv->crtc->state, priv->plane->state, and
priv->connector.state while they are NULL.

The same issue occurs in drm_test_mode_config_initial_state_readout()
after KUNIT_EXPECT_EQ(test, ret, 0), and in drm_test_sro_state_install()
where KUNIT_EXPECT_PTR_EQ(test, priv->crtc->state, crtc_state) does not
stop execution before dereferencing priv->crtc->state->active.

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

[Severity: Low]
Will a failed KUNIT_ASSERT_* between drm_modeset_acquire_init() and
drm_modeset_acquire_fini() leak the modeset locks and ww_acquire_ctx?

A failed assertion exits the test kthread directly without calling
drm_modeset_drop_locks(&ctx) or drm_modeset_acquire_fini(&ctx).  That
triggers lockdep's debug_check_no_locks_held() on exit and leaves acquired
locks linked on the exited kthread's stack frame, hitting
WARN_ON(!list_empty(&lock->head)) in drm_modeset_lock_fini() during
teardown.

drm_test_sro_readout_and_compare_scope(),
drm_test_sro_readout_no_modeset(), and
drm_test_sro_readout_and_compare_blanked() have the same unprotected
assertions while ctx is active and modeset locks are held.

[ ... ]

> +static void drm_test_sro_readout_mode_exit(struct kunit *test)
> +{
> +	drm_atomic_sro_status =3D (unsigned long)test->priv;
> +}
> +
> +/*
> + * Test that a device whose objects all implement the readout and
> + * comparison hooks can be read out, unless the readout is disabled
> + * entirely.
> + */
> +static void drm_test_sro_readout_mode_disabled(struct kunit *test)
> +{
> +	struct sro_test_priv *priv;
> +	int ret;
> +
> +	priv =3D mock_device_with_sro_create(test);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, priv);
> +
> +	drm_atomic_sro_status =3D DRM_ATOMIC_SRO_ENABLED;
> +	ret =3D drm_atomic_helper_sro_readout_state(&priv->drm);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	drm_atomic_sro_status =3D DRM_ATOMIC_SRO_DISABLED;
> +	ret =3D drm_atomic_helper_sro_readout_state(&priv->drm);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOTSUPP);
> +}

[Severity: Medium]
Can overwriting the global drm_atomic_sro_status race with live DRM
drivers?

CONFIG_DRM_KUNIT_TEST can run on non-UML systems alongside real display
drivers.  Live blocking atomic commits read drm_atomic_sro_status without
synchronization in drm_atomic_sro_device_can_readout(), and
drm_bridge_attach() uses it to pick a bridge's private-state vtable:

CPU0 (kunit)                      CPU1 (live DRM driver)
drm_test_sro_readout_mode_...()
  drm_atomic_sro_status =3D
    DRM_ATOMIC_SRO_SKIP_MISSING_READOUT
                                  drm_bridge_attach()
                                    reads drm_atomic_sro_status <-- race
                                    binds drm_bridge_priv_state_funcs_with_=
sro
  drm_test_sro_readout_mode_exit()
    drm_atomic_sro_status =3D old

This causes a data race under KCSAN and can temporarily flip SRO policy on
live commits or permanently bind the wrong bridge state ops when a bridge
attaches concurrently.

[ ... ]

> +static void drm_test_sro_compare_plane_cropped(struct kunit *test)
> +{

[ ... ]

> +	ret =3D drm_framebuffer_init(&priv->drm, fb, &mock_fb_funcs);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	kunit_add_action_or_reset(test, mock_fb_cleanup, fb);
> +
> +	/* The framebuffer the readout reconstructs, as large as the source */
> +	hw_fb =3D kunit_kzalloc(test, sizeof(*hw_fb), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, hw_fb);
> +	hw_fb->dev =3D &priv->drm;
> +	hw_fb->format =3D drm_format_info(DRM_FORMAT_XRGB8888);
> +	hw_fb->width =3D 640;
> +	hw_fb->height =3D 480;
> +	hw_fb->pitches[0] =3D 3200;
> +	ret =3D drm_framebuffer_init(&priv->drm, hw_fb, &mock_fb_funcs);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	kunit_add_action_or_reset(test, mock_fb_cleanup, hw_fb);

[Severity: Medium]
Should the return values of kunit_add_action_or_reset() be checked here?

If kunit_add_action_or_reset() fails with -ENOMEM, it immediately runs
mock_fb_cleanup(), dropping the framebuffer refcount to zero and cleaning
it up.  Continuing without checking the error then calls
drm_framebuffer_get() on the zero-refcount cleaned-up fb or hw_fb.

> +	expected =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, expected);
> +	drm_framebuffer_get(fb);
> +	expected->fb =3D fb;

[ ... ]

> +	actual =3D priv->plane->funcs->atomic_create_state(priv->plane);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, actual);

[Severity: Low]
Can an allocation failure for actual cause a use-after-free on fb during
test teardown?

If allocating actual fails, KUNIT_ASSERT_NOT_ERR_OR_NULL() aborts before
expected is destroyed, leaving fb's refcount at 2.  During LIFO teardown,
mock_fb_cleanup() drops the refcount to 1 without unlinking fb from
mode_config.fb_list, kunit_kzalloc()'s cleanup frees fb, and
drm_mode_config_cleanup() then walks the freed fb on fb_list.

[ ... ]

> +/*
> + * Test that plane states differing by a single field compare as
> + * different, and that the mismatching field is reported through the
> + * printer.
> + */
> +static void drm_test_sro_compare_plane_mismatch(struct kunit *test)
> +{

[ ... ]

> +	p =3D drm_kunit_helper_printer(test, LOGLEVEL_ERR);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p);

[ ... ]

> +	identical =3D drm_atomic_helper_plane_compare_state(priv->plane, p,
> +							  state1, state2);
> +	KUNIT_EXPECT_FALSE(test, identical);

[Severity: Low]
Does this test actually verify that the mismatching field is reported
through the printer?

The commit message and comments here (and on
drm_test_sro_compare_plane_identical()) state that mismatch reporting
through the drm_printer is checked, but drm_kunit_helper_printer() only
forwards output to kunit_log() and none of the compare tests inspect the
logged output.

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
Can dma_obj be read uninitialized after kunit_warning_suppress()?

kunit_warning_suppress() expands to a loop whose condition is
kunit_start_suppress_warning(test), which records a non-aborting
KUNIT_FAIL() and returns NULL on allocation failure.  If the loop body is
skipped, IS_ERR(dma_obj) and PTR_ERR(dma_obj) read an uninitialized stack
variable, which can also trigger -Wmaybe-uninitialized.  Initializing
dma_obj to NULL or checking it inside the block avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D14
