Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F8D606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNm0Bddi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABA011138F7;
	Fri, 18 Dec 2026 17:03:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 581C71138FB;
 Fri, 18 Dec 2026 17:03:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4084B45FC7;
 Fri, 18 Dec 2026 17:03:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3A61F000E7;
 Fri, 18 Dec 2026 17:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613432;
 bh=zfclMOHF9ahK4Wp8NN0HvNOKcbyTaxiaT7YQKFJNkBE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cNm0BddieYtrNQFTVroOH1YKfZe6PBSQ3gIJ29LA8YKHTAWJTVow3MkoAevx9iczv
 gTwpbF4tGXbk1UpkRSWMl00GfuvR17sFFhUVML7V8gyRI1P0vK282HLVUSFVeOclYG
 NB5b0A+usUWDUuFykt7nAewVBk9cSaOxW4OA534TWv9or8PqOfD92ZlM8JpOeWQM5z
 XOWUEIcwZjwOvbkhNEnrpmwsydxhdf5YWOrb395euMstFi7kUG93h9wkPfSKBMj28L
 fgSvSvEKkA5O32+7IZw70/e8MOoO+rCHwX3UbMrGd5wBVlAieLCNRn5ctwOdS9TKDW
 bUow8KjBNI2Cw==
Message-ID: <sashiko-outbox-278253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/guc: Don't unpin contexts under the
 context_lookup lock
To: "Sasha Levin" <sashal@kernel.org>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261218164818.3544517-1-sashal@kernel.org>
References: <20261218164818.3544517-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:03:51 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/guc: IRQs left disabled in
  intel_guc_submission_print_context_info()
--

commit d847ff73f18503d814d5a2ca5ededffff649725e
Author: Sasha Levin <sashal@kernel.org>

drm/i915/guc: Don't unpin contexts under the context_lookup lock

This commit takes a reference on each context and drops the
context_lookup xa_lock while printing it in
intel_guc_submission_print_context_info(), avoiding an ABBA deadlock
against submission_state.lock during context teardown.

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/=
gpu/drm/i915/gt/uc/intel_guc_submission.c
> index 788e59cdfac9b..9c3e3e951bc03 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
> @@ -5574,6 +5574,11 @@ void intel_guc_submission_print_context_info(struc=
t intel_guc *guc,
>  	xa_for_each(&guc->context_lookup, index, ce) {
>  		GEM_BUG_ON(intel_context_is_child(ce));
> =20
> +		if (!kref_get_unless_zero(&ce->ref))
> +			continue;
> +
> +		xa_unlock(&guc->context_lookup);
> +
>  		guc_log_context(p, ce);
>  		guc_log_context_priority(p, ce);
> =20
> @@ -5606,6 +5611,9 @@ void intel_guc_submission_print_context_info(struct=
 intel_guc *guc,
>  			for_each_child(ce, child)
>  				guc_log_context(p, child);
>  		}
> +
> +		intel_context_put(ce);
> +		xa_lock(&guc->context_lookup);
>  	}
>  	xa_unlock_irqrestore(&guc->context_lookup, flags);
>  }

[Severity: Medium]
Does xa_unlock() here leave local IRQs disabled across guc_log_context()
and intel_context_put()?

intel_guc_submission_print_context_info() acquires the lock with
xa_lock_irqsave().  If other pins on a parallel parent context drop before
guc_log_context() calls intel_context_unpin(), the unpin reaches
guc_context_sched_disable() -> do_sched_disable() -> pm_runtime_get_sync().

Because guc_parent_context_pin() does not acquire an engine PM reference,
the device can be runtime-suspended, causing __pm_runtime_resume() to sleep
in atomic context or corrupt IRQ state.

Keeping IRQs off also forces intel_guc_send_busy_loop() to busy-spin with
cpu_relax() on CTB -EBUSY instead of sleeping, and holds IRQs disabled
across intel_context_put() and the entire context walk.

Since guc_registered_contexts_show() is the sole caller and runs in
process context, xa_unlock_irqrestore() and xa_lock_irqsave() can be used
around the loop body instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164818.3544=
517-1-sashal@kernel.org?part=3D1
