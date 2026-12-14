Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20764606A6BD
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd7oQLbd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82D2A10F3B9;
	Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 707FD10F3A0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85ED7409C2;
 Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D671F02809;
 Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239285;
 bh=zINehFRTrpN9K0tKj+gNcb5LCBWCwUgLo3AhBrRp3z0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Zd7oQLbdH55+3cPfLjwDvLoZMsrJeejsDr48yKifyUhpK3pfSevnPpB0ScrSIXytd
 HEU55DG+f5SnCumiqeWFebE7eZrVlGQakbeK0GqXapzDcSwaLRYOCoprViWZH4LVg+
 XTKrTrkXdkPO5oUA1rzB/j15+wFF0oJgJrYefKT1j6KCQv7dDcCZCh6hVSegECR8+Z
 0ivuw7jhpodXggbjb6bF0TiM3x+RAdWTZYjCI+9JeauYYw2Ym1Nqyw2cP/iLkF9bXa
 jw9OQc2aTgUwuH6wo03F+tqi/qyjyJkFnsoQZ4q9UNn6vdB1KSdYkihgRZQjKSrwZ3
 4Hvc8MMje1+iQ==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Helge Deller <deller@gmx.de>, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, Jingoo Han <jingoohan1@gmail.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] fbdev: s3c-fb: initialize the vsync waitqueue before
 requesting the IRQ
Message-ID: <20261214-mottled-influential-gorilla-dec4ca@quoll>
References: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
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


On Fri, 11 Dec 2026 17:18:03 +0800, Yuanfu Xie wrote:
> s3c_fb_probe() requests the frame interrupt and only later, from
> s3c_fb_probe_win(), initializes sfb->vsync_info.wait.  sfb is
> kzalloc'ed, so a VSYNC interrupt that arrives between
> devm_request_irq() and the first s3c_fb_probe_win() reaches
> s3c_fb_irq() with an all-zero waitqueue and wake_up_interruptible()
> walks a zeroed list head in __wake_up_common.
> 
> A display controller left running by the bootloader splash or a warm
> reboot makes the interrupt pending when the IRQ is enabled.
> 
> Move init_waitqueue_head() to s3c_fb_probe() before the request and
> drop the copy in s3c_fb_probe_win(); the waitqueue is per device, not
> per window.
> 
> The crash seen when a pending interrupt is delivered during the window:
> 
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>  Read of size 8 at addr 0000000000000000 by task swapper/1/0
>  Call Trace:
>   <IRQ>
>   __wake_up_common+0x62/0x110
>   __wake_up+0x36/0x60
>   s3c_fb_irq+0xbe/0xd0 [s3c_fb]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   </IRQ>
> 
> Fixes: efdc846d2f71 ("s3c-fb: add wait for VSYNC ioctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/video/fbdev/s3c-fb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP).  That kernel is
> built with CONFIG_FB=n, so the run also loads a small module that
> provides the fbdev core symbols used by the driver; the driver itself
> is unmodified.  A platform stub with one window and a virtual VSYNC
> IRQ plus kprobe_widen on devm_request_threaded_irq was used.  Before
> the patch three runs reported "trying to register non-static key" and
> then KASAN null-ptr-deref in __wake_up_common (stack s3c_fb_irq);
> with the patch the same run delivered 143 interrupts in the window and
> the probe registered window 0 with no splat.  Compile-tested before
> and after with W=1 and default options, no new warnings; checkpatch
> --strict clean.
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




