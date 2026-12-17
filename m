Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654F7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8erodnV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDF7F10E161;
	Thu, 17 Dec 2026 13:47:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF46310E161
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:47:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D49E744803;
 Thu, 17 Dec 2026 13:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A570F1F00936;
 Thu, 17 Dec 2026 13:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797515235;
 bh=WiLWXzQQkLE7qH0LmupbP+OKQQYHGwssSc7WvDioVU4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k8erodnVST2YL0rDZ+l/8U98csC9cRsYDDbzaKb7bkhuo0zxsBaZWeh09iiMusnv8
 lpkyRXEpFqFJMbari4l64DUtm2Gn+6Lq+2CyeLcvz97fGmpggCdt0OVUI7oZK7oBe5
 cjRMRG6TbjYaX3gpazhMjnP6M7VpTxf8No4Uehkr6g91qEuIwvRI9ZLvdMN1zWzEPY
 PvcEgSHQVa7rJ8qo/g+y5sDzNHiBuxjzgWIp9VoiR6lOO/YBCQoVu8QNUxLnfWtOLC
 f4TSvYURLvoqGA2p/CKv42DaXi0lluZSs3Mw/7ulnUdI/eaq1W5742E9Z5QEKfGHoK
 AT6GZfnTIwSIg==
Message-ID: <sashiko-outbox-275404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 24/24] drm/tests: probe-helper: Add .force_ctx()
 callback coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-24-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-24-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:47:15 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/tests: unhandled -EDEADLK injection in
  drm_probe_helper_contender_fn()
- [Medium] drm/tests: UAF on timeout abort in
  drm_test_probe_helper_force_ctx_deadlock()
- [Medium] drm/tests: module text UAF on exit in
  drm_probe_helper_contender_fn()
- [Low] drm/tests: data race on contender->ret in
  drm_probe_helper_contender_fn()
--

commit da745a72a9eb69379712459a035cf398d3dc122e
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: probe-helper: Add .force_ctx() callback coverage

This commit adds a KUnit test suite for forced connector probing in
drm_probe_helper, covering .force_ctx() precedence over .force(),
error handling, and -EDEADLK backoff using a contender kthread.

> diff --git a/drivers/gpu/drm/tests/drm_probe_helper_test.c b/drivers/gpu/=
drm/tests/drm_probe_helper_test.c
> index ebc0392585e72..5d7dc47255181 100644
> --- a/drivers/gpu/drm/tests/drm_probe_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_probe_helper_test.c

[ ... ]

> @@ -212,6 +225,289 @@ static struct kunit_suite drm_test_connector_helper=
_tv_get_modes_suite =3D {

[ ... ]

> +static int drm_probe_helper_contender_fn(void *data)
> +{
> +	struct drm_probe_helper_contender *contender =3D data;
> +	struct drm_modeset_acquire_ctx ctx;
> +
> +	drm_modeset_acquire_init(&ctx, 0);
> +
> +	contender->ret =3D drm_modeset_lock(&contender->lock, &ctx);
> +	complete(&contender->locked);
> +
> +	if (!contender->ret) {
> +		if (wait_for_completion_timeout(&contender->go, 5 * HZ))
> +			contender->ret =3D
> +				drm_modeset_lock(&contender->drm->mode_config.connection_mutex,
> +						 &ctx);
> +		else
> +			contender->ret =3D -ETIMEDOUT;
> +	}
> +
> +	drm_modeset_drop_locks(&ctx);

[Severity: Medium]
Can this second drm_modeset_lock() return -EDEADLK under
CONFIG_DEBUG_WW_MUTEX_SLOWPATH?

Even though this acquire context is older than the probe context,
ww_mutex_lock() injects -EDEADLK on the second acquisition when
(ctx->stamp & 0xf) =3D=3D 0, which happens on 1 in 16 runs with
CONFIG_PROVE_LOCKING enabled.

Without a drm_modeset_backoff(&ctx) retry loop, drm_modeset_drop_locks()
is then called with ctx.contended still set, triggering
WARN_ON(ctx->contended) and failing KUNIT_ASSERT_EQ(test,
contender->ret, 0).

> +	drm_modeset_acquire_fini(&ctx);
> +
> +	complete(&contender->done);
> +
> +	return 0;
> +}

[Severity: Medium]
Can drm_probe_helper_test.ko be unloaded while drm-probe-contender is
still returning from drm_probe_helper_contender_fn()?

CONFIG_DRM_KUNIT_TEST is tristate, so this test can be built and unloaded
as a module.  Once complete(&contender->done) wakes the test thread,
module unload can unmap the module text before the kthread exits:

test thread                        drm-probe-contender
                                   complete(&contender->done)
wait_for_completion_timeout()
test finishes, module unloaded
                                   return 0;  <-- unmapped module text

Calling kthread_complete_and_exit(&contender->done, 0) instead of
complete() and return avoids executing module code after waking the
waiter.

[ ... ]

> +	/* Make sure the contender context is the older one */
> +	wait_for_completion(&contender->locked);
> +	if (!contender->ret) {
> +		priv->contender =3D contender;
> +		count =3D drm_probe_helper_test_probe(priv);
> +	}

[Severity: Low]
Is there a data race on contender->ret between this read and the
-ETIMEDOUT write in drm_probe_helper_contender_fn()?

complete(&contender->locked) orders the initial lock result before this
read, but nothing orders it before the 5 * HZ timeout on contender->go.
If the test thread is stalled here, the contender thread can time out
and write -ETIMEDOUT concurrently:

test thread                        drm-probe-contender
                                   contender->ret =3D drm_modeset_lock(...)
                                   complete(&contender->locked)
wait_for_completion(&locked)
(delayed >=3D 5 * HZ)                wait_for_completion_timeout(&go, ...)
if (!contender->ret)               contender->ret =3D -ETIMEDOUT <-- race

Using a separate field for the initial lock result avoids reusing
contender->ret across both phases.

> +
> +	/* The contender must be gone before releasing its resources */
> +	done =3D wait_for_completion_timeout(&contender->done, 10 * HZ);
> +	KUNIT_ASSERT_TRUE(test, done);

[Severity: Medium]
Does KUNIT_ASSERT_TRUE(test, done) cause a use-after-free on contender
and priv->drm if wait_for_completion_timeout() times out?

If the 10 * HZ wait expires, KUNIT_ASSERT_TRUE() immediately aborts the
test and KUnit teardown frees contender and priv->drm while the
contender kthread is still running.  When the kthread resumes, it
dereferences the freed contender and mode_config.connection_mutex.

Stopping or joining the kthread (for example with kthread_stop_put() or
completing contender->go and waiting unboundedly) before releasing test
resources would prevent the kthread from outliving them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D24
