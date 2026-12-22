Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DFB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5NPkICb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB70B10F109;
	Tue, 22 Dec 2026 23:58:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21CD210F109
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 23:57:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D440609F0;
 Tue, 22 Dec 2026 23:57:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797983877;
 b=zk3zwevW8g5j9xtNe48lCTeQoIktocVX+HJSo1OvRJ8B1DtGsjAAtBqyVYbQKfOhfNNp
 XPM4aOF80AeEOZ1wrN1CK1cDfIJWC2seT7bdVF62xi3+mrqALCKnVagyAraF27JISdsqG
 W3roSWuY8hqFMKi0dCTZ6H8/7uMcP0I2lfqh+DoosvAbJwSJ9kSy/1ugcIEgj7Xmblh4T
 x0MlO0qxD37nXFUxm5ys7ce2y8/+OWyt2Lfa/ioaWPaeNFB9s6Hu4rBmYM3KSUvr+zctq
 xhMHpvdPiLBc25BrMMNjcsFSg+DA9jljpmdbhDidbZsHDtPTVwUR2hhp9iClDmn26Tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797983877;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
 Content-Type:Content-Transfer-Encoding:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=I+LUnb+A0qcC/cc97MO7yPIHAIk7cittVr7K3smtThI=;
 b=l8v6Syk9Wr+xYLv5bOE3X8WJMih82HSXDV8b5GPRRobPx2KTp4ulxT7ADvMu3wRsDGxU
 zJcjDpr/VN3rpEFDQlWzAL9QBIxXWNTQcclZjXiAJOeTzJ/Puo8+z4te8Jk6BZk/f3Dn9
 DmvWx/8qHOdbJg0H2OGBNHj/8fEQedbaunFpRHUi2VPCGgEDV5TaiI8/9WbK+AJJiu5ZS
 y43E6NwDjQTA/kkHhONGDzd6LV9HUdwHfDqQuk1BbpJPOoQcfNaxDlG2qDWWRfMLH5m/T
 sFAVKpO/Txx/1A3INOXkjTuDeJ1et6CgTo2DN7u/4Qr+VYq/MGErh7akROyR9oOaqIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 381221F000D9;
 Tue, 22 Dec 2026 23:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797983877;
 bh=I+LUnb+A0qcC/cc97MO7yPIHAIk7cittVr7K3smtThI=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=B5NPkICb0lCYJKPXrUKQjAA/doi8kMxX0Qfu8T5NYMcw/00N1oR6I3DuD4uvGEYN0
 F8TAPlOIsUDUJYUJXw81bPBMdihkqsGDyNR/GP+3eVz+QWwU7OGN5Zp/BC0HiNRARV
 c7wawS9M5baI+ojGRNQSUcg90v7Bi4Ys6ImrOWhNyZiZVNUAsG9DYXHdEl6R3BILre
 2PqPuc0SIkUlSalPSxMCeAmu8vfSUZAn7w8NPtVS2GK4TlVKV7vEe7L8lagOTsahC6
 B1U41xIAkSW65/EBjSe/pAJ2pA9emDBq2JklDPV+AvSYxQQfw5FxQXAe6ET3fkkPMx
 kxRcM/5vCJNcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C14BE56C20;
 Tue, 22 Dec 2026 23:57:56 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v4 0/2] misc: fastrpc: fix Audio PD remote heap allocation
 and warm reboot
Date: Wed, 23 Dec 2026 07:57:55 +0800
Message-Id: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797983875; l=5177;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=KbNDcJ1/piFA5IKjHyyUEakYru/qiounP6HZzdrmj8g=;
 b=T86vhFT15x0NjDj9uly9UZ+D84YUR5vCuSJWNYhyTFpuJwBsdEhHzz1El4kXBbJ+3QxPt2zUo
 /YxI5fdy+EPAFeE6s+Xqk6bvbCQJuRshgBUQ8FFy/32mAKt6ljehqbS
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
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
Reply-To: zeshimengxin71453@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), the FastRPC driver assigns the Audio PD
reserved-memory region to the DSP during rpmsg probe without allocating
it from the device's CMA pool.  For reusable shared-dma-pool regions
backed by CMA, the pages remain in the buddy allocator as MIGRATE_CMA
while the DSP owns them; any HLOS access through CMA, dma-heap or page
migration then touches XPU-protected memory and can hard-lock a CPU.

