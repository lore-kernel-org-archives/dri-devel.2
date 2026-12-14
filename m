Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE996606DDBB
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTwKav65
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1149E10F3D6;
	Mon, 14 Dec 2026 09:08:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE9A510F3A0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E738F4001C;
 Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F451F01D7A;
 Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239279;
 bh=09luYYenNq5J78j9DLFBgAFPR9HmRvDnahJcrrr6WCk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bTwKav65Np6D8AxCaviKAvyLb9SJTr+3Tpy36Ss/FjUocMlC+rn4BX3o/BAVv/AOE
 pR17hG8lgDoT580pYG4KmgAmXqtd5QmlDU2pBsqD2MSkl9Z8Yl3arV0VL8L3WLddAM
 ZobyJmS3/NUsZIhtoJTEOvTWkwUzd8hTje6KhZekKKFBnRm+FqMtb0hjNVgn0WIr09
 UDQVJNiUaCnhMzq3ohtyQbJ21Z6VkBFTLKn/7L4S4eUCjUWoe//75nAgpioOsSYHKB
 5trUl1E+L+NGWyBx9TC8Dn5yg3G1Y7WWVm1v8YxU8vA7tS8MzE3qowp0PuCyt+BCni
 UqTQJ1HE9Jg6w==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, 
 Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH] drm/arm/komeda: Guard sysfs show handlers against
 unbound device
Message-ID: <20261214-analytic-ebony-bird-ae696a@quoll>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 15:41:51 +0800, Yuanfu Xie wrote:
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset or while mdrv->mdev is still NULL
> (the attributes become visible inside komeda_dev_create(), before the
> assignment that follows its return).
> 
> A user reading one of these attributes during probe therefore makes
> the show handler dereference NULL: core_id_show() reads
> mdev->chip.core_id at NULL+offsetof(struct komeda_dev, chip)+4 and the
> kernel oopses.  config_id_show() and aclk_hz_show() have the same
> problem.  Observed on a fabricated Mali-D71 platform device during
> module probe:
> 
>   BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
>   Read of size 4 at addr 0000000000000014 by task cat/96
> 
>   Call Trace:
>    <TASK>
>    core_id_show+0x1f/0x40 [komeda]
>    dev_attr_show+0x3b/0x90
>    sysfs_kf_seq_show+0x129/0x1b0
>    seq_read_iter+0x2a3/0x7d0
>    do_syscall_64+0x11a/0x610
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
>   RIP: 0010:core_id_show+0x1f/0x40 [komeda]
>   CR2: ...
> 
> Return -ENODATA from the three handlers when the device is not yet
> bound, and set the driver data before komeda_dev_create() so that the
> wide window between attribute creation and dev_set_drvdata() is closed
> as well; clear it again on the probe failure path.
> 
> Fixes: 26bd43a759963981ad685b3ed917abd9c41c65f8 ("drm/komeda: Build komeda to be a platform module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on Linux 7.4-rc6 (KASAN + LOCKDEP debug kernel, komeda built
> out-of-tree, driver unmodified, QEMU): probe is triggered by a stub
> module that fabricates an "arm,mali-d71" device tree node (fixed
> clocks, pre-written pseudo-MMIO registers) and creates the platform
> device; the race window is widened with a kretprobe module that
> busy-waits 1500 ms at the return of komeda_dev_create(), where the
> attributes are already published but the driver data is not set.  With
> the unmodified driver, reading core_id in that window hits KASAN
> null-ptr-deref in core_id_show with CR2=0x14, 3/3 runs; without the
> widening module the same read also faulted during probe in several
> runs (the natural window is short and other runs missed it).  With
> this patch the same read in the same harness returns -ENODATA and
> probe completes without any warning.  The patch was also git-am'd onto
> torvalds/master b83b037f934ea2bca81cc159e11e6814bb435ac7; a
> reproducer is available privately on request.
> 
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 13 ++++++++++++-
>  drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  3 +++
>  2 files changed, 15 insertions(+), 1 deletion(-)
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




