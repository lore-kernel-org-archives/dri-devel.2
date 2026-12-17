Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2468E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LozAnZHj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8456C10F0B3;
	Thu, 17 Dec 2026 21:38:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AB6910F0B3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:38:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27177412CA;
 Thu, 17 Dec 2026 21:38:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAAC11F000D9;
 Thu, 17 Dec 2026 21:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543522;
 bh=M6qYC+va54F7YIpnBaDjlGqSjKLmmcfi5OryZh1o0yM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LozAnZHjqWzhL2lWuJceNBR8OQcra9Ba9YO6uUmfyNZ8S327TpDxPmPWN9fM+GxZh
 LlDfC21CNpQjqrGYfeIuAEHiyEXkSnMtikQ9QgUk4mpx5/uXhbyZwieZFcqTZoO6Zv
 dxnv4Fcss9nqEZcQ6VfNBr9AMnvXnrCe+FcOh5JJ6tyxcI/Ls5hMoSUKSFeYnx/MXo
 z006uP+97QLG2syAdwUBTbIIZchkMTQ10qeI6J9n/GXhL4J3q4AieHGtyw8MR6kDnC
 bKFeqUqvWhuxNZh52mnY8z6a5AhfsnSoJ1A8mYsHrNeC+/I0I8gd0oErKHAkY/wh4I
 OWIi7OxeO/NFA==
Message-ID: <sashiko-outbox-276274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 19/24] drm/tests: hdmi: Add SPD InfoFrame
 vendor/product coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-19-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v4-19-47945d3f6b71@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:38:41 +0000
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

commit 8bce4604715c0ecfc21d613d8fdcc4d388af50e9
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add SPD InfoFrame vendor/product coverage

This commit adds a KUnit connector variant implementing the SPD InfoFrame
hooks and parametrized tests verifying that vendor and product strings are
zero-padded and omit trailing NULs when filling the field.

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

[ ... ]

> +	KUNIT_ASSERT_EQ(test, priv->spd_infoframe_len, HDMI_INFOFRAME_SIZE(SPD)=
);

[ ... ]

> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);

[Severity: Low]
Can these KUNIT_ASSERT_* checks leave the modeset locks in ctx held if an
assertion fails?

drm_kunit_helper_enable_crtc_connector() returns with the modeset locks sti=
ll
held in ctx.  A failing KUNIT_ASSERT_* exits the test kthread via
kthread_exit(0), skipping drm_modeset_drop_locks() and
drm_modeset_acquire_fini().

That trips lockdep's held-locks check in do_exit() and leaves the locks
linked to the dead stack ctx, hitting WARN_ON(!list_empty(&lock->head)) in
drm_modeset_lock_fini() during KUnit teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v4-0-47945d3f6b71@collabora.com?part=3D19
