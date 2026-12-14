Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90679606D19C
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcFoSXST
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF98510F3A0;
	Mon, 14 Dec 2026 09:08:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEE1C10F3CA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CBEC44537E;
 Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DD71F01823;
 Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239279;
 bh=cqPgkCcivdi21+RELwpdrqnxDtm6ZZ4XWlMv0DrCUzU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=UcFoSXST0ERN1gDCVjF8deyY8G+XGejpiAhXtCj2OTsFvIlxSZQVuwvNXmTlFtzV5
 D7EZIXXYGaaG3Dsae4SzEdYkLXgIKcvG1bSK7yyVA1Xjfx9VN4urX1sTSJt1u58+lw
 tMLRNRWgNTdOm391d36Lt4LxSU6g9uMuq/fL53k4YFECFH7UXfwij5+lu6eibUMJkF
 sH5QkjTn6Xa7EDV7lPaalZIJ+9qEwlyBOYf5LAG1khaaWXC6a0hG6rlX/bGrXwtajV
 w2OeR+UXpJRFbh5qAckwVbRsQRM1TyMC3a5RA1Oi+/i1REjLltEMOUnQgk/J8dmIpK
 3MqAkHPESLo4A==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, 
 airlied@gmail.com, tzimmermann@suse.de, stable@vger.kernel.org, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, mripard@kernel.org
Subject: Re: [PATCH v2] drm/arm/komeda: Publish sysfs attributes only after
 probe succeeds
Message-ID: <20261214-daft-rustling-rat-9e4b54@quoll>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 21:53:42 +0800, Yuanfu Xie wrote:
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset, so a user reading one of these
> attributes during probe makes the show handler dereference NULL:
> core_id_show() reads mdev->chip.core_id at
> NULL+offsetof(struct komeda_dev, chip)+4 and the kernel oopses.
> config_id_show() and aclk_hz_show() have the same problem.  Observed on
> a fabricated Mali-D71 platform device during module probe:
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
> Register the group through the driver's dev_groups, the way
> malidp_drv.c does, so that the driver core adds the attributes only
> after ->probe() has succeeded, when mdrv->mdev is fully set up, and
> removes them again before ->remove() runs.  No sysfs read can observe a
> half-initialized komeda_drv any more, and the attributes are no longer
> created and removed on every -EPROBE_DEFER retry.
> 
> Set the driver data right after allocating mdrv, before
> komeda_dev_create() and pm_runtime_enable(), so that the runtime PM
> callbacks find it, and drop the now duplicate store at the end of
> probe.
> 
> Fixes: 55223394d56b ("drm/komeda: Add sysfs attribute: core_id and config_id")
> Fixes: 5fcd055193c5 ("drm/komeda: Add ACLK rate to sysfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the sysfs group through .dev_groups, so the attributes appear
>   only after ->probe() succeeds and are removed before ->remove(); the v1
>   NULL guards are dropped as dead code.
> - Drop the duplicate dev_set_drvdata() after komeda_kms_attach().
> - Point the Fixes: tags at 55223394d56b and 5fcd055193c5, which added the
>   sysfs group and the aclk_hz attribute.
> 
> Link to v1: https://lore.kernel.org/r/20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP, QEMU) with komeda built
> out-of-tree from unmodified sources and the window widened by a 1500 ms
> kretprobe at the return of komeda_dev_create(): reading core_id in that
> window hit a KASAN null-ptr-deref in 3/3 runs, and the same read without
> widening also faulted in several runs; with the v1 patch the read returned
> -ENODATA and probe completed without warnings. v2 compile-tested with
> default and W=1; v2 runtime negative control was not rerun.
> 
> A reproducer is available privately on request.
> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 15 ++++++---------
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.h |  2 ++
>  drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  5 ++++-
>  3 files changed, 12 insertions(+), 10 deletions(-)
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




