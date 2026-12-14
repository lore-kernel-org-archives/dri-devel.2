Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A92607E9C4
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnDeh1Lv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CD3A10F3D4;
	Mon, 14 Dec 2026 09:08:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB6A10F3C7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6DDC439DC;
 Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8BF61F01D7E;
 Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239278;
 bh=cs1zFd01PKM2857d4QAz1eHHW6W5Jtys9xgjllLJpAE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=EnDeh1LvFyG9Ya9DaDNpaZwnexIKTDNst9uD5Bo53AA1kAVqgDa37MzolFm8QH4MO
 0QV/SO2s/U4kymRUcBCawOhc5qkfEbo/hLFLGyvgz04crOo1uTKtsTSUs1M8dQRN90
 +Fv10gE2FhdKbf4kiNDZEbMj2QJ/h+c1e1UBiJFKJn2aAV/zVbSZWRSgVQNJnKmu6K
 BCFwsIbF+ybrf3LUOPNZNszt0iJkMzWEm+Mn8iaRVeB4+t+6PxsY9t6Z5Pqrd7GZ+z
 QE52kMP9yi9eJ7+7ZsHvtsqpsURNVJor3KNVzKixzm8CxyyesLJ7MKfy9h+DXFgUuV
 GlJ00/EmWUpOg==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 David Airlie <airlied@gmail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/meson: encoder_cvbs: assign priv before
 drm_bridge_add()
Message-ID: <20261214-chivalrous-cherubic-parakeet-cc23b0@quoll>
References: <20261212150211.3838439-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150211.3838439-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 23:02:10 +0800, Yuanfu Xie wrote:
> meson_encoder_cvbs_probe() publishes the CVBS bridge before storing the
> driver private data: drm_bridge_add() runs at
> drivers/gpu/drm/meson/meson_encoder_cvbs.c:255 and the assignment
> "meson_encoder_cvbs->priv = priv" follows at :257 on v7.3 (both are at
> :259 and :261 on master b3b75d4f18c4).  The bridge comes from
> devm_drm_bridge_alloc(), which zero-initializes the whole container, so
> ->priv is NULL until the assignment.
> 
> drm_bridge_add() links the bridge into the global bridge_list and
> releases bridge_lock before it returns, so from that point a concurrent
> of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
> meson_encoder_cvbs_get_modes() loads ->priv and then dereferences
> priv->drm with no check in between; an atomic_disable() would likewise
> read priv->compat.  A callback that runs while ->priv is still NULL
> reads NULL + 56 (offsetof(struct meson_drm, drm)) and the calling task
> dies in the oops.
> 
> A v7.3 KASAN kernel with the unmodified driver, with a test module
> looking the bridge up from another CPU and calling get_modes() inside
> the window held open by a kretprobe for 1000 ms:
> 
>  BUG: KASAN: null-ptr-deref in meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>  Read of size 8 at addr 0000000000000038 by task repro/81
>  CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>   b84_kicker_thread+0x13d/0x1c0 [b84_kick]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000038
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> No in-tree caller reaches this bridge inside the window: the CVBS
> bridge's consumers are created later in the same probe
> (drm_bridge_attach() and drm_bridge_connector_init()), and the bridge
> becomes reachable through atomic commit paths only after
> drm_dev_register().  The window itself is two statements of probe
> time; the report above was produced by an out-of-tree, root-loadable
> test module that looks the bridge up and calls get_modes(), with a
> kretprobe widening the window for testing.
> 
> Assign ->priv before drm_bridge_add() so that the bridge is only
> published once its private pointer is set.
> 
> Fixes: 318ba02cd8a8 ("drm/meson: encoder_cvbs: switch to bridge with ATTACH_NO_CONNECTOR")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> the meson modules built from the unmodified v7.3 sources and bound to
> stub platform devices (no Meson hardware in the guest): a test module
> looked the bridge up with of_drm_find_and_get_bridge() from another CPU
> and called .get_modes inside the window held open by a kretprobe for
> 1000 ms after drm_bridge_add(), producing the report above in 3/3
> runs.  With this patch applied, the same flow gave no report in 1/1
> run and the callback returned normally.  The probe order is the same
> on master b3b75d4f18c4, where this patch applies; checkpatch --strict
> is clean once the submitter's Signed-off-by line is added.
> 
> A reproducer is available privately on request.
> 
>  drivers/gpu/drm/meson/meson_encoder_cvbs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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




