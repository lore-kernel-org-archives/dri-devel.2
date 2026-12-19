Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E586A606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PI8X8bGr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EBB010E58C;
	Sat, 19 Dec 2026 07:39:20 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3DBB10E58C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:39:13 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so14466335ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665953; x=1798270753; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
 b=PI8X8bGrY6YmepHfUabK/5SGI+n4xb5XIswh5YtCd/kcxDufF/fL0LWWqt1ZKA9Qa4
 +7HOSuCmwVO4NhctY0ZL2n3W/0bX/9tUfYgeQoHHKNyDblyzhzImlTag1eJK3Fc1qSS7
 LvoyEeRW97/TRfbQ/DqQOEquqAVegiPWB56PQEbz0a4lkDAqT8/0JlZxexCfmNZna/vd
 /JbBFhsJ88R2OywJtecv8qtfd2w1rXOtnL39vl7SH7TJd6iBg5wn0l9MV84mcrl5BjMi
 pZTfYpUUaihSgzE2jBgl9VNk5PHWg2qbykikvqV2ERPxSlmIF4eRgl9Su/SbBTisjhOg
 /Hxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665953; x=1798270753;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kKnKwhRyYEXf2GNlyo+miRXcwUirSBDvwIXN9ln2Sks=;
 b=E9e2P5yopZg1BeAPdyn+NUHg/BiDGfM7H4UR913ST18i9Sbmrpkk1ua/Gx0rhgaj8l
 7bcawcQvaI4NDcsDf+riCMvRpKnRjHIE8vcAr1y+ifa4zyS9VT8EDQx1OhQWXwiLoKsY
 vDTQr3QbksBT2KuAQS0yhJuKIZUutCh5l+E6QPgWAz7Y1JNZ434cc9hRPLYY8WuXAyBX
 onTHda0fw2NUPw2ntdNSwPyStIRwEsqPanpcSqQimsM0hVqRdCTrvjmt+8OASFDTFOJS
 3hYz079rkVIyvMqksybeHbmN8nLxLU2NTU5Rl4RRDpw9nDfweSIhc+UQ/IrxJVS74qH0
 4/dw==
X-Forwarded-Encrypted: i=1;
 AL+hErFN5DPPFNf/FMp5j4sQuEY6HqKM7IQyBjCClHXFwyfcmzI7fjj9UUSdotWc5VXLS2MCu/jySbXlmWU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5gttByhH1piPm1AcfZjbicDEpCnUFlCjbBgcta2n/Tf7/+Y0F
 E7t98H7XBVhSoXrXgC0k88/A0NXcLhguN6+O8aL+0C6Vk4nrY3/H+m1E
X-Gm-Gg: AZFdTZeeyGXZuTvna2ogSEV8FMeBxmvHSOuczqO4z9xEff3s7OyB/O14b/txQGRuMNp
 on5HRFf9MXZBITEkDBO+WmgcpAlvm/G2gAYCQDWRSsmOgRAD8WPaPWjLL2zCnvpzphMpRSZb71c
 IwaPaUkrpzZPkqkxOGloekYbjTgxIIru2Gt0GeZ12QTdiCqf/6bgWEwO8VwKmq2BRdk54LnXCbF
 tal9kaxg3pcAcYf17KRk3abbMDw11TXjYGQQT5tks+bSwkV4OrC8+jTpkvEu92fYUd1zeW/SzK3
 RjansrL7X9mjyroxH8OwloUNOozhWVBuN79Mjz4iKVuP6w9mtLygHiWyzhYMDheqoNiTEFmWTZY
 G462hbWT85USIseYkPgaPgFvSbe/wIxRlvEJDRimndM0bXIFosHbt+MsaTM0blxkzIKCd/oM0LE
 nyEgOK5YCJBo3dHR9+TUyPXHqrEB81x7wvN/21HZ1ZHHe6syCupka/rB3nIKKaIVfRLoh9X7Z4M
 knRi/r1EfDBvG3FzwFK9OHrTi3yC2ywudVPYsqqEjRmyd5sxynxcAYHu+oJ0o35lBWRI2pvA/Ke
 bEWZQMNeetRvks5FsVA7BakBJCdFL71MtOpXKQFNNOilgcU=
X-Received: by 2002:a17:902:ecca:b0:2f5:96ef:d09 with SMTP id
 d9443c01a7336-2f596ef0e16mr4208685ad.4.1797665953254; 
 Fri, 18 Dec 2026 23:39:13 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:39:12 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
