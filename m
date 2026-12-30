Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD8C606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uY5BpcNM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44CBB10E714;
	Wed, 30 Dec 2026 06:44:29 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4E9010E734
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:44:22 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3bbd5501dd9so2843220a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613062; x=1799217862; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p6gsS1qr1U1Y0quZOAMzT23AnkhnSG34s/VFlWQfCxQ=;
 b=uY5BpcNMfhskaTiycLApmf4SxeqPmAUsH4cRSuccHI5Y4MV8h+JMovKi/de4lvo3G/
 LJm8UPvlwU4o2PnA5iohVXk03rTd72KMHI5Ud572hJueKyupLNusibx24ixLUGBeDWhs
 34VauX+hwDOG89HmqZMnpXvVuTJYejiOix4e0KX2RnN5WwhPp5eYnNz9ia2aUPw/Ewsy
 KmTZtQSbqJ0HNJCn3xvqNLlvEffFqNqT6lWhQZRIuwOeZZiNpS6+/iy1AUJ30vqiQHAB
 XjSZ//eC9N0a4Mv+UJvZ3EWSS+XSyxXvAyP7rEAsKM4FjpyHSIm/pUpWAsi206oiZG0t
 vvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613062; x=1799217862;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p6gsS1qr1U1Y0quZOAMzT23AnkhnSG34s/VFlWQfCxQ=;
 b=hkbjkmtYPkuvqaJXxuXK3rG52Pfmk5FibrOESds7K8UhErBR0+A07CFwUbsDSFHa7a
 kEPpZQj43MwwgLwaP93w4gI7eqE+7g4D6kcN4iZdNxzjbY41IC4Bu5iDnc5TEpIa3q4U
 ThOMyMd3Xtqblu1FxxytAPG35xWaLSsar3C3X6mOjFlBBWjktBfay0VOw0FgP5ii5qVd
 +e77zR0Tzl8N7XtSRfZT493cwA7bifzbB4T5AtYhuvkWo2agf3NmOCHAdz31XOLxD9En
 5GbHcBkTxb5AsVMJn3GXTEEWpzdSzqQYBzl1VAk0zpp4yO6bXPn4aKHhRNA9xRp7w0la
 TzpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGjxn4MVIi4QpFDSoBa8rhCCcNXecohobOVs4L9yz2SRh2qGnfqMaOqFY67Ly2X9IOe5qB1Q7wpPZM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGmkHg98MsWyff+Phf9JKKG0OQAwqtf9IVXWBTw/uvtyGR2EgFs
 oJIO47z1pnx327zv6DctatKKF4Q5ovnzbJzAMmKyghh/XI15D4VvMkEQbq2XuA==
X-Gm-Gg: AZFdTZcCxatKGNDC9kQbZYe0rM3ke2tlzgHZeqozWHWxx2VsxSLH/GOED9r0GEhEMRO
 nFl8fcV0D9+bBqSrIM1QcIj5Xwsti/hQOtVo2FsCRPT5A7Z0dLtOAZ7kA1vMDLV09jkquOH9N7/
 Ec83g7XOEc3UUqV14YruWSXyapYK8GZfDsrWnW7JVlIfad389nmoRGIAiz9MtAzCls7ACRFh2LQ
 gE6DU2lbkvDHZXyHW4Ak3IbyQ14ATxMYt62COXINWkIFZQxNVjOctIxZBNboe2LZZ7m++RwZE+v
 hc70MmXZCpt6ALvz42L7OD1WbNRVQR3qJD4Qt9wm6Cbt/iinrUyEGmCf0vqgYezbdyHB9WBELtN
 W5GTDKwU9Vi3BLyXMUq77CzztPvWCjSoVP6n2M4Knjq4MN93CBSXX8PtdWC9aeMktS143R2CyvW
 tH3vIdLx02+NMu9WhSfZLpx2VumgCaPx7h9+29vqTJqc/1sgw+LriPLCWeSt7CAQyTcee7JaM/A
 3grXMCv14W8BzKowwgVlA0PsgPhMj+vd80LWmb3KYzWdjBu4PnsNSp71qSMrMU1RXSAjLo7Rf0P
 0hg0DDGN082vviuTWAO1pmbL7pbGLNN6KJQ=
