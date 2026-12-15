Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1352606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdMo524V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F8D710F620;
	Tue, 15 Dec 2026 06:36:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDD4B10F620
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:36:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 890EA44692;
 Tue, 15 Dec 2026 06:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F16A1F01564;
 Tue, 15 Dec 2026 06:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797316568;
 bh=34R2dM+GSB43wZBSVDxehgwIa18lM7HL8NX8Eo9Fon8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EdMo524VquRmJukmSB/h7WZX86D3EeaTnIP+0eBfxZCSlqZI63wbEizfBfkzPjpOZ
 QnYNQSFblpvypuR+CwYQF84UG6/heJ3ptSY3aqQcgTQ8sahTPB1rqvKk3Gj/icFwmN
 5b+x+Rbjaky8zlsYfp2+0lnriDGpopnIhqn/FNs0yLaKRcPUXAGJj9y/FDmDmyuvhC
 B1CNuSEmwcqa8mMhRIFWjTF4yysuWKiVjQ6ykt00Fj7x8+Rqt8M8vB9xIm1ue/jCrP
 6vGst9Kf1m5hvoNrhUBG0b+OywaGBUoAjFMCCPjcKVZLbdH7fFjfu2TxDdBTe2hPdg
 GIWPlSM5OGgfQ==
Message-ID: <sashiko-outbox-270069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm: Release the previous file owner from an RCU callback
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
References: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:36:07 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm: unbounded unaccounted kmalloc and call_rcu() in
  drm_file_update_pid()
- [Medium] drm: skipping pid update on OOM in drm_file_update_pid()
  breaks master perm
- [Low] drm: GFP_KERNEL direct-reclaim stalls in drm_file_update_pid()
--

commit 98c1cca8d02f5f88bd493948283e518defe603e1
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

drm: Release the previous file owner from an RCU callback

This commit replaces the synchronous synchronize_rcu() and put_pid() in
drm_file_update_pid() with a kmalloc-allocated RCU callback that drops the
previous pid asynchronously.  It skips updating the owner on allocation
failure and waits for pending callbacks with rcu_barrier() on module unload.

> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> index ec820686b3021..9158ef0829e9f 100644
> --- a/drivers/gpu/drm/drm_file.c
> +++ b/drivers/gpu/drm/drm_file.c

[ ... ]

> @@ -471,14 +485,18 @@ void drm_file_update_pid(struct drm_file *filp)
>  	if (pid =3D=3D rcu_access_pointer(filp->pid))
>  		return;
> =20
> +	/* The owner only feeds accounting, so keep the old one on failure */
> +	old =3D kmalloc_obj(*old);
> +	if (!old)
> +		return;

[Severity: Medium]
Can returning early when kmalloc_obj() fails permanently break DRM master
permission checks?

The comment says the owner only feeds accounting, but drm_master_check_perm=
()
checks file_priv->pid alongside file_priv->was_master to allow
DRM_IOCTL_SET_MASTER and DRM_IOCTL_DROP_MASTER without CAP_SYS_ADMIN.

If a privileged seat arbitrator opens a primary node while another master is
active (leaving was_master false) and passes the fd to an unprivileged
compositor, an ioctl from the compositor updates filp->pid.

If kmalloc_obj() then fails when the arbitrator calls DRM_IOCTL_SET_MASTER,
filp->pid remains the compositor and drm_set_master() latches was_master to
true.  Because drm_file_update_pid() returns early once was_master is set,
the compositor permanently keeps CAP_SYS_ADMIN-free master permission.

Falling back to synchronize_rcu() and put_pid() on allocation failure would
preserve the original infallible update behavior.

[Severity: Low]
Does kmalloc_obj(*old) risk direct-reclaim stalls on the DRM ioctl path?

kmalloc_obj() defaults to GFP_KERNEL, which allows direct reclaim and
writeback under memory pressure even on lightweight stack-buffered ioctls in
drm_ioctl().  Using GFP_NOWAIT | __GFP_NOWARN with a safe fallback, or
avoiding per-update heap allocation, would prevent reclaim stalls here.

>  	dev =3D filp->minor->dev;
>  	mutex_lock(&dev->filelist_mutex);
>  	get_pid(pid);
> -	old =3D rcu_replace_pointer(filp->pid, pid, 1);
> +	old->pid =3D rcu_replace_pointer(filp->pid, pid, 1);
>  	mutex_unlock(&dev->filelist_mutex);
> =20
> -	synchronize_rcu();
> -	put_pid(old);
> +	call_rcu(&old->rcu, drm_file_put_old_pid);
>  }

[Severity: High]
Could alternating ioctls on a shared fd allow unprivileged users to flood
RCU callbacks and unaccounted slab allocations?

drm_ioctl_kernel() calls drm_file_update_pid() on every ioctl before
drm_ioctl_permit().  Two unprivileged processes sharing a render node fd
(for example after fork()) and alternating cheap ioctls like
DRM_IOCTL_GET_CAP can queue hundreds of thousands of callbacks per second.

Because kmalloc_obj(*old) defaults to GFP_KERNEL without __GFP_ACCOUNT, the
in-flight struct drm_file_old_pid allocations bypass memcg limits and can
push the host toward OOM while driving RCU past qhimark into forced
quiescent states and heavy softirq draining.

In addition, filp->pid is not re-checked after taking dev->filelist_mutex,
so concurrent threads in the same process that pass the unlocked check each
take a pid reference and queue redundant call_rcu() callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat-drm-f=
ile-pid-rcu-v1-1-16ab249a68ef@linux.dev?part=3D1
