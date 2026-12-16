Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3B6606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhukBJNc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16FA910E814;
	Wed, 16 Dec 2026 02:13:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D06C10E814
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:13:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C2C561B57;
 Wed, 16 Dec 2026 02:13:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107C51F00936;
 Wed, 16 Dec 2026 02:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797387203;
 bh=v/mYwcVsRfQaoPVcMvLFGGNHDlsLBSQ206h7F5YQJzo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GhukBJNc3nvlD4qqlFH0ydbMhpNQFZNncDRh2NjSwoH4nIin5CPL2BUHC9Dy9WFvc
 7xokBl/mlRxj4Kvi+H0W1yg4EVpyiiZSjuXjQEUF6UH3+ChM/i5jghLLbkbQr4ZN1J
 zsXWfQfJhNx5wPjxOiDSjXWSxZ/8BUFwkK7XhSedjTr0gnzlfGk2HnW5q9BozbFdVF
 IBAkVkqYRRywtpA+Oo2fJ/H0Yqgte+fZ4jD7sD1jhVJg9GN//y3VIF+ET4+gYg7CVS
 /7zInKseKIBktVCz0wyfmJzdS6YVuzNK7ifo6HCz7WWkhsSOsFkMbN+myLgeWXnQXm
 GJ9VXAVhnmGRA==
Message-ID: <sashiko-outbox-271857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm: Release the previous file owner from an RCU
 callback
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev>
References: <20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:13:22 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm: unbounded kmalloc and call_rcu() flooding in
  drm_file_update_pid()
- [Medium] drm: GFP_KERNEL_ACCOUNT in drm_file_update_pid() triggers OOM
  over fallback
--

commit 7151b3cf269d9d26a110dc716cd4e4e3709ff0ce
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

drm: Release the previous file owner from an RCU callback

This commit changes drm_file_update_pid() to drop the previous owner pid
via call_rcu() instead of waiting in synchronize_rcu(), falling back to
synchronize_rcu() if the callback wrapper cannot be allocated, and adds an
rcu_barrier() on drm module exit.

> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> index ec820686b3021..556504528f45a 100644
> --- a/drivers/gpu/drm/drm_file.c
> +++ b/drivers/gpu/drm/drm_file.c

[ ... ]

> @@ -471,14 +485,27 @@ void drm_file_update_pid(struct drm_file *filp)
>  	if (pid =3D=3D rcu_access_pointer(filp->pid))
>  		return;
> =20
> +	old =3D kmalloc_obj(*old, GFP_KERNEL_ACCOUNT);

[Severity: Medium]
Can GFP_KERNEL_ACCOUNT here trigger direct reclaim and OOM kills instead
of taking the synchronize_rcu() fallback?

Because GFP_KERNEL_ACCOUNT permits blocking reclaim without __GFP_NORETRY,
hitting memory.max invokes direct reclaim and the memcg OOM killer instead
of returning NULL.  Queued drm_file_old_pid objects are charged to the
cgroup and cannot be freed until a grace period completes.

Omitting __GFP_NOWARN also permits allocation-failure warnings even though
NULL is handled.  Using GFP_NOWAIT | __GFP_ACCOUNT | __GFP_NOWARN (or
adding __GFP_NORETRY | __GFP_NOWARN) would let the fallback run cleanly.

> +
>  	dev =3D filp->minor->dev;
>  	mutex_lock(&dev->filelist_mutex);
> -	get_pid(pid);
> -	old =3D rcu_replace_pointer(filp->pid, pid, 1);
> +	prev =3D rcu_dereference_protected(filp->pid,
> +					 lockdep_is_held(&dev->filelist_mutex));
> +	if (prev =3D=3D pid) {
> +		mutex_unlock(&dev->filelist_mutex);
> +		kfree(old);
> +		return;
> +	}
> +	rcu_assign_pointer(filp->pid, get_pid(pid));
>  	mutex_unlock(&dev->filelist_mutex);
> =20
> -	synchronize_rcu();
> -	put_pid(old);
> +	if (old) {
> +		old->pid =3D prev;
> +		call_rcu(&old->rcu, drm_file_put_old_pid);
> +	} else {
> +		synchronize_rcu();
> +		put_pid(prev);
> +	}
>  }

[Severity: High]
Does this allow unprivileged users to flood RCU with drm_file_old_pid
callbacks?

drm_ioctl_kernel() calls drm_file_update_pid() on every ioctl before
drm_ioctl_permit().  Two unprivileged processes sharing a render node fd
across fork() and alternating DRM_IOCTL_GET_CAP hit prev !=3D pid on every
turn, queuing a call_rcu() callback each time with no per-file limit.

At over 500k flips per second, a single pair can cross RCU's qovld
threshold (20,000 callbacks) in one grace period, forcing heavy quiescent
states and rescheds on other CPUs including tick_nohz_full CPUs.

Since 20,000 kmalloc-32 objects take under 1 MiB, GFP_KERNEL_ACCOUNT does
not stop a cgroup from causing system-wide RCU overload, and hosts without
memcg limits also face unbounded slab growth.  Hammering
dev->filelist_mutex at that rate also contends with unrelated DRM clients.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat-drm-f=
ile-pid-rcu-v2-1-9e23e6229f56@linux.dev?part=3D1