X-Received: by 2002:a17:90b:5344:b0:3bc:97c2:463c with SMTP id
 98e67ed59e1d1-3bc97c247e7mr5446399a91.36.1798613062168; 
 Tue, 29 Dec 2026 22:44:22 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c5242847sm54259960a91.9.2026.12.29.22.44.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:44:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
Date: Wed, 30 Dec 2026 14:44:16 +0800
Message-ID: <20261230064416.1395663-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291343@kernel.org>
References: <20261229095335.2923222-1-0xbeac@gmail.com>
 <sashiko-outbox-291343@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:17:20AM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/etnaviv: etnaviv_sched_fini() before quiesce leaks jobs and
>   UAFs submit_wq
> - [Medium] drm/etnaviv: unchecked reset/PM errors in unbind leave GPU
>   active during free
> - [Medium] drm/etnaviv: etnaviv_gpu_abort_events() uses uncounted
>   event->fence pointer
> - [Medium] drm/etnaviv: unclocked MMIO in irq_handler() on rebind via
>   enable_irq()
> - [Low] drm/etnaviv: etnaviv_gpu_quiesce() stalls 1s on already-faulted
>   GPU

Thank you for the detailed review. All five points are valid:

1. Calling etnaviv_sched_fini() before quiescing the GPU stops
   work_free_job without a .cancel_job callback and destroys submit_wq
   while hardware fences and work_tdr can still race with scheduler
   teardown.

2. Enabling gpu->irq in etnaviv_gpu_bind() while runtime-suspended can
   replay a latched interrupt with clocks off, and unbind did not mask
   VIVS_HI_INTR_ENBL or prevent sync_point_worker() from restarting the
   FE after the wait loop.

3. gpu->event[].fence did not hold its own dma_fence reference and
   etnaviv_gpu_abort_events() did not check whether the fence was
   already signaled under fence->lock.

4. A failed etnaviv_hw_reset() left ISOLATE_GPU/SOFT_RESET cleared and
   caused etnaviv_gpu_rpm_suspend() to return -EBUSY, and a
   pm_runtime_resume_and_get() failure with runtime_error set while
   still RPM_ACTIVE skipped hardware quiesce/suspend and clock disable
   on removal.

5. The event wait loop did not exit early on ETNA_GPU_STATE_FAULT.

I will send a v3 that:
- rejects new job pushes/runs (serialized with gpu->sched_lock and
  gpu->lock) and hang-recovery resets once unbinding starts, cancels
  in-flight work_tdr, quiesces the GPU and disables gpu->irq first, and
  only then calls etnaviv_sched_fini() with a .cancel_job callback
  implemented;
- resumes the GPU across enable_irq() in etnaviv_gpu_bind(), masks
  VIVS_HI_INTR_ENBL before disable_irq(), prevents sync_point_worker()
  from restarting the FE once IRQ teardown begins, and drains
  VIVS_HI_INTR_ACKNOWLEDGE after halting/resetting the GPU;
- holds a dma_fence_get() reference in gpu->event[].fence (released in
  irq_handler(), recover_hang(), and abort_events()) and checks
  !dma_fence_is_signaled_locked() under fence->lock before setting
  -ECANCELED;
- isolates the GPU if etnaviv_hw_reset() fails, allows
  etnaviv_gpu_rpm_suspend() to complete during unbind, quiesces/halts
  the GPU whenever !pm_runtime_status_suspended() even if
  pm_runtime_resume_and_get() fails, and disables clocks on platform
  remove if the device remained runtime-active;
- exits the quiesce wait loop immediately on ETNA_GPU_STATE_FAULT.

Thanks,
Yuansheng
