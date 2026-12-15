Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A74D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7byQWCT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EC1010FDBA;
	Tue, 15 Dec 2026 11:31:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5679D10FDB9;
 Tue, 15 Dec 2026 11:31:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C51E540480;
 Tue, 15 Dec 2026 11:31:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB1F1F01566;
 Tue, 15 Dec 2026 11:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797334295;
 bh=iXjrYVEfRA87KH7g56mN6Q9jCp8v3lvjFSfyWcowcho=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N7byQWCTqALgcL0pRsSPqridt9oOpLBjpve/U9ucPS5WwYJtltQc6xKa6kzX/S/Gx
 K0Dvtk0o/nnJTHowpzFPyNWG4y0U2YN9wh3ybTHc2ga7CgVGZauXZ1orhZCRUCHiOK
 lTeOYfOD9uyOteoE9jYTPXtrWTXM21TiaqJ+c+y5qKvqPFKP6js2QB0MHCeFbg5425
 fI20hw1LYqEU8CG7yaf7Py+HjSktbWoml9l/d2H3isvfOZ/UhnxqvdBDBgS9T6/KB2
 AkJrogdADQqglQ64mkgYmfmG4pq8W2r/0uYr11pRkK27572Bv2lTjxX3jIsGCU0ep8
 MHy5Xpi+Kp17w==
Message-ID: <sashiko-outbox-270491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: =?utf-8?b?QW5kcsOpIEplcmxla2U=?= <andre@nadox.se>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:31:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/atomic-helper: max bpc without ALLOW_MODESET triggers
  WARN on i915
- [Low] drm/atomic-helper: commit message inaccurately claims amdgpu
  skips modeset
- [Low] drm/tests: mode_changed masks HDMI helper output_bpc test
  coverage
--

commit 505b7ce63a0865ea4d35551b7ab78940460396f2
Author: Andr=C3=A9 Jerleke <andre@nadox.se>

drm/atomic-helper: Don't force a modeset if "max bpc" changes

This commit sets mode_changed instead of connectors_changed in
drm_atomic_helper_check_modeset() when a connector's max_requested_bpc
changes, and updates the HDMI output bpc KUnit test to expect
connectors_changed to remain false.

> If "max bpc" changes, connectors_changed gets set, and that always
> causes a full modeset. i915 and amdgpu compare the old and the new state
> and skip modesets that aren't needed, but they only clear mode_changed,
> so it doesn't help in this case.

[Severity: Low]
Is the commit message accurate about amdgpu skipping unneeded modesets
here?

In amdgpu_dm_atomic_check(), dm_update_crtc_state() runs in two passes:
first with enable =3D false, then with enable =3D true.  During the
enable =3D false pass, drm_atomic_crtc_needs_modeset() is true due to
mode_changed, so dc_state_remove_stream() removes the old stream and sets
dm_new_crtc_state->stream =3D NULL.

In the enable =3D true pass, the check that clears
new_crtc_state->mode_changed requires dm_new_crtc_state->stream to be
non-NULL, so mode_changed is never cleared and amdgpu still performs a
full modeset.

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..c88cc578825fd 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c

[ ... ]

> @@ -735,9 +736,13 @@ drm_atomic_helper_check_modeset(struct drm_device *d=
ev,
>  			    new_connector_state->link_status)
>  				new_crtc_state->connectors_changed =3D true;
> =20
> +			/*
> +			 * Not connectors_changed, so that drivers can avoid the
> +			 * modeset if the output bpc stays the same.
> +			 */
>  			if (old_connector_state->max_requested_bpc !=3D
>  			    new_connector_state->max_requested_bpc)
> -				new_crtc_state->connectors_changed =3D true;
> +				new_crtc_state->mode_changed =3D true;

[Severity: Medium]
Can changing max_requested_bpc without DRM_MODE_ATOMIC_ALLOW_MODESET now
trigger the WARN(!state->allow_modeset, ...) in drm_atomic_check_only() on
i915?

On a multi-CRTC DP MST setup where max bpc changes without altering the
effective pipe_bpp, drm_atomic_helper_check_modeset() sets mode_changed on
the requested CRTC before calling connector->helper_private->atomic_check().
mst_connector_atomic_topology_check() sees intel_connector_needs_modeset()
is true and adds the active sibling MST CRTC to the state with
uapi.mode_changed =3D true.

Because pipe_bpp is unchanged, intel_crtc_check_fastset() then clears
uapi.mode_changed on both CRTCs.  With connectors_changed now false,
drm_atomic_crtc_needs_modeset() becomes false for all CRTCs, so
drm_atomic_check_only() no longer returns -EINVAL on !state->allow_modeset
and instead hits WARN(!state->allow_modeset, "adding CRTC not allowed
without modesets: ...") while pulling the unrelated sibling CRTC into the
non-modeset commit.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index acfa0932a6dcb..c35c469d296ee 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> @@ -1064,6 +1064,7 @@ static void drm_test_check_output_bpc_crtc_mode_cha=
nged(struct kunit *test)
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
>  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_state);
>  	KUNIT_EXPECT_TRUE(test, crtc_state->mode_changed);
> +	KUNIT_EXPECT_FALSE(test, crtc_state->connectors_changed);

[Severity: Low]
Does setting mode_changed in drm_atomic_helper_check_modeset() mask what
drm_test_check_output_bpc_crtc_mode_changed() is meant to test?

Before this change, updating max_requested_bpc only set connectors_changed,
so KUNIT_EXPECT_TRUE(test, crtc_state->mode_changed) verified that
drm_atomic_helper_connector_hdmi_check() detected the hdmi.output_bpc
mismatch and set mode_changed.

Now mode_changed is already set before
connector->helper_private->atomic_check() runs, so breaking or removing the
output_bpc check in drm_atomic_helper_connector_hdmi_check() would still
pass this test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-max-bp=
c-v1-1-e2c4d070045e@nadox.se?part=3D1
