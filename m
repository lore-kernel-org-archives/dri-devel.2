Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE07606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGbRFgoY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC2BA10FECD;
	Tue, 15 Dec 2026 13:11:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5B0410FEB1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:10:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4B15B453DB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:10:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B08A1F01564;
 Tue, 15 Dec 2026 13:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340258;
 bh=wDe07jDyN5G20Ysid8W1sj+sWpt6glfDTzxM4GOHOHs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hGbRFgoY8copfqDlUZddHBuyWWN8aNBDq5Q7qCTE976D2JjqulCRGdhKmW2UvxIiG
 1arrqwbZbvWd864y5FLcuVmOjO8zUMrCi5FyCm9Wucs/SAFDZ4sVYAchouj1Ou3/4r
 nwDD9DtoySZYeeF09RDOya+jgqEW4trEvhyU0dVN67rf6uelpXVQhstnbwdmoIF6u9
 HmOxCLPPMfZTpkFDJGuo5RyLdU+APWOhfkkYnoDxiuBBHmQ3qMmjP+7UNlXIhZ1ww6
 32WDwsAQ/haHECnoouZa3vFoqX6DvGFDfbBmDZ39FCqP+isffg8NioFxR7/GGbJmNa
 dTY3QLlO84lJw==
Message-ID: <sashiko-outbox-270647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 04/10] drm/tests: kunit: Add a modeset acquire
 context helper
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-drm-reset-state-flag-v14-4-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
 <20261215-drm-reset-state-flag-v14-4-40835a6ec943@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:10:57 +0000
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
- [Medium] drm/tests: kunit_action_drm_modeset_acquire_fini() unlocks
  across kthreads
--

commit 70064cb9e944101eaaea997975131356da063173
Author: Maxime Ripard <mripard@kernel.org>

drm/tests: kunit: Add a modeset acquire context helper

This commit adds drm_kunit_helper_acquire_ctx_alloc() to allocate and
initialize a drm_modeset_acquire_ctx whose locks are dropped and context
finalized via a KUnit cleanup action.

> diff --git a/drivers/gpu/drm/tests/drm_kunit_helpers.c b/drivers/gpu/drm/=
tests/drm_kunit_helpers.c
> index 5fdffbf782456..d38d3155617d5 100644
> --- a/drivers/gpu/drm/tests/drm_kunit_helpers.c
> +++ b/drivers/gpu/drm/tests/drm_kunit_helpers.c
> @@ -205,6 +205,53 @@ drm_kunit_helper_atomic_state_alloc(struct kunit *te=
st,
>  }
>  EXPORT_SYMBOL_GPL(drm_kunit_helper_atomic_state_alloc);
> =20
> +static void kunit_action_drm_modeset_acquire_fini(void *ptr)
> +{
> +	struct drm_modeset_acquire_ctx *ctx =3D ptr;
> +
> +	drm_modeset_drop_locks(ctx);
> +	drm_modeset_acquire_fini(ctx);
> +}

[ ... ]

> +struct drm_modeset_acquire_ctx *
> +drm_kunit_helper_acquire_ctx_alloc(struct kunit *test, uint32_t flags)
> +{
> +	struct drm_modeset_acquire_ctx *ctx;
> +	int ret;
> +
> +	ctx =3D kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
> +	if (!ctx)
> +		return ERR_PTR(-ENOMEM);
> +
> +	drm_modeset_acquire_init(ctx, flags);
> +
> +	ret =3D kunit_add_action_or_reset(test,
> +					kunit_action_drm_modeset_acquire_fini,
> +					ctx);

[Severity: Medium]
Can kunit_action_drm_modeset_acquire_fini() safely drop modeset locks and
finalize ctx from a KUnit cleanup action?

kunit_run_case_catch_errors() runs the test body and its cleanup in two
separate kthreads via sequential kunit_try_catch_run() calls, waiting for
the test thread to exit before starting the cleanup thread.

drm_modeset_acquire_init() -> ww_acquire_init() binds ctx->ww_ctx to the
test thread.  Because teardown is deferred to the KUnit action, the test
thread exits via do_exit() with ctx->ww_ctx and any modeset locks still
held, tripping debug_check_no_locks_held() even on passing tests.

The cleanup thread then runs drm_modeset_drop_locks() on ww_mutexes owned
by the exited test thread, hitting MUTEX_WARN_ON(__owner_task(owner) !=3D
current) in __mutex_unlock_slowpath() under CONFIG_DEBUG_MUTEXES, and
calls ww_acquire_fini() from the wrong task.

Also, suite->exit() runs before kunit_cleanup(), so any suite->exit()
callback that acquires a modeset lock still held in ctx will deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-drm-reset-=
state-flag-v14-0-40835a6ec943@kernel.org?part=3D4
