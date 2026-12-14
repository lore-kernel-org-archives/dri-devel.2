Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1626607D40A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQrSNFNd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A617510F3CE;
	Mon, 14 Dec 2026 09:08:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A015910F3A0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 40F6942A49;
 Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6181F01565;
 Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239277;
 bh=K3Bjd20+M8ErvdxHbiR4iTxNN+tP0/r9x6XthyJo9bs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kQrSNFNdmVPoUp+3EJnwHKXA1fg/35vpjaiPfocXcrwyLYPF5JG00BVClSt1uNZjW
 EDULX2Kgd2b0i6/4fkhvRHNFnMW5FPQS5W8PEfH1qw5sIAvmnmkQm8L/pQ2lM8g6fA
 La344RbqOqpXG1mjPLRg6foK2UYVn38792HTHGtTyOT5dXlzE5S7bqI80vrW7nTz6G
 jBIVIkLxM6plv4fiXqKyRnJFTU/rtCb5RERle7GBXZ+xosRXJgzcpzwCxPPzFM2RFx
 t/98u2Xb5giJX8SAlGrouxCwokvg8MLqEg+2+APy74qybmBQo39a+Zml8jfc9ewc3M
 Kq7Pa6ZGbXr6A==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
 benh@kernel.crashing.org, deller@gmx.de, linux-fbdev@vger.kernel.org
Subject: Re: [PATCH] fbdev: radeonfb: set pdata->rinfo before registering
 backlight
Message-ID: <20261214-handsome-bronze-toucanet-efbfc6@quoll>
References: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 12:17:02 +0800, Yuanfu Xie wrote:
> radeonfb_bl_init() publishes the backlight device with
> backlight_device_register() before it fills in pdata->rinfo.  The
> private data is allocated with kmalloc_obj(), which does not zero
> memory, and the /sys/class/backlight/radeonblN/ node only accepts
> brightness writes once backlight_device_register() returns (bd->ops
> is set just before that).  Any write that lands between the
> registration call returning and pdata->rinfo = rinfo executing runs
> radeon_bl_update_status(), which dereferences the still-uninitialized
> pdata->rinfo pointer and reads rinfo->mon1_type.
> 
> On a KASAN kernel this surfaces as a slab-use-after-free read; on a
> non-KASAN kernel the same read mostly returns silently with garbage
> (the pointer almost always still points at mapped memory), and faults
> only if the leftover value is NULL or unmapped.  Observed on 7.3.0
> (x86_64, RV100 under QEMU, reprobe while a writer was polling the new
> sysfs node), KASAN build:
> 
>   BUG: KASAN: slab-use-after-free in radeon_bl_update_status+0x45/0x4a0
>   Read of size 4 at addr ffff88800a30b7b0 by task sh/81
>   CPU: 1 UID: 0 PID: 81 Comm: sh
>   Call Trace:
>    <TASK>
>    radeon_bl_update_status+0x45/0x4a0
>    backlight_device_set_brightness+0xf9/0x1b0
>    brightness_store+0xb6/0xd0
>    kernfs_fop_write_iter+0x1d7/0x280
>    vfs_write+0x602/0x7d0
>    ksys_write+0xc9/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
> Move the pdata->rinfo assignment, together with the pdata->negative
> computation (which depends only on the function argument and fields
> that probe already initialized), ahead of the registration.  The
> registration-failure path is unchanged; it only frees pdata.
> 
> Fixes: 5474c120aafe78ca54bf272f7a01107c42da2b21 ("[PATCH] Rewritten backlight infrastructure for portable Apple computers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/video/fbdev/aty/radeon_backlight.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> Tested on a 7.3.0 x86_64 QEMU guest with KASAN + LOCKDEP, the driver built
> from the upstream sources with include paths adjusted (out-of-tree, with
> the backlight gate compiled on).  The natural window is only a few
> instructions, so each run widened it by delaying the return of
> backlight_device_register() with a kretprobe (2000 ms).  Without the
> patch, writing brightness during the widened window hit the
> use-after-free read in 3 of 4 runs; with the patch, 3 of 3 runs
> completed with no report.  The patch applies cleanly to
> torvalds/master b83b037f934e; on master it was verified with git am
> and checkpatch --strict (no build).
> 
> A reproducer package is available privately on request.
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




