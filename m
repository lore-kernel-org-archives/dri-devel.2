Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF04F606A698
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDWgXCbi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A9A810E03A;
	Mon, 21 Dec 2026 11:57:11 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C28E910E03A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:05 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso696575e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
 b=NDWgXCbi12tlZh1h6ffDLyihQFaNZdNPaNyC/X+3pVdr8tHnxZLpwEK8vvc1C0wP/Q
 azoxcpKKHXtlNv5yBWpo1evPb8Vnrb12hjQEj7jaJuZiDc97CJaNgKgsURhx/sOjhchs
 MLkuWK4+BbfG/B4bPlm/6jPuQjyfEnUU9BtVj6Bn0M0Ml80Em5jjoJnffVuAwnsnGoqt
 Lzfq4jZU3whM5GiITHhYNU/WH6qCTJPdrDd8l8wNJ127gs9LsL7B5HrZJVS5YohIToVt
 uUxRmsQGlScVAi78JyWSLtND+gqdc+H/vj8rmwBY+UBw8WQZTx2bPncseCvltfsMN8sm
 oHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854224; x=1798459024;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
 b=zavuzLYQuQ57mV5KjOi21bMZk+IMFW3AE4Vq9SnuN20igL8xQVn/w6reXP7ATaF7Ae
 9p2evHnQiZ5h1sftziaVivO0wdwU/n/gwT6YLuRNdWegBFrUGMxgeu/nL5pIW7Vk+9eI
 F/0CSD7JNSrkdSRPBK6TY9UYLiBa8xLeDiFRt4gx2EvoL5nhMGzteJt9v+V6msic0bsG
 4PZ030/WctDMN8NsjKf53Po2WluClRIM2QZGmWadY6ESx2lj2BmE9WSgy32Y86nCGp/c
 2iU+HqsmAv7z3303NHCpMOJpK4DZm2XXxe8tX3B5ddaWp76S6c8dIHJPaaniOZ87PImG
 xA1A==
X-Forwarded-Encrypted: i=1;
 AL+hErFsIHX4YwNm2Xp3nO+mr9t1wKofha2PpOZPcTTuPsj+Fk3g0ShaUKYn6sTHgeH3TFChomixeCMr7xA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYou+3jUnZuvXEBblxiLs3LJ9obm2Es7OAATTHvvCT3gvYtyPV
 R8Qca6+iMcsfCnMl/L+brAAv6p5wr5sHfcolSN4PhwEjC1L6NYrdEMa6
X-Gm-Gg: AZFdTZd41ayoLcmY7F3dA6Nf7JVDO0HHOS5utEd+u9qvwDfqz3BuBYCU575t0vWeRKc
 lHO8C5JCzlrbina4Icfg3HbHfVysT9JsiWdQyC3QzqLXwmggZ+CnDpJgaV3LSbmCtEtsot1I6lX
 Ij+bZHnRer05R8G/GKYMSsAHpNbU5tM2sQTku5uGWCGo7uahAVR3jtMZWGtNkLmNnb/lBte/8e3
 fIpbS+aHPkqupbAQK0ayxRJodAmMZJ+bHSu1OkA+MHhNt74VjpOIfPYvm/ZM93k7Q4q3vG0G/Uo
 MPvBU1bxmoHezn1zyV8nmGaWDuU22QcMa3wFAAOrYmAcNoG8e/Nrez/I8VvOjEc9vX2+lf6urhu
 E9oSbR+tVvxPATSnD4AIwABou3jNUrcvmEoA4tbRzrCORwVevyh/vyCM/e0+G1yw0oHtsK6uYMG
 0EB4nhCKWhwMR6IseGc9tF/sVxS1kWUZHy5/ZydbJpcnCVE+u1Qu02FBekIeaVd/EutZjMa7rSu
 OnUQqYaErEmBOeY+v4oqkevjqtuf5gV1xaaumDkErRAnzNPoiSq1DAs0S/2upg/E2ggAGzD02i4
 K1aTKTIJOAoCwja5L+Mgo3YWVrEarwCu4EswNqNRbsNB4VroGRrmCCEFWkA1RXu69FxaKn/ZUjN
 zBSFSeDrfL3AiK4BkeOlB
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id
 5b1f17b1804b1-4bdc0f3c2eemr48994295e9.6.1797854223895; 
 Mon, 21 Dec 2026 03:57:03 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:03 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 00/09] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 12:56:53 +0100
Message-Id: <20261221115702.99742-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v11 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v11 00/05] RK3568 NPU device tree
support", sent to devicetree@ / linux-rockchip), which this series
does not depend on: the driver matches rockchip,rk3568-rknn-core from
its own OF match table and simply does not probe until the DT nodes
land.

Other v9 review items addressed here:

- checkpatch: the whole series was run through scripts/checkpatch.pl
  and scripts/checkpatch.pl --strict; all reported warnings are fixed
  (the "DT binding docs and includes should be a separate patch"
  warning went away with the DT split; a "fall through" comment in
  05/09 was reworded).  The remaining "Unknown commit id" notes on
  Fixes: tags refer to commits not in every tree and are ignorable.
- No functional changes vs v10 except 05/09 and 07/09 (detailed in the
  "Changes since v10" section below).

Changes since v10 (Sidong Yang's review of v9/v10 on ROCK 5B+ / RK3588,
2026-12-21):

- 05/09: rocket_core_detach_vm() leaked a runtime PM reference when the
  core was already active (pm_runtime_get_sync() returns 1 but still takes
  a ref, so the put was skipped; usage count never returned to 0 and cores
  never suspended again).  Now uses pm_runtime_resume_and_get(), which
  returns 0 on success so the reference is always released.
- 07/09: the create_bo error path put the VM and NULLed bo->vm before
  drm_gem_object_put(), whose release path (rocket_gem_bo_free) then
  dereferenced the NULL vm -> oops with reset_lock held, deadlocking all
  later create_bo/BO-free/reset until reboot (reproduced via the 04/09
  -EAGAIN path with a reset pending).  All error labels now funnel to a
  single err path that only calls drm_gem_object_put();
  rocket_gem_bo_free() skips the unmap when the map never happened
  (bo->size is set only after a successful map) and the drm_mm removal when
  the node was never inserted.  Also fixes the rocket_device.c hunk header
  off-by-one (wrapped drmm_kzalloc line) that made the patch "corrupt" for
  git am.

Same base as v10 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series (v11,
extlinux l26):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (v9 05-12) on an RK3588
(YourLand CodeBook): patch "Keep the IOMMU domain attached across
jobs" (05/09 here) saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 ->
37.6 ms), same correctness, clean open/close; Tested-by on that patch.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   | 68 +++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   | 26 ++++++
 drivers/accel/rocket/rocket_device.c | 29 +++---
 drivers/accel/rocket/rocket_device.h |  5 +-
 drivers/accel/rocket/rocket_drv.c    | 73 +++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |  6 ++
 drivers/accel/rocket/rocket_gem.c    | 88 ++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_job.c    | 80 ++++++++++++++++++++++++----
 drivers/iommu/rockchip-iommu.c       | 34 ++++++++++++
 9 files changed, 393 insertions(+), 50 deletions(-)

-- 
2.39.5

