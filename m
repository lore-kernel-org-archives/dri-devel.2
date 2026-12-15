Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D7E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kr8aKiUb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A56510FE84;
	Tue, 15 Dec 2026 13:10:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A269910FE84
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:10:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D652E62401
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:10:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5B91F01564;
 Tue, 15 Dec 2026 13:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340237;
 bh=b1a5NpEAjxIuqQh+FXkpshxMcu86yNTvdXitoZa1g7M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Kr8aKiUbD5zDbTxnjF+s1/S1bwfaL/4I3mZ9Pi2qA7dbf8rza18JKa9O6OVX5KeoL
 eTlZ+X8fVd/4zVgy1xnDvhEvwdXI+1E6bJBD2/NPFIYoNlblSwA+ARKGxGorXT0brI
 Ay5pgiyRmQqeyG+JBh1XsuUj2Ey3Qdv7PxuPKpPXM/bi3naUL9/XE1FA6UcJo7lz+Q
 s71ZPpXtPE/cFcrLLWXuJxbzRQncpm7S6NcImWLv3U/0v1KzZqbEcHB5tsmYF5Vqz+
 u48yb7ktTCNPCxHugPl18CWJlSTP3mGkrzN7sV4mR7Z2PEgYC9J5/bGvbPYqeR9oSl
 hmdf3wfN7bOGw==
Message-ID: <sashiko-outbox-270645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 07/10] drm/vc4: Carry the HVS channel over to
 created CRTC states
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-7-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-7-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:10:37 +0000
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
- [Medium] drm/vc4: cross-thread modeset lock unlock in KUnit test
--

commit e20febc23683cbe076b62e2d08cd000d2b5ef5a2
Author: Maxime Ripard <mripard@kernel.org>

drm/vc4: Carry the HVS channel over to created CRTC states

This commit copies assigned_channel from the old CRTC state when a CRTC
stays enabled across an atomic check, and adds a KUnit test covering states
created by drm_atomic_commit_fill_with_defaults().

> diff --git a/drivers/gpu/drm/vc4/tests/vc4_test_pv_muxing.c b/drivers/gpu=
/drm/vc4/tests/vc4_test_pv_muxing.c
> index 7a54f46acff91..44b8e26aa68ca 100644
> --- a/drivers/gpu/drm/vc4/tests/vc4_test_pv_muxing.c
> +++ b/drivers/gpu/drm/vc4/tests/vc4_test_pv_muxing.c
> @@ -1121,10 +1121,113 @@ drm_test_vc5_pv_muxing_bugs_subsequent_crtc_enab=
le_too_many_crtc_state(struct ku
>  	drm_modeset_acquire_fini(&ctx);
>  }
[ ... ]
> +static void
> +drm_test_vc5_pv_muxing_bugs_created_state_keeps_channel(struct kunit *te=
st)
> +{
> +	struct drm_modeset_acquire_ctx *ctx;
[ ... ]
> +	ctx =3D drm_kunit_helper_acquire_ctx_alloc(test, 0);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx);
[ ... ]
> +	KUNIT_EXPECT_EQ(test, new_vc4_crtc_state->assigned_channel, old_channel=
);
> +}

[Severity: Medium]
Does relying on drm_kunit_helper_acquire_ctx_alloc() leave modeset locks he=
ld
when the test kthread exits and unlock them from a different thread?

drm_kunit_helper_acquire_ctx_alloc() defers drm_modeset_drop_locks() and
drm_modeset_acquire_fini() to kunit_action_drm_modeset_acquire_fini().
Since the test returns without dropping the modeset locks, the test kthread
exits with ww_mutex locks held, tripping lockdep in do_exit() on every run.

KUnit then runs kunit_try_run_case_cleanup() in a separate kthread, calling
ww_mutex_unlock() from a non-owner task.  This triggers
MUTEX_WARN_ON(__owner_task(owner) !=3D current) in __mutex_unlock_slowpath()
under CONFIG_DEBUG_MUTEXES and fails to unlock under CONFIG_PREEMPT_RT.

Using a stack-local struct drm_modeset_acquire_ctx and dropping the locks on
the test thread before returning (avoiding KUNIT_ASSERT_* while locks are
held) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D7
