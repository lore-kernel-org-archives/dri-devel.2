Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB916606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKVlwYRq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B91210EAEB;
	Wed, 23 Dec 2026 02:23:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BBCE10EA6F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:23:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 84B5F618AA;
 Wed, 23 Dec 2026 02:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276C41F000D9;
 Wed, 23 Dec 2026 02:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797992588;
 bh=oXp6J3gsX88hJ6V5da7SX/s8eZwvgLzuG53RWuHVruQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bKVlwYRqoQpddM5LCPBFQGMQxEqIhDg8OoRIOqr74FNJBYIEgVwLVHdP5fVLa2gjW
 AdrI3hofwBo9TYbGkMe7FWsBGLM+gV6SYPKTKmY8yNuVXCuG/5g9NwFuETqX+ZxcDL
 U3iKFRWTJnIWR9ih0IroP+j/A9etZvQAWBdP/9HODc4bqALDVd98gIsvMZBqC9vfN9
 vYYzXht9mySev1FTgUD9+sPTw3TchVxm3N4IQpEVoNQCSi8wlRVrpIDIR45E8bJYOH
 wLPfcnScTfYwl3LexkLJHGXmQTG3nmHEton+F6iBoJYHKrJl4OsqUUYaPHRPcPcyXE
 1lRNHfggs3wvQ==
Message-ID: <sashiko-outbox-285266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] drm/tests: hdmi: Verify SCDC resync on hotplug
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-drm-conn-hdmi-cleanup-v5-2-542723c217b7@collabora.com>
References: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
 <20261223-drm-conn-hdmi-cleanup-v5-2-542723c217b7@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:23:07 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit b79d729e007c624d3bc9b4722d978892a94bd4e6
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Verify SCDC resync on hotplug

This commit adds KUnit tests for drm_connector_hdmi_sync_scdc() and the
HDMI hotplug and force_ctx helpers, counting encoder enables to verify
when a CRTC reset is triggered.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 3d2b51ef4f107..b4e0060e9ca9f 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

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
Can these KUNIT_ASSERT_EQ() calls abort the test while modeset locks are
still held in ctx?

drm_kunit_helper_enable_crtc_connector() acquires modeset locks into ctx
and leaves them held on return.  If a KUNIT_ASSERT_* fails, KUnit exits the
test kthread via kthread_exit() without running drm_modeset_drop_locks() or
drm_modeset_acquire_fini().

That trips debug_check_no_locks_held() in do_exit(), disabling lockdep for
subsequent tests, and leaves the locks linked on the exited stack's
ctx->locked list so drm_modeset_lock_fini() hits
WARN_ON(!list_empty(&lock->head)) during KUnit teardown.

The same applies to the KUNIT_ASSERT_* checks in drm_test_hdmi_sync_scdc(),
drm_test_hdmi_sync_scdc_hotplug(), and drm_test_hdmi_sync_scdc_force_ctx()
while ctx holds those locks.  Dropping locks and finalizing ctx before
asserting, or releasing them in sync_scdc_test_init(), avoids the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-drm-conn-h=
dmi-cleanup-v5-0-542723c217b7@collabora.com?part=3D2
