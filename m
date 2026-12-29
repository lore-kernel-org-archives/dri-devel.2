Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883B0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JcyWN1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F02AE10E891;
	Tue, 29 Dec 2026 09:53:33 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF36210EBB3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:53:27 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3bb812cb6deso2722308a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798538007; x=1799142807; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WaIhILLZDyP2IKLGp5mtIcrt6eau/aWyWjk/U9A3zcY=;
 b=0JcyWN1GD2HHLk+CqJ8xJjuNjGSbiAZ9seavUfbB0YRw5yTObiQjd42N48G+844TpZ
 dTcJnvmfrAShiov0I2pUdGHJbcdS6OIl7xITmZxL5hje+bwb2PXrHUzIqH7134+FquIX
 5j6JQIw47Myg2F1zBi5Wroz+Wrf2XHu9L9itCiyu9k0pcoGsLEhPSL2vYiuPo83+lrUN
 Hc8v83Z3q/o4q3GGcyJ+i99SsX/tBl3vwgGFnwljWF7oMD+FIVxeEI/BeJuBwe4Og2sy
 yAO3EI4xqRYYHcekkVlSSi/VYZsKWngw+bXafc3jPAt9q4U7xjLMVEj6WsvLvbskHrre
 V3lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798538007; x=1799142807;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WaIhILLZDyP2IKLGp5mtIcrt6eau/aWyWjk/U9A3zcY=;
 b=jQXhhjoRYg28Cncr63K26jiTRyDXk9EOlVKIoKsSYF76XFyvDrY7v10jTnV/9iMKxD
 67HwDhWnksAakp9E17kgKfHHQ0T5m8e5/OZTa0g8O6ER4ElQHBOXVOfpmgfcDresYZAy
 wlg7/67tAKcMcHsq6NLUKYlngBrMZRRXhzXxW3PyuHBshJmIUttuIezw8C+4Wgaradmr
 tZe5bcylr2/0HkfmTSMceNaLPDIF0KlpnTe0JbdAQV72vJKhx+p+iEyOmtOVcCmp86fg
 QnIZwLu0c+ZRt6YerpAXkat+XryCj/yL0KQDffWd2zQoMeu2w3xJ97YxCUji8yejG9Uh
 MQZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGoFmqZvZIV/929d4vyoe6zrRrI8CY/WwRK79uM8xp26GvROycycng83hSjZ8H4bl2nwNmaF3/+UPE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgfKnyO7H7KvCq5GJjZ32WMzsHBAf3qS6ApFXC/WKfHZlh83yx
 8wrRJLpH3HLa1Y9LR+4bqVPx5eFlocqfG//yVs9FK5zYyJgG8Sb2yJ89Xjckk/1DWM8=
X-Gm-Gg: AZFdTZeB+EUeu3RYrY3EfJv+4eVmcRBKf+OSQgELUkTKwcHxV5HE0kEYbi2zBGSF4eq
 tHcbKWb/+AcscSEXoa5ifbOq+iPKenHXL6d+f9QTFxzl3I9mW2YfxrMDg4ZcOZ6lNLE8Uy9ryRU
 SkBiOLhFHHVVPUdCzyCadHgsmiLMf86bSTGcracClv9+zl8UOHWfftaDLb3dOth7YI8hARiUZJ3
 EGFrrAoH7sJuH/uUimkrERmgXVldEk+BBhjgYp9LW25uJDMHsO2fqGeoz5oUd5iyrA2pFeWEsC0
 wNT7lfWkODhOZ4iuAVIwZyDFzcdIHZ0FAgs5rNM9DWEcU1C8BMwdNiJoYvouE0+lx2TCXtBCOGj
 k5LB0c5TfLyqEJ7V512guaze6Ly+NHo/vmVphT979z424LpTMmtMh2+r3IhHINxdwNfICD+cGbg
 yQtn1d/U2qUHBrwxYCJG52ERWdI2aVhnj3vwxe2MtWBcMBcxTFDEviCJNKsDKhYn5m7O8sBxSu8
 SbkJ98PP5n0dWgZ2duGEtVN8gAPN0ol6MyORUA1Apx7y/dvAicolucExmM/ICe/aBdBXlGLM+iE
 wWDzpTdWTw+4TsvwoJorR0Jo8sjTb0IdeiAIOrbRkFIb7W9pT+S9vNCLlWr9X5pa
X-Received: by 2002:a17:90b:5348:b0:3bb:97a6:1574 with SMTP id
 98e67ed59e1d1-3bbbbad0417mr15406053a91.55.1798538007092; 
 Tue, 29 Dec 2026 01:53:27 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm53557839a91.0.2026.12.29.01.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 01:53:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in
 etnaviv_gpu_unbind()
Date: Tue, 29 Dec 2026 17:53:22 +0800
Message-ID: <20261229095322.2923040-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291166@kernel.org>
References: <20261229044906.2618216-1-0xbeac@gmail.com>
 <sashiko-outbox-291166@kernel.org>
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

On Tue, Dec 29, 2026 at 05:00:40AM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/etnaviv: disable_irq() before suspend prevents GPU halt
>   during unbind

Agreed, this is valid: disabling gpu->irq before in-flight jobs finish
prevents completion IRQs from dropping event_alloc() runtime PM
references and scheduler credits, and draining sync_point_worker() after
disable_irq() can restart the FE with interrupts already masked.

I will send a v2 that:
- stops irq_handler() from re-arming scheduler timeout work via
  drm_sched_fault() once unbind begins, then calls etnaviv_sched_fini();
- waits with gpu->irq still enabled (bounded by a timeout) for
  gpu->event_bitmap to drain so in-flight jobs can finish and release
  their runtime PM references and scheduler credits;
- calls disable_irq(gpu->irq) and flushes gpu->wq before suspending the
  hardware in both CONFIG_PM and !CONFIG_PM builds, and if any events
  remain active after the timeout (or the GPU faulted), resets the GPU
  with etnaviv_hw_reset() and aborts/frees the remaining events
  (signaling their fences with -ECANCELED and dropping submit and
  runtime PM references) so suspend can halt the GPU and disable clocks;
- destroys gpu->wq only after the IRQ is disabled and hardware suspend
  completes.

Thanks,
Yuansheng
