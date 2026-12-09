Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0567C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9GoAtaR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ACE71128EC;
	Thu, 10 Dec 2026 09:36:04 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6D8F10E8C0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:59:09 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3ae85add4dcso13552561fa.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853548; x=1797458348; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
 b=V9GoAtaRS97bnK88kLJZSgv0xLgemT3XW0dH1TAieElfSs3aLf4Tk71kNsyFxYdMVt
 RBB5X7ilPRsZifOf42aRnsZE/MlMOosTI79rEGeMRJyrxHabkV6qcffBn1MPu6GWRO6p
 I9U2Qa4syYXnH/wrGFlGLGS1kt/qc2NRlHctPsa0l3mXjeG9YLRRpdWYTpPs6ZvuQb8F
 TOgwYjGt6xrwx1GXodhVgHznnYcaZQu+pzhXkIjgfVMc3/PIbAMsVPUUFbCZtAJBB6s2
 4zfxXtyipdDYTP1Ex3/eZcWzNIGRrTxlMSnQdnEL6tjwF+U3j6MRZyFEw9xOxlEu2mEu
 t8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853548; x=1797458348;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
 b=p0FLefaHhzTEDwUVAGa36s4AVjN1izbj506ABGCTvPmSTzEkJYKM3urpE0nGKjf78+
 O418TNXaUCLyLsvg+gEokF1vCVo6DQIx8aMCxfKWfPnnHNPGMgCyn+NCOWHG+3HYahrK
 WHQPTP6PdA5nIRE/NPfdKqzZ+atxp2lmVvChihexi7++EYOjLmvFRyPlA4R3AYRMHAMe
 KNn9PnVh3HAbsFQqDIVcrIdsUUcJ2rl8xOnH9X78a4zUjhDUTp7YZgejZ/wPFp2RGVNc
 BmFp2Q4FeXHyZ7DnvFJwRHSPl1TAciQurqeNkIBFpfD69+20phKsPK01kiYt0Jgq/drw
 efcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErES4e4vNjm/20slkIW+aU5GWa0UJcvL/vZx4rdrSR8aYDOi8zMfI8uL5qwodyXgNPTig0Dlunrfv30=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZA3d/HR45hyXu8YXY2ilZM4El1rW0KHBVWQTdRqWQagbBYhSJ
 h47X7H/1dunmMB8JasUjquPAmFzWyqChQP93hNUvriOJpEHvGZLyYXPm
X-Gm-Gg: AZFdTZeTOgkJus52o2+CR1Cx5qBHqehcaYCl+BEl6YDStHjRMg0eG2+hm1NP/qklub0
 vrym+3tD80LG3JIqgUs4iFbLYCiGMdYmhGqfVknOomBGhWFpfNTekZX29AMJ7BTlC3kUNxinLSG
 kBGeBLslI+yf9p9LsIJJo/09f5KUGsftply5lYmPEj2+J3GfMyKq3Vt9QOUNtzEuJ5WUmDpmuRb
 eAyk+TC1zhWXClSR9WcnYSMKWj9Eme/IBNukF0Arjw7Hx9ig8IpUKq9IjU4n6Kz1U+7CGdDEW7f
 XVZGVDdGUoDd5Ha2TVXwJhWRuggxRFA6Ql1A9wzKwwl0o78duhYQDr7BiS7/p6MTcEqOKGJfXYv
 5s/6+SRpV4p3H3H2zHA0vTDzOnyKyzn2zHjCjF+xrWADyDAqFD/6Pjrh6I4yj9ePIfggm30fCeC
 dqU+fUlc43qQAWe60dMfS9rzd2nVS47muLY3RyPUmOZRF386AZeQ90eMmXxkcx8Y3g5IWNnuJPE
 gXUs4Cwfr6croZjcyGlF6GPe/49FXeYd76q/r3kswti70d9Da6w9mt6behcesF6cd68z7XOaedA
 YUigw8s2KbWQBIxv9okJE1v5gQC19njGOsT1nS2LSa1gNzSpadptJWA5xaNyunORT9z0bnGbUlX
 jrhTXP2IciBSRvUNexjRT7uV5d16pYOQKzbBTTDFtl15qmv6sSAp6o+6uCF00CQSFcn4cToCP7Y
 0lAXXwraQR8I2rsXKlS2lYGC9hZTV2736P
X-Received: by 2002:a05:651c:1b08:b0:3ac:dc93:c82f with SMTP id
 38308e7fff4ca-3b0446cd6f5mr10006131fa.11.1796853547428; 
 Wed, 09 Dec 2026 13:59:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b04589a6f7sm6787721fa.38.2026.12.09.13.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:59:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
 Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Date: Wed,  9 Dec 2026 23:58:55 +0200
Message-ID: <20261209215855.4142856-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> buf->fl pointer without holding a reference on fl. If the dma_buf
> outlives the device fd (e.g. passed to another process, or simply
> released later via delayed_fput), the dma_buf .release callback fires
> after fl is already freed.

I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
"misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
compute-cb devices across channel removal" backported. Stopping the
ADSP while a FastCV client waits in an invoke with exported dma-bufs:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Internal error: Oops: 0000000096000004 [#1]  SMP
  CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
  Hardware name: Xiaomi Mi 9 SE (DT)
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x30/0x6c [fastrpc]
  lr : dma_buf_release+0x40/0x9c
  Call trace:
   fastrpc_release+0x30/0x6c [fastrpc] (P)
   dma_buf_release+0x40/0x9c
   dentry_kill+0x118/0x278
   finish_dput+0x14/0xa8
   dput+0x38/0x3c
   __fput+0x18c/0x2dc
   delayed_fput+0x44/0x58
   process_scheduled_works+0x1a0/0x308
   worker_thread+0x29c/0x3c8
   kthread+0x10c/0x12c
   ret_from_fork+0x10/0x20

The faulting load is buf->fl->cctx->soc_data in the inlined
fastrpc_buf_free(): by then both the fastrpc_user and the removed
channel are gone. In this test the stock 7.3.7 driver leaks the
in-flight context and the user with it, which hides the bug; it shows
up once the v7.4 fixes free them.

Your patch fixes the oops, but the reference cycle that sashiko-bot
pointed out is real. hexagonrpcd loads the PD shell into a buffer from
FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
user is freed, and with the patch the dma-buf keeps the user. Every
user PD leaks again, about 30 MB each here (MemAvailable -36, -68, -98
and -128 MB after four CDSP runs; flat without your patch). Gray
David's "misc: fastrpc: hold fastrpc_user reference for exported
dma_buf" takes the same reference, so it should leak the same way.

The direction sashiko-bot suggested works here. buf->fl is only used to
reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
from allocation to free instead, two ADSP restarts with invokes in
flight pass without an oops and the leak test stays flat (0, +3, +1
and +2 MB).

Could you do a v2 along those lines? I'll test it.

Thanks,
Andrey
