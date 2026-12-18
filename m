Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F53F606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxBeH09O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8184E11356F;
	Fri, 18 Dec 2026 10:21:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE09811356A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 04068611E1;
 Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797589280;
 b=CzHRxXCcdHpWDaJWbOHK5BNqYC5MPS8xvfnI83Uvpu3lEMWpQt6+up8qRaT3ZAxmwO06
 7jlnlJx6DAr+Av9H5U+taRYXy93KW+arUl8NFpsWOsVzvOi/ZrVR0Fn+LssvB4PK5V4nU
 c1GDRjWGQFazV/Wvs+BMazoApGIzLx6exmeE+1ea/cLCDh6b4O3jkBjMy022Vu4G0DJ+c
 1Mm15UIR80vmpuzA3YHEWTghvGEPePySNN4JC5O3pYKJlbREuSWypcs8H72WoeGdl5vAl
 K+VZRA00T7BFRrS7+0VsFCntzYQtnJZ/sB4GHG/44NHebXSVFdUGT0VOiQ1FdLFowtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797589280;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
 Content-Type:Content-Transfer-Encoding:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=lP9vlQm3g+ctzKA8LLrQ0aWNKTw97ovIAAHfh3/to+s=;
 b=gklQThOI6i0yFmgezWuQygBFyvs6FGHKtcAtBrZwx9giwuTUJlbls6LrxJaD9W4JZkie
 8emsLbmqF5V1JRCbgsBKy7HIJJFx8WAV0E8Waihtz7J2cctMLAeMSLUfIugDVX+YMFruf
 DafGA/GAjCsYc1LXUVOBGmaP9S9Md5Tqol8fZUoixwyY5ITFWMI0kayCnzdPUuC7u5pdt
 llUJq949fL3dyUZnsVgVfNUNPnc9rbHnnMdkkhDGtneE1i5ydq7+taGNfu6jMPOt5YjSW
 0v+s1RIB8dIfLbkPaPFNtZLpf27StLfuKvKTIEXO5qwW49yafm5jVivfjnV5emCtI0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 229741F000DA;
 Fri, 18 Dec 2026 10:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589280;
 bh=lP9vlQm3g+ctzKA8LLrQ0aWNKTw97ovIAAHfh3/to+s=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=ZxBeH09OcyQb8ulhv2Cu6qJ2OX8fZtG9Ww/NLze4oOxyH0TvFVNR3/3kOmzHnuJbR
 LTCVcGsjDMQx65vDu/JYfnWD+C1n/ZaBxRXLe6DHDcYX/Bklyf0+99foeECZ9N/3mH
 55Bzn2mJYOme1epE9HSNZl0/wDNwJ5s9VoWkQH8iaX8rdw5DmifJsXRILvv1wMr1QJ
 G50Dsk38r9vuBlzML2UD6KszEYi3UA3o885Tpqp+/U7GQ4+KUCKsmx/Zyq/hSzCPjq
 6YSv/sK1G9XLTVufgDvZnmvDMW4AmVOhKlC6ZkCzSJ77UnDkI4w+HPvrwByMMwGqpK
 XlWaNIOyf0QiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 76E0455220;
 Fri, 18 Dec 2026 10:21:19 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2 0/2] misc: fastrpc: fix Audio PD remote heap allocation
 and warm reboot
Date: Fri, 18 Dec 2026 18:21:18 +0800
Message-Id: <20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589278; l=4636;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=SK72HBmhApAJDk0msxAvkA10g5YX/58W3SugM/jLMWs=;
 b=POcEL0WY4wP2E4gOYokfQ08j+PN+XEMIxfFmFFZ1OEhehMvIH5alFI2qPFScMDji3shJWZFUY
 ebK1DukVvp7Bh+DjI7X7I5X2rJjo0+JsAyYqD0JNgSmAn8YzpX+r0Rs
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
the reserved-memory range, and caches the region and its DMA cookie only
after the assignment succeeds.  Whether the region is backed by a DMA
pool is derived from the return value of
devm_of_reserved_mem_device_init() instead of preprocessor conditionals
on struct device fields; plain no-map regions or kernels without the DMA
pool allocators keep the previous handling.  The DMA mask and channel
lock are initialized before the reserved-memory init, and probe error
and remove paths release the cached region.

Patch 2 handles warm reboot: driver remove does not run during reboot,
so a probe-time SCM assignment stays in place if the Audio PD never
received the heap.  A reboot notifier returns the unused region to the
HLOS and frees the DMA allocation, while leaving it assigned when the
Audio PD was initialized.  The release helper atomically checks and
detaches the region under cctx->lock, the static-process path rechecks
the region under the same lock, and fastrpc_rpmsg_remove() unregisters
the blocking reboot notifier before teardown.  The notifier is only
registered for channels with a cached remote heap, and unregistered
conditionally when notifier_call is set, with the notifier block placed
at the end of struct fastrpc_channel_ctx to keep the field layout
unchanged.

Base: char-misc-linus at <0c2bc7e77f8a46125d6da37a048612fe7dd4be24>.

Compatibility with char-misc-next: commit 5bdab8e3f765 ("misc: fastrpc:
map ADSP remote heap into remoteproc IOMMU domain") adds an IOMMU
mapping path and fastrpc_remote_heap_release(), and later char-misc-next
commits replace of_platform_populate() in probe, so this series does not
apply textually on top of char-misc-next.  When rebased, the
dma_alloc_attrs() allocation must happen before fastrpc_remote_heap_map()
as well, and the DMA buffer must be freed after
fastrpc_remote_heap_release() (which handles both IOMMU unmap and SCM
unassign).

Compile-tested with CONFIG_QCOM_FASTRPC=m and W=1 for all four
combinations of CONFIG_DMA_CMA and CONFIG_DMA_DECLARE_COHERENT (both
enabled, only CMA, only coherent, both disabled).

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

Changes in v2:
- Resent as clean plain-text patches without mail-client line wrapping.
- Addressed Greg's review comments on the v1 series:
  - Removed the new bool and kept struct layout clean: only
    remote_heap_cookie is added after remote_heap_size in patch 1, and
    reboot_nb is at the end of struct fastrpc_channel_ctx in patch 2.
  - Removed all #ifdefs and fastrpc_has_dma_pool(); probe passes
    has_dma_pool = !devm_of_reserved_mem_device_init(), and the region is
    cached only after qcom_scm_assign_mem() succeeds.
  - Kept Fixes tags on a single unbroken line; added per-patch changelogs
    below ---.
- v1:
  https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reserved DMA pool before SCM assign
  misc: fastrpc: release unused remote heap on reboot

 drivers/misc/fastrpc.c | 212 +++++++++++++++++++++++++++++++++--------
 1 file changed, 174 insertions(+), 38 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1



