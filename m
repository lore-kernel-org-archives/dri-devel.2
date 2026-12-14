Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FE0607819A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlpKKVBP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12BD310F3CB;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C1F10F3B9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EAE6045291;
 Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8621F00936;
 Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239272;
 bh=OBR30U5UyrRz+7wOBv+9Se44mAklOxW2jvwNPy+en2c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=AlpKKVBP3GWYL9mqYBttP+oUzVDeof+s/nQkBwzzDh3KA43q9iatrWFVrdiwTpCnl
 gJWZlB4LAWMWPQAlb0Q90UnlrnLZQ/suSERsplkna1EiOlZHfER5yj6po6YwPBS2B1
 ZarV+6zWJ7vRvZEMFUDiCoUC7RyR7oBdwfhcrEcbBfcGJ5DVO+vCbTwj705+Wj/mxy
 LVbZTrcAlHkYCbl2jZDlxkwgZO3as1gmVLtTkIjAqeI2bzG5a+fGXof8lb73G9ST0x
 BE4gHCGZA68bYisyj2k1ESBxaVIQ6dXR4qzenon7Jf4IssqbUN3uFNPw0Lm7XGyM3v
 rfNgCzEbF62VA==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Simona Vetter <simona@ffwll.ch>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-kernel@vger.kernel.org, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
 Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH] drm/verisilicon: request the DC IRQ after vblank
 initialization
Message-ID: <20261214-demonic-rhino-of-honor-bb12f2@quoll>
References: <20261214082902.2496948-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082902.2496948-1-yuanfuxie@stu.pku.edu.cn>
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


On Mon, 14 Dec 2026 16:29:02 +0800, Yuanfu Xie wrote:
> vs_dc_probe() requests the display interrupt before vs_drm_initialize()
> assigns dc->drm_dev and creates the CRTCs.  A VSYNC interrupt left active
> by the bootloader runs vs_dc_irq_handler() in that window, and
> vs_drm_handle_irq() dereferences the still-NULL dc->drm_dev.
> 
> Pass the IRQ into vs_drm_initialize() and request it after
> drm_vblank_init() and drm_mode_config_reset(), but before
> drm_dev_register() and drm_client_setup(), so dc->drm_dev and the CRTCs
> are ready before the handler can run while vblank interrupts remain
> available for initial client modesets.
> 
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.4-rc6 (292ac9b693fa) with the default flags and
> with W=1: no new warnings.  checkpatch.pl --strict is clean.  No runtime
> test was possible.
> 
>  drivers/gpu/drm/verisilicon/vs_dc.c  | 11 ++---------
>  drivers/gpu/drm/verisilicon/vs_dc.h  |  3 +++
>  drivers/gpu/drm/verisilicon/vs_drm.c | 10 +++++++++-
>  drivers/gpu/drm/verisilicon/vs_drm.h |  2 +-
>  4 files changed, 15 insertions(+), 11 deletions(-)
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




