Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03193606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSrl4LIH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D36C112CAF;
	Fri, 18 Dec 2026 08:36:39 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09F35113430
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f49f3fe7fbso6823515ad.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545735; cv=none;
 d=google.com; s=arc-20260327;
 b=RplVDGXJWn6sQcMAAHkWd30pRV05hpyOXdJYDE6iZBhxyPRwlR3kEyTLtji7oI/gmS
 smI/Y6hkT+b4s2syHR+Y7fychCJZJZhGL/J8809ZQarfFNlwJ/WoY5//Si7fI8cQJdVi
 7rcHrOTPeIS7ZHUiedxcOy3LFUgO+DzWI6oTEwV2kuByBqZkP5N5Cxjv5BchX5CS4Lb+
 22e3bW/tnwpdhU4kZCiPfnxMQyaq//L0JDc2Vc7UkBc6kAyEnHeNzIuBWlxO5GwhChw8
 zSvxe6m6bdIit3/H4YRsxvmKlww4bFuJWJLVFXjmna3Dorw2kd5EaKCsTM6Ile+qQuOg
 GKQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
 fh=iFjJg+z1GuPkPaIRgmG6DpoJ4qt4MXB0qMpzgtyoo+8=;
 b=N8TTK/pDKb3z63De6ddRUD2SoZqexZmWLPDMe69US1MVBm0L0gXUt5T2D9pX6WkGy3
 DufRCTq04GdPdhAF4KGR6Ucy4k503PNsy36gMYBc6GDC/OaZ5JjZfxL9F/6P/cDQI8j1
 6ZSJKqJqBKvGCrIHkp+Of5JjSy6zXlvPlg6QJPCJ06DeC4EDOG+I0wHBy8UagQPjA86R
 MVAKz1p0lUH6OmdPTt0962VE3jRVLB1H/BJ4ted29HJVWerUayjF3TD2RRO05132ReFm
 7/CUnpEDKRjfZS0QZKur/1Dz3qR3mtVpDT29YYTspNbwockVGYQIIkEqh2/PPrzcRKbM
 VDBQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797545735; x=1798150535; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
 b=FSrl4LIHkieC11P0YkOgc5Lv8HN7gTSSowpEIWOSabHoZrSUKYGIG0IGrDkJPdPh5v
 nCovK148ZFbcXPjHfdURk/4XVvqZaqanSeL0oaIn0qvz9u12L0/+a9pWYbMWuToyZo+0
 +79Qgbg3s/eFMSeeBtv9X09a91vJaFi1QdJlIPPIXje0aq378D8DnmtOqLa9btGj1DMQ
 xSI6yAyUROCx8KK8CIkyT5m7bKmn+ha0fYGs4c0V9Dr4xJU6YKYqfg3wTmL38dDsXfuD
 NMvU73DtGP4ORCPofBOtIVcFx5+Xk2Q9HbA4R2WVFjjC2NshMkdL1E65lZtRNfRwpbIF
 H9gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545735; x=1798150535;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
 b=jS9+7JfdDY9UcIMD7aJftPXCNGxeURniW5uiaiOzuxRPRKfoJG8nKRC4OYfiRbwrEX
 gnUg9WGS7SEgbNe/ZsfqwLqLWjXZNheX4KHDw2zvb+gfKuo+esqRZoEYtpc438zsn0Xu
 S3HLZX+QykGjHpgS7+D3NGIayU9aN67C/nyiN+jyhIDTgffLfu/M1RiJJESqOTk33Ojj
 yJ/JOQBNg1KCDRt3z3NdsF7jEUSOYjtTgV9GAjY41xgK9VYK3hm5gf0rxiSyWki4AW40
 v95HaDewNXJGc69sYrDDKpQI5RUEivIHCUK15AlYblnh06rnFIOttc7y7uhVk1lb+jf+
 5DxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFYOzORBpBxC77Lhs/tBKqALmvCugQ3NCZa1ILnK8fhiOUdf6p9BHvf2Y6H7trgJ3Cv4Syoe3QqDE4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTE086nca9pJuUww57bIM7m0Jh4417ecuOvEWm4cxLijDRMgQb
 dRxKNavfBXeo8SBBkrM6iUNlQ/bbuXLoJtdVHfRlhE2t+/+WjcKwq6tvgDQtRrt6UrOC+i5nbFD
 /adEtk1kn30dephYaZ1Rn83VXWxkVUnM=
