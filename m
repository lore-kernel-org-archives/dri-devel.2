Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A2606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iasamCq0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24D2910E102;
	Sat, 26 Dec 2026 15:37:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CE5F10E102
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 15:37:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E5BE1600BF;
 Sat, 26 Dec 2026 15:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B90A1F000D9;
 Sat, 26 Dec 2026 15:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798299458;
 bh=LyOzVbkoSle4bLXRBN+txT4kIEJAdwzQBcMxR4Rogcg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iasamCq0vKUJLbhtQmsLdd+FT1Uyy8ihbV0LRtKv4RHuZAWk6kXYhX6Hb2oUvdudP
 X0VylnsGDtmhJjRfwXps0rF71agekmCJpCt0Utw3CgvR4Zm0PnI74NM/1samwWA7me
 PwQxvAotNXBQkq+SWClSUDfdOvEVhVLCsvAFHYql+zG1/5mAOSrjh4D6kZcjtbWlJc
 wqw0zwKYomrdNvgZdbdAfRyhjyA1vtWBpNB/a6aWQeZLWkLy3ViY/dRXWG9JW3Xd3g
 mFMH6/FvM5Bva7s80IjE7F2Xy20HnGMijLVNiLknXvrYgD9HIFdXfRFO/H8KZ2ImEp
 7yp9hBjkdkkoQ==
Message-ID: <sashiko-outbox-289073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/nouveau: Replace create_singlethread_workqueue
 with alloc_ordered_workqueue
To: "George Karagounis" <taterraster@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261225164003.53845-3-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
 <20261225164003.53845-3-mail@taterr.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 15:37:38 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau: dropping WQ_MEM_RECLAIM from disp->super.wq risks
  deadlock
- [Low] drm/nouveau: commit message misdescribes disp->super.wq workload
--

commit 72621e3475247df62a7a781024b539694ea77276
Author: George Karagounis <taterraster@gmail.com>

drm/nouveau: Replace create_singlethread_workqueue with alloc_ordered_workq=
ueue

This patch replaces create_singlethread_workqueue() in nvkm_disp_new_()
with alloc_ordered_workqueue() using flags=3D0.

> The nvkm-disp workqueue processes display hotplug and event work
>
> triggered from IRQ context. It is not part of the memory reclaim
>
> path, so it does not require a rescuer thread. Use flags=3D0.

[Severity: Low]
Is this description of disp->super.wq accurate?  Hotplug handling runs on
drm->hpd_work via schedule_work(), whereas disp->super.wq exclusively runs
display modeset supervisor handlers (nv50_disp_super(), gf119_disp_super(),
gv100_disp_super()) queued on supervisor interrupts.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/base.c
> index d44c4316a5782..eb812e4ceafb6 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
> @@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, str=
uct nvkm_device *device,
>  	}
> =20
>  	if (func->super) {
> -		disp->super.wq =3D create_singlethread_workqueue("nvkm-disp");
> +		disp->super.wq =3D alloc_ordered_workqueue("nvkm-disp", 0);
>  		if (!disp->super.wq)
>  			return -ENOMEM;

[Severity: High]
Can dropping WQ_MEM_RECLAIM from disp->super.wq cause a deadlock or display
hang under memory pressure?

create_singlethread_workqueue() passed WQ_MEM_RECLAIM, giving
disp->super.wq a rescuer thread.  During atomic modesets,
nv50_disp_atomic_commit_core() waits for the core notifier, which hardware
will not complete until disp->super.work acknowledges the interrupt.

Only after that completes does nv50_disp_atomic_commit_tail() signal
out-fence dma_fences via drm_crtc_send_vblank_event() and unpin old
scanout buffers in nv50_wndw_cleanup_fb().

Under memory pressure, if reclaim or TTM eviction waits on those fences
while unbound worker creation blocks on allocation, disp->super.work
cannot run, causing core notifier timeouts or deadlock.  Passing
WQ_MEM_RECLAIM to alloc_ordered_workqueue() would preserve the rescuer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225164003.5384=
5-1-mail@taterr.org?part=3D2