Date: Sat, 19 Dec 2026 16:36:05 +0900
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOUzJmsC/zWMwQrCMBBEf6Xs2UWTQor+injIJlu7QmJJ2lAo/
 XcTxdu8YebtkDkJZ7h1OyQukuUdK6hTB26y8ckovjLoizZKqyvOJWEJSBI9lh7nxDPSYMiPgzK
 98lCftRxl+1rvjx/nlV7slqZqC7KZkZKNbmqVTwGDZHf+B4y8LXAcHxpSP4WgAAAA
X-Change-ID: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Gyeyoung Baek <gye976@gmail.com>, Jiwoo Kim <arpe1618@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current bind paths do not separate allocation, application and
release; the three are mixed together. This causes the following
problems:

- Bugs:
  - pvr_vm_unmap_all() endless loop (hang): it allocates on a path that
    cannot fail, so an allocation failure makes the unmap fail. The same
    VA is then found again, and the loop never terminates.
  - Three UAFs: a page table sync outside the lock, an MMU flush after
    release, and a VA unlink before the flush. The GPU can reach freed
    pages through its TLB.
  - Others: a missing flush for maps that overwrite existing mappings,
    and an unlocked GPUVA list update when a map fails.
- No asynchronous VM_BIND: its upcoming run_job() is in the fence
  signalling path, so it cannot allocate, release or take a dma_resv,
  but the current apply stage is mixed with all of these.

This series moves allocation to the front and release to the end,
leaving only the application itself in the apply stage:
- create: does all the allocation up front.
- apply: only updates the page tables, syncs them and flushes the MMU.
- fini: only releases, after the flush.

Patches 1-6 separate the mixed parts on each path, fixing the bugs
above, and patch 7 routes every path through a single pvr_vm_bind()
with these three stages.

- Patch 1 separates the sync and the flush from the release and moves
  them under the lock. (two UAFs)
- Patches 2-3 switch the GPUVM to immediate mode, so that map and unmap
  no longer take a dma_resv. This also fixes the unlocked GPUVA list
  update. They are taken unchanged from [2].
- Patch 4 defers unlinking removed VAs until after the flush (UAF), and
  flushes maps that overwrite existing mappings right away as well.
- Patch 5 splits MMU op context init and fini from allocation.
  (no functional change)
- Patch 6 turns pvr_vm_unmap_all() into a single op that does not
  allocate. (endless loop; supersedes [3])
- Patch 7 routes every bind path through pvr_vm_bind().
  The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

The VM_BIND ioctl, the asynchronous mode and sparse mappings will be
sent separately on top.

[1] https://lore.kernel.org/r/20261108-pvr-vm-bind-v2-0-730103d2cc9a@gmail.com
[2] https://lore.kernel.org/r/20261011-pvr-gpuvm-immediate-v2-0-744ddc6644c3@gmail.com
[3] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com

---
Changes since VM_BIND v2 [1]:
- Drop the VM_BIND ioctl, async and sparse patches (v2 4-6/6); keep
  only the preparatory patches.
- New patches 1 and 4: fix the bugs Sashiko reported on v2.
- New patches 5-6: fix the pvr_vm_unmap_all() endless loop (5 is
  preparation); supersede [3].
- Patch 7 (v2 3/6):
  - Move the sync and the flush into the apply stage, under the lock.
  - Route pvr_vm_unmap_all() through the same apply and fini too.
  - Drop cond_resched() from the op creation loop.
- Patches 2-3: rebased only; no logic changes; Reviewed-by tags kept.

---
Gyeyoung Baek (7):
      drm/imagination: Sync and flush the MMU before releasing bind resources
      drm/imagination: Switch the GPUVM to immediate mode
      drm/imagination: Stop locking reservations around map and unmap
      drm/imagination: Fix UAF of removed VAs before the MMU flush
      drm/imagination: Split MMU op context init and fini from allocation
      drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure
      drm/imagination: Route map and unmap through pvr_vm_bind()

 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_mmu.c      | 165 +++--------
 drivers/gpu/drm/imagination/pvr_mmu.h      | 123 +++++++-
 drivers/gpu/drm/imagination/pvr_vm.c       | 447 ++++++++++++++++-------------
 drivers/gpu/drm/imagination/pvr_vm.h       |  46 ++-
 6 files changed, 455 insertions(+), 338 deletions(-)
---
base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
change-id: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