X-Gm-Gg: AZFdTZfmPO9FpQRcWLLkKAAYMs6IC/SVO7Y9HMohCLuZi38t3z6dNdBxbYebGf4vzej
 R1S5dXjt8bSOTqsF2FttBMBkeeo1H4BiiTGwBBmCo7O+/g5T82Blm9NIj+3BPeZvgGrkImnRcTn
 Y/KIKoGV0tEKGTjCRHyOcwZFTuDQTVc6l9uImHpv8SyBdmkrxgGoHYakGnBZf4w+SNUecNXksmO
 jAWVUggvZS0obwjZqB35SB9/v+p6yZU80n50X7ZIRwubXr0CUKZWY6TX/v90GZfc8FYl6ul9mF6
 ZHjPdvVKVywx1eTZwPn18ROxpL/dQoZJbgRMAO67YNRYN/sXZf6p6/zVH9JiuEHt6b7jdO4qbcM
 93EroQIIBRVXhwJtM/2US7sMjLa5H0/AxzRiNZ8qnI0J+Inspn+ZhDIkRPnYj
X-Received: by 2002:a17:90b:3e87:b0:3b0:9a1b:b708 with SMTP id
 98e67ed59e1d1-3b970211d28mr2440891a91.62.1797545735408; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:33 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:33 -0800
X-Gm-Features: Aa3M54oVji_BkcP-lq-PvzTBVZZ9cXc8az9ChMUbr8viOsgt0lV8fc0rn5MBpAw
Message-ID: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
Subject: [PATCH 0/2] misc: fastrpc: fix Audio PD remote heap allocation and
 warm reboot
To: Srinivas Kandagatla <srini@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>,
 Jianping Li <jianping.li@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), the FastRPC driver assigns the Audio PD
reserved-memory region to the DSP during rpmsg probe without allocating
it from the device's DMA pool.  For reusable shared-dma-pool regions
backed by CMA, the pages remain in the buddy allocator as MIGRATE_CMA
while the DSP owns them; any HLOS access through CMA, dma-heap or page
migration then touches XPU-protected memory and can hard-lock a CPU.

Patch 1 allocates the entire region from the device DMA pool with
dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
qcom_scm_assign_mem(), verifies that the returned DMA address matches
the reserved-memory range, and returns and frees it on remove and probe
error.  The DMA pool field accesses are guarded by CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT for randconfig builds, the DMA mask is set
before devm_of_reserved_mem_device_init(), and no-map reserved regions
without a DMA pool keep their previous handling.

Patch 2 handles warm reboot: driver remove does not run during reboot,
so a probe-time SCM assignment stays in place if the Audio PD never
received the heap.  A reboot notifier returns the unused region to the
HLOS and frees the DMA allocation, while leaving it assigned when the
Audio PD was initialized.  The release helper atomically checks and
detaches the region under cctx->lock, the static-process path rechecks
the region under the same lock, and fastrpc_rpmsg_remove() unregisters
the blocking reboot notifier before teardown.  The notifier is only
registered for channels with a cached remote heap, and unregistered
conditionally when notifier_call is set.

Base: char-misc-linus (fastrpc.c is identical to torvalds/linux master
at <426c963dc35117b206c5e74993efa201c8e8db85>).

Compatibility with char-misc-next: commit 5bdab8e3f765 ("misc: fastrpc:
map ADSP remote heap into remoteproc IOMMU domain") adds an IOMMU
mapping path and fastrpc_remote_heap_release(), and later char-misc-next
commits replace of_platform_populate() in probe, so this series does not
apply textually on top of char-misc-next.  When rebased, the
dma_alloc_attrs() allocation must happen before fastrpc_remote_heap_map()
as well, and the DMA buffer must be freed after
fastrpc_remote_heap_release() (which handles both IOMMU unmap and SCM
unassign).

Compile-tested with CONFIG_QCOM_FASTRPC=m for all four combinations of
CONFIG_DMA_CMA and CONFIG_DMA_DECLARE_COHERENT (both enabled, only CMA,
only coherent, both disabled), including W=1 builds.

The corresponding downstream implementation was tested on Xiaomi Mi Pad
5 Pro (xiaomi-elish, SM8250, CSOT panel) with Linux 7.3.8:
- Before the fix, accessing the 8 MiB reusable CMA adsp-rpc-remote-heap
  region hung CPUs; bisect narrowed it to that regression commit.
- With the fix, the 8 MiB region at 0xff800000 is allocated from the
  reusable CMA pool (adsp-rpc-remote-heap), with zero allocation
  failures, zero heap errors, and clean device stress.
- Two consecutive warm reboots succeeded cleanly (tested both with lockup
  detectors and netconsole enabled and with default boot parameters), and
  sustained storage/memory stress ran with zero lockups.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reserved DMA pool before SCM assign
  misc: fastrpc: release unused remote heap on reboot

 drivers/misc/fastrpc.c | 204 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 172 insertions(+), 32 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
