Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC837606D1A7
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW4Gsdf7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34B2910F3CA;
	Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5E6410F3B9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 399E261F59;
 Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3322B1F031C7;
 Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239284;
 bh=8eoP2rnnqB6p3TKhNyFfQhO4O1XHQlfq0yychlHqAxY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=IW4Gsdf7FvJzv6pJaaSshNkQC7+1WkkujEwBsYn1ij/3eO9kG3WEQ7XJCHgCL6Y43
 WfIybQZDPDWgHAlR8kyNVAE8ZNMaFc6PuasA20bFJlei78hAq9iZGTbWqb+sNvGWrZ
 quJUbHvCJALA7POw4ErcilKpxRs4kF+1YDPY0V25QP/xivvwWISSDdDkbR/ifeeQFY
 p9lOauxVqErlj9iYSoprwKKMfZyuvaqhxm/zg+QCWq4vvKcaRBDkW28dF/4oWso6nl
 z0HPYsvzHy+9qcQcVmhGTEu4ByxV8EYW0s6nmFle4iCiCa/QXs7A5wiANkTaKkBfX4
 ZaeJGq7J8r9+g==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 linux-rockchip@lists.infradead.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Andy Yan <andyshrk@163.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, 
 Sandy Huang <hjc@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Damon Ding <damon.ding@rock-chips.com>, 
 linux-arm-kernel@lists.infradead.org, Maxime Ripard <mripard@kernel.org>,
 stable@vger.kernel.org, Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>
Subject: Re: [PATCH] drm/rockchip: vop2: register the IRQ after the CRTCs exist
Message-ID: <20261214-burrowing-macho-gorilla-6fdb7c@quoll>
References: <20261212030030.2797084-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212030030.2797084-1-yuanfuxie@stu.pku.edu.cn>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 11:00:29 +0800, Yuanfu Xie wrote:
> vop2_bind() requests the IRQ before vop2_create_crtcs() has made the data
> vop2_isr() consumes valid. devm_request_irq() at
> drivers/gpu/drm/rockchip/rockchip_drm_vop2.c:2900 passes IRQF_SHARED, so
> the handler is on the interrupt line as soon as the call returns, and
> that line is also used by the IOMMU. The fields the handler reads are
> still zero at that point: vp->id (:2525), vp->dsp_hold_completion (:2645)
> and vp->crtc.dev, set inside drm_crtc_init_with_planes() (:2629), are all
> written by vop2_create_crtcs() at :2904.
> 
> The handler's only guard is
> if (!pm_runtime_get_if_in_use(vop2->dev)) at :2386. pm_runtime_enable()
> runs at :2947, so inside this window disable_depth is 1 and
> pm_runtime_get_if_in_use() returns -EINVAL. !(-EINVAL) is false, the
> guard does not return, and the handler runs on with the uninitialised
> data: when the status word has VP_INT_DSP_HOLD_VALID set it calls
> complete() on the zeroed vp->dsp_hold_completion, which follows
> wait.task_list.next == NULL and reads NULL - 8; when it has
> VP_INT_FS_FIELD set it dereferences the NULL crtc->dev. Both happen in
> interrupt context. With neither bit set the handler still drops a
> runtime-PM reference it never took (pm_runtime_put() at :2441), which
> underflows the usage count. From a KASAN test kernel, with the driver
> built from the unmodified source as a module:
> 
>  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>  Read of size 8 at addr fffffffffffffff8 by task repro/84
>  Call Trace:
>   <IRQ>
>   complete+0x5f/0xe0
>   vop2_isr+0x4c7/0x520 [b155_vop2]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   </IRQ>
> 
> Register the handler after vop2_create_crtcs() has run, and make both
> pm_runtime_get_if_in_use() callers (:2336 in rk3576_vp_isr(), :2386)
> treat a negative return like the disabled state they test for, so a
> handler that does run in the window returns IRQ_NONE. A failed
> devm_request_irq() now goes to err_crtcs, which vop2_destroy_crtcs()
> already provides, so the CRTCs are torn down before the component
> devres group is released.
> 
> Fixes: 604be85547ce ("drm/rockchip: Add VOP2 driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> Tested on 7.4-rc6 (292ac9b693fa, KASAN and lockdep) with the driver built
> from the unmodified source as an out-of-tree module, bound to a stub
> platform device whose register window is reserved RAM.  A kretprobe on
> devm_request_threaded_irq() held the probe thread for 2.5 s while the
> stub's timer raised the shared interrupt every 100 ms and the fake
> VP_INT_STATUS word was 0x60; the unmodified module reported
> "BUG: KASAN: out-of-bounds in complete+0x5f" with vop2_isr()+0x4c7 on
> the stack in 4 of 4 runs, each ending in a panic in interrupt context.
> Without the kretprobe the window runs from devm_request_irq() returning
> at :2900 to the per-port init_completion() at :2645 near the end of
> vop2_create_crtcs(): vp->id is set at :2525, devm_clk_get() runs at
> :2529, the OF graph is walked at :2534 and :2541, the planes are
> initialised at :2574 and :2615, and drm_crtc_init_with_planes() at
> :2629 sets crtc->dev.  That covers most of vop2_create_crtcs().  Whether
> an IOMMU interrupt arrives anywhere in that interval on real hardware
> has not been measured.
> With this patch applied the same test bound the driver with no report in
> 1 of 1 run. checkpatch --strict is clean, and the patch applies to
> master b3b75d4f18c4.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