Patch 1 handles reusable CMA regions for ADSP_DOMAIN_ID channels: when
the channel's DT memory-region carries the "reusable" property, probe
requires devm_of_reserved_mem_device_init() to succeed, allocates and
zeroes the entire region with dma_alloc_coherent() before calling
qcom_scm_assign_mem(), and verifies that the returned DMA address
matches the reserved-memory range.  The region and coherent pointer are
cached for ADSP_DOMAIN_ID only after SCM assignment succeeds and
released on probe errors and remove.  no-map regions (including
non-power-of-two shared-dma-pool regions) and SDSP channels are left
untouched.  Reads of rpdev and remote_heap_addr/remote_heap_size in
fastrpc_init_create_static_process() are guarded under cctx->lock,
returning -EPIPE first after removal and keeping dev_err() outside the
spinlock.

Patch 2 handles warm reboot/power-off: driver remove does not run during
reboot, so a probe-time SCM assignment stays in place if the Audio PD
never received the heap.  Implement fastrpc_driver.drv.shutdown to
return the unused region to HLOS and free the coherent CMA allocation
for ADSP_DOMAIN_ID channels under device_shutdown() + device_lock(dev),
avoiding a reboot notifier block in struct fastrpc_channel_ctx and
closing the async probe-vs-reboot window.  A monotonic remote_heap_sent
latch (in the existing padding after audio_init_mem) prevents shutdown
from revoking a heap after an invoke attempt may have already delivered
it to the DSP.

Base: char-misc-linus at <0c2bc7e77f8a46125d6da37a048612fe7dd4be24>.

Compatibility with char-misc-next: commit 5bdab8e3f765 ("misc: fastrpc:
map ADSP remote heap into remoteproc IOMMU domain") adds an IOMMU
mapping path and fastrpc_remote_heap_release(), and later char-misc-next
commits replace of_platform_populate() in probe, so this series does not
apply textually on top of char-misc-next.  When rebased, the
dma_alloc_coherent() allocation must happen before
fastrpc_remote_heap_map() as well, and the buffer must be freed after
fastrpc_remote_heap_release().

Compile-tested with CONFIG_QCOM_FASTRPC=m and W=1 on arm64 (clang) and
x86_64 (gcc), with CONFIG_DMA_CMA enabled and disabled, both after patch
1 alone and with the full series applied.

The corresponding downstream fix was tested on Xiaomi Mi Pad 5 Pro
(xiaomi-elish, SM8250, CSOT panel) with Linux 7.3.8:
- Before the fix, accessing the 8 MiB reusable CMA adsp-rpc-remote-heap
  region hung CPUs; bisect narrowed it to commit 9e47ad9c562e.
- With the fix, the 8 MiB region at 0xff800000 is allocated from the
  reusable CMA pool with zero allocation failures and clean stress runs.
- Consecutive warm reboots succeeded cleanly (tested both with lockup
  detectors/netconsole enabled and with default boot parameters).

Changes in v4:
- Addressed Sashiko AI review findings on v3:
  - Replaced the reboot notifier with fastrpc_driver.drv.shutdown
    (fastrpc_rpmsg_shutdown()), closing the probe-vs-reboot race under
    device_shutdown() + device_lock(dev) and dropping reboot_nb from
    struct fastrpc_channel_ctx.
  - Checked !cctx->rpdev first under cctx->lock in
    fastrpc_init_create_static_process() (returning -EPIPE before
    touching fl->sctx->dev) and moved dev_err() outside the spinlock.
  - Scoped __free(device_node) rmem_np to the ADSP_DOMAIN_ID block so
    the node reference is released before qcom_scm_assign_mem().
- v3:
  https://lore.kernel.org/r/20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com/

Changes in v3:
- Restricted full-region allocation, caching, teardown and reboot
  release strictly to ADSP_DOMAIN_ID and DT "reusable" CMA regions;
  failed closed on reserved-memory init errors; switched to
  dma_alloc_coherent()/dma_free_coherent(); added monotonic
  remote_heap_sent latch; adopted scoped_guard(spinlock_irqsave, ...)
  per Markus Elfring.
- v2:
  https://lore.kernel.org/r/20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com/

Changes in v2:
- Resent without mail-client line wrapping; addressed Greg's v1 review
  comments (removed redundant bool and all #ifdefs, single-line Fixes).
- v1:
  https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reusable CMA heap before SCM assign
  misc: fastrpc: release unused remote heap on shutdown

 drivers/misc/fastrpc.c | 234 +++++++++++++++++++++++++++++++----------
 1 file changed, 179 insertions(+), 55 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1



