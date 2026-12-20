Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F032606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KT9pAnK1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99A9010EC69;
	Sun, 20 Dec 2026 17:55:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B1B910E5E5
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:55:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F27C160F98;
 Sun, 20 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797789302;
 b=FCzzJ/QwtbpPAU0kLmdzFODAIncHcplcoyylPTjF9saqnhjasDIF2moI8fWs8UX5NdkD
 JSgXLL1EfML7xPGe/OfP2PC4Hs5mXX8279g0dyeFhDSOOEQILAUJCpjNleAQkTDZYBns5
 RpSMUey3Sc5OoA5uwF95rQOf8V2Kn/O9HKORZKUPz5pXuMgDf8d77HSt2lEU6PTwu3V9/
 CVl7Qkkj3bf5AlI8h4Vrvt68GGjkq7uEkwTjgPLz7eDDSLnCJ6GLrf5+O1hitMOHFnPMM
 2O/iT1XGDTQoTZRH1h+LrEaM1tPJf5bximOgM1JMrRkpKLxaLjlb4J1L8Ww4qvkH4Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797789302;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
 Content-Type:Content-Transfer-Encoding:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=rngjCh8Gr1IPI/t4QDlajjcTjJk6lKOlnqg/Ys5YGWU=;
 b=mLxO5oNM72r4ev7sWoL16ulczn/GDgnLlO3Lv1Xmh7M+wT0jGnV1jbj8btYc0h51/z+p
 8lhaGooYuHksEd44mpQOC7DH+Uk41YW8ps19owPctkhRGfMPk1IbQd/mYQk+EMqd16RbH
 aiJDgLM+K9yVHiCR3fNr5w5jg1cbmSuy8H5PuKV1j3DVW4QDvl0Yo9cSqWKYy7oR2rnfT
 lhKanehHNDgUlrrwg3BfVLpt1BpptP3ul/eB13VrfLcZqPfH4VoMVpTM4LvM4Fk1q8ox7
 IfjT9VqCixjAri23SeVPPy+AhZ4R1SWnfJjaisl+1NgXcOZvf5dizTCc90tt+RJxRUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1552B1F000DD;
 Sun, 20 Dec 2026 17:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789302;
 bh=rngjCh8Gr1IPI/t4QDlajjcTjJk6lKOlnqg/Ys5YGWU=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=KT9pAnK1vHERA7XGTI/TGqWrzsm/IEX2LmnOLS1LK4SrIjiEyQA6orY+ZG93VvAp3
 7wSjuaizP12IWOI9Uzf1R/DALhrFJiXBqyCZgrOduihpIRW+UHBEmgaSlkSXH9afZf
 yGB5z7l6U8VkK1HtgacTJcn4TQWyTS5gsStiSv//2AS70SSkWuMSzqApvnSA29s0dg
 Ac72ftLEKvp/WLaFNv3RJ4mtDjgUWlBZI6RjbFlN2ewUVl/9L+Q/puxH6QBYxAumwU
 s1yHYcNfd3R6mrduXxpWejJ0pzw5qLeXRG0I/Cw553kFXrGKhEhniAHSTZdt6Kkddo
 2mfV4EIXobD+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 949FB55D77;
 Sun, 20 Dec 2026 17:55:01 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v3 0/2] misc: fastrpc: fix Audio PD remote heap allocation
 and warm reboot
Date: Mon, 21 Dec 2026 01:55:01 +0800
Message-Id: <20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789301; l=5083;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=vSbBUufp54DxjqXUU4ghdxZYM1i8YnXsCxPe2SO0kvg=;
 b=pEYlrBUaqCWepA9bAvTys9vsc3fMX6zI5T/1xWJkC6ZWQDGrSKdTuQfhpKKzcxADm5Ad858Kk
 xpCHXbRuqB+AT15J3+wKjyObOAhmCNOLlbzoMW0QQAIyF8pgdDv/oz3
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
untouched.  Reads of remote_heap_addr/remote_heap_size in
fastrpc_init_create_static_process() are guarded under cctx->lock.

Patch 2 handles warm reboot: driver remove does not run during reboot,
so a probe-time SCM assignment stays in place if the Audio PD never
received the heap.  A reboot notifier registered only for ADSP_DOMAIN_ID
channels with a cached remote heap returns the unused region to HLOS and
frees the coherent CMA allocation.  A monotonic remote_heap_sent latch
(placed in the existing padding after audio_init_mem) ensures that an
invoke failure after delivering the address cannot cause reboot to
revoke XPU permissions from a live Audio PD, and cctx->lock serializes
reboot against concurrent static-process initialization.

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

Changes in v3:
- Addressed cross-SoC and race issues flagged by Sashiko AI review on v2:
  - Restricted full-region allocation, caching, teardown and reboot
    notifier registration strictly to ADSP_DOMAIN_ID channels, and
    restricted coherent DMA allocation strictly to DT "reusable" CMA
    regions (avoiding non-power-of-two no-map shared-dma-pool failures
    and leaving SDSP sid == 0 pools and shared VMIDs untouched).
  - Fail probe instead of SCM-assigning free CMA pages when
    devm_of_reserved_mem_device_init() fails on a reusable ADSP region.
  - Switched from dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) to
    dma_alloc_coherent()/dma_free_coherent() so CMA pages are zeroed
    before crossing the VMID boundary.
  - Guarded all remote_heap_addr/remote_heap_size reads in
    fastrpc_init_create_static_process() under cctx->lock, and added a
    monotonic remote_heap_sent latch (in existing padding, 0 extra bytes)
    to close the audio_init_mem reset/reboot race.
- Adopted scoped_guard(spinlock_irqsave, &cctx->lock) as suggested by
  Markus Elfring.
- v2:
  https://lore.kernel.org/r/20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com/

Changes in v2:
- Resent without mail-client line wrapping; addressed Greg's v1 review
  comments (removed redundant bool and all #ifdefs, kept Fixes tags on a
  single unbroken line).
- v1:
  https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reusable CMA heap before SCM assign
  misc: fastrpc: release unused remote heap on reboot

 drivers/misc/fastrpc.c | 250 +++++++++++++++++++++++++++++++----------
 1 file changed, 193 insertions(+), 57 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1



