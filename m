Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6643C606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+1O4ZZ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A79A51124B8;
	Wed, 16 Dec 2026 07:50:18 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E613B10E7C3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:50:04 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so991120b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797407404; x=1798012204; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sZHvPOGLCRLtG/2Wpb6SToZ3O9xl9+dWFXXloFRxwcc=;
 b=h+1O4ZZ9DzwiZBXfgz6XqWab2u4ncnAqlFF2ym3pHNKNd60f6hoRztdoTQZCIyby4D
 sn2k0HAcihrbVbR4otT5TR8CtUba9ffPksoSShrmJZ6cV7I4ouDLDIgp2PpXT/mYaXz+
 9A/9+NekRepk97Mg5JR/O2FJagTENuuIYxGhI/S8aVq8PL4PN7MlHR5oQrHd/EB8ZQYQ
 cbqBxxo0Zcvae/27lzH/Iuh5VOacM5g65GcL/8jQfr7hkQ/oUS9fi0VbnHnBcdFK2sFE
 Ky9w+MXrWBQr9iaJx7m58V99R92BfUM2AGCZ87qzeIOfPWaAhZLnAESKxMhw558mE/d0
 hl7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797407404; x=1798012204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sZHvPOGLCRLtG/2Wpb6SToZ3O9xl9+dWFXXloFRxwcc=;
 b=oQIE2/AHH6t+hszbQFfsQSL/3njBQjXATutyXGcDtfwJK+9rU5JsGeO2aeNG7ABmS0
 wqfWqzAAQdJDi4KFgffF9ASs815RjeTKvrHIaR/crOEon1dzNUr8+GzMs/hzJPFppxPI
 bONhtWptRFMNnN7yq4FbRTDJZ+z/suKLe+C1Reb7h7wtMRcBmXLgsW4SlkCjAR5JBXen
 rGxRehqixhC1b7B2fyXQ73VbAcZmks6sPMBQPP8Ra7kTeS8dOE1cUug7HEf/5P/wNnl/
 nLk57dMDt+7VucI1KoEUBeEn+iVz/O2k/6DYd8bpbWyuzJMJgf8TOVZKcVg4sQpS8pfc
 n46A==
X-Gm-Message-State: AB4q+uELYexNrRwNKmb0tYXCIn5hWoBhlAQ0DBkKPNKAdju+IloKofLl
 8dRKSoiRO1XoODDt7LhrZVJdyOY0gwvvuycAbDCty/qVKthVEJTxATNF
X-Gm-Gg: AZFdTZez9aQkuUSQpgSd8se7xB3D8LaJ36hfE8wwLzB7xbn6kMwjMkGHKXODBf7P/kY
 D7irma/mvlZzYGj3P99ju51ey6b9TYVJ+TfnVcV8r+BG+kCIUrRdCPmwVGE+sQcLFPEQAhCyGN1
 Uezog3wm+FxUajdIXNt2EK1DgBnwJundQJXNsnn8xKD0dYi/iC/qQGTl4OslI7g+KYq1F4MuJJo
 gLO6mSbL2ry8XMNItPrvFL9Ahjczw0S3//OL1M3yHQtNnY0b7UBydL2e4vJYCPXj9OVhmeTDveJ
 sLoqdpJMJqYvGu7Erc68ZPMVA59nPT0IYzH54MARZc+dXRUStFZ9nqIjZiTl4dU2Do1nWS2Ezyh
 WzgyOr3VE8J1FO948nwIuodykiZTTaOax3dCxPnSvrjO54KlLWcCFXgni3FtOJ4SeP+JXILl5v/
 Ffla1X4gveymDZxhLGYueBUd10vlTZZT33NGb4CMP7Sh6DPJw2V7NKLPVIIDOr3gfOlN5anRwek
 L72Ho+kNfoQmh+RbPbbcDGno8G4kHCpiOKs3fUelOr8pQyy48uDbi5XvBjUzPSMIwiRDWVaa2eh
 Bam7QrH9tU/h24tqDgBsRll23snkNRZX44VIPApN5Cd49GH54e2gnUnJm+Rj1k8y3vkGwqN/Dg=
 =
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id
 98e67ed59e1d1-3b94c9e408cmr1089248a91.57.1797407404340; 
 Tue, 15 Dec 2026 23:50:04 -0800 (PST)
Received: from 192.168.0.7 ([2001:e68:5474:d9a1:91d2:8a13:82d4:5f7])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm224250a91.14.2026.12.15.23.50.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 23:50:02 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: Re: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise
 DRIVER_SYNCOBJ_TIMELINE
Date: Wed, 16 Dec 2026 15:49:52 +0800
Message-ID: <20261216074952.82820-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-272187@kernel.org>
References: <20261216052702.79263-1-dracen1111@gmail.com>
 <20261216052702.79263-3-dracen1111@gmail.com>
 <sashiko-outbox-272187@kernel.org>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 05:40:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
>
> - [High] drm/panfrost: unbounded sync_op_count triggers kvmalloc
>   WARN_ON_ONCE and OOM
> - [High] drm/panfrost: unbounded sync_op_count causes CPU soft lockup
>   and O(N^2) walk
> - [Medium] drm/panfrost: leaked iter.chain dma_fence ref in
>   panfrost_add_sync_deps()

Thanks for the review -- all three findings are valid and confirmed:

1. Unbounded sync_op_count / kvmalloc WARN_ON_ONCE and OOM:
   I will cap sync_op_count (e.g. PANFROST_MAX_SYNC_OPS = 4096 with a
   compile-time static_assert), returning -EINVAL when exceeded, and
   allocate the temporary sync_op and signal arrays with
   GFP_KERNEL_ACCOUNT.

2. O(N^2) chain walk / soft lockup in panfrost_push_sync_signals():
   Capping sync_op_count bounds per-ioctl work (both sorting and chain
   insertion), and adding cond_resched() inside
   panfrost_push_sync_signals() (which runs outside locks) avoids RCU
   stalls or soft lockups even on long pre-existing chains.

3. iter.chain reference leak in panfrost_add_sync_deps():
   Confirmed that dma_fence_unwrap_first() acquires a reference on
   iter.chain that is only released when the iterator runs to
   completion. I will drop iter.chain via dma_fence_put(iter.chain) on
   the early error exit path.

I will fold all three fixes into v2 once there is feedback on the UAPI
RFC questions in the cover letter.

Best regards,
Dracen
