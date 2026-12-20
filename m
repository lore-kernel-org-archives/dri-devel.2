Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A46606A683
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQGioJRl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BA0010E24E;
	Sun, 20 Dec 2026 10:34:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C47B10E243
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:34:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DE2542483;
 Sun, 20 Dec 2026 10:34:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CC41F000D9;
 Sun, 20 Dec 2026 10:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797762842;
 bh=/MzScrb/TXNIBESZt96f7ad4DfzfB7tDJ2Qsy4k9YUE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NQGioJRlrOCQvzAF+SY61GwHsIXxOAIt1WIEpBvjCXJ5F+DOkRzU17wC2GhYDpTph
 IDrjF29iXnRftBY1gjxUnig2PcrKNI5oMnOLnNTwW2K8nLF729uIExqN6cJlWIoi1U
 vkkxm3YldImbO4yMzt7p3/iP9zxzG1905clpnZCT8JzhaMlkZK1U4QY1YjCyWKQ9G0
 NQrQmPG2dA5xfZGJGFVQXmROtBDee9KFhfozVJ2H/1OTphY4DcpihCLxIHf+IpyBpw
 DzSMbSuGECdHB1BnuthpLduSLQwUhjwPyY5Mqo8Z0PifU9dyESsstyNhum5+eCNhLK
 Sd2NpsLZmnhdw==
Message-ID: <sashiko-outbox-280262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/lima: fix NULL entity dereference in error
 task dump
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220102128.1492541-2-wirsbf@gmail.com>
References: <20261220102128.1492541-1-wirsbf@gmail.com>
 <20261220102128.1492541-2-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 10:34:02 +0000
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
- [Low] drm/lima: data race on ctx->pname and ctx->pid in
  lima_ioctl_gem_submit()
--

commit 1424e90eeae4636cab23074f95d97fbcf747190a
Author: Li Sheng <wirsbf@gmail.com>

drm/lima: fix NULL entity dereference in error task dump

This commit copies the context process name and pid into lima_sched_task
at submit time and uses those fields when building an error task dump,
instead of deriving lima_ctx from task->base.entity.

> diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_=
drv.c
> index 9a0eb1092ad3d..ad65367075538 100644
> --- a/drivers/gpu/drm/lima/lima_drv.c
> +++ b/drivers/gpu/drm/lima/lima_drv.c
> @@ -154,6 +154,9 @@ static int lima_ioctl_gem_submit(struct drm_device *d=
ev, void *data, struct drm_
>  		goto out1;
>  	}
> =20
> +	strscpy(task->pname, ctx->pname, sizeof(task->pname));
> +	task->pid =3D ctx->pid;

[Severity: Low]
Can reading ctx->pname and ctx->pid here race with lima_ctx_create()?

lima_ctx_create() publishes ctx in mgr->handles via xa_alloc() before
writing ctx->pid and ctx->pname without holding a lock.  A concurrent
lima_ioctl_gem_submit() on the same drm_file can retrieve ctx through
lima_ctx_get() and read both fields while they are being initialized:

CPU0                                CPU1
lima_ioctl_ctx_create()             lima_ioctl_gem_submit()
  lima_ctx_create()
    xa_alloc(&mgr->handles, ...)
                                      lima_ctx_get()
                                        xa_load(&mgr->handles, id)
    ctx->pid =3D task_pid_nr(...)       strscpy(task->pname, ctx->pname, ..=
.)
    get_task_comm(ctx->pname, ...)    task->pid =3D ctx->pid;  <-- data race

This is an unlocked data race that triggers KCSAN and can record a zero
pid or a partially written process name in the error task dump.

Initializing ctx->pid and ctx->pname before xa_alloc() in
lima_ctx_create() would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220102128.1492=
541-1-wirsbf@gmail.com?part=3D1
