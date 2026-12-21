Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C4E60A3812
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HB0E9B5K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B95C10F371;
	Mon, 21 Dec 2026 09:15:47 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A367E10F36E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:41 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso10669625e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
 b=HB0E9B5KmpIdJnM+iEPPKTBR1n1eK48FF+a/VWA0idBVpVO6QPo5hdoJRCqFvZNwDt
 QrbaUALJSscCj4j05Uy26h8R4ToyoJgcdXCgJQ6rPk1FKxzjWjaZ/t/4FY286XQAhNaU
 ErD8/az+k1U9d8H32iaSDW9a54wPVY5QpmDyMlljr1nopMkNOOu8Cs7Uctxgu81ltxBj
 5/tpzVtnu3Y1nTrziUTKOfsMfoU9tTwT6e3RtH1qb5g+LlGAK0NUx/Tkc0vC7rBUt1f8
 v4kcpPFoXji3hHh39HsBDL+PtiMCySrnoIO1LTCWJrT9alAHVrOQ5g5LJxazeTIRnXyK
 uGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844540; x=1798449340;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
 b=KAtngvFoW6pM94esL0F1K13MF+Lz5WS6VuqgcIxxIuBCQobBHrf0ESfZOkjdEgBBwx
 aymDCltmWeRWwPievDfnMAHey7VzD1WpHguhScYmkihFVX6pc9+dF3klxeDCUuzfZqYV
 Ss9SLI+PhdeVc6KKv6nmS1xK9saCXYnzVGT08hCyc7Kt69hY5gDtz63q/bIgkSAN10Eo
 NYAWqcW+g91RlX2lJE1MbS8KB4M1TfQPT74sNiwtdPSZz8q6S6qeEOQXkwg0jIkXBfSg
 k7jWNyuBCDPicrszB0sZw8iSdeU9gu/QCSlL6dyYb+uy5KzILxvQRKiqXuQk+2p9lQkL
 U0eQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE1tmeLNF7cOrJeGNgevCRwltFUbDuvZID7315l5x53s/9V6NxfNJbsMT2NR1CR/UHZ65l8uVJe35g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzGpNt8bRq5UnFBDymkQ23oIgaHkObp9kDMIr2+cRL75NQbLQs
 /7PPDBlvUKAFykoMCdP8EOxpyKFiuNkehHHK7t0Xwq+aKqCdUPCMU6r5
X-Gm-Gg: AZFdTZdXywOlb+tHhQG88erf12melf6wDHfs6Q8s9svF6cLKPNHTQvtM7B7O+28R84I
 EYw6bZ8p8BIYT+b5xGCdPaT6ld8wsM3jVk/imNWds2FFh6MON+rZ8Ro/kPLsBlUsDt+JgxIZ95v
 L7DSaza8awE9az5UWqDnciFSoH8G6i0myq/SKwJ0Zgf7xDFiTYsk+a/vVRcByYRWo+phrFU5ksb
 jdshJufxHPbNd3iM+f2VdtAd+IF+r8JB3ZpyExvf66dFARR4zIAPvg4Tn6nispWEjOll0iNyivT
 wxwTnTaQE4QKT4KB9c+iBJuLOEXReMJ0x4KSAogj6o1r1XRxJqXVIYsfyJy5FYyKOgUgISujAq2
 8vw8ApxMx1YIfR5apk9f5gNx0RBCbzuDs1eA8/h1SS7CQgawIqp/Zq6jkDTcN4dRN+VFd80Nlgx
 isfuGFY/zP2L41hb9evtyEmCe5hXYLcmi/Ot/Ngr7ouGhyzrYgvDDEQUppNWLr6ArDpQsGDw91a
 hkEhgQoOilTAosMo6A8jOQrmJBhjhTQDhepI47ou55F7/XGQThf2OS/c7g9NTVSgnAyuwbW0tuL
 jB7WK6JaWOb6fA3APRg629UuZQiWPc6SkJJl0GoxNEbHNFHpFMs2xsO4NrwGaAMSGld0Hx8270y
 oLCjdgHZsxD9zCTQx5YkYElCFRWu0jXSR2+WaFZewYA==
X-Received: by 2002:a05:600c:800c:b0:4bd:a0a3:4dac with SMTP id
 5b1f17b1804b1-4bdb2569bb7mr100553235e9.21.1797844539288; 
 Mon, 21 Dec 2026 01:15:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:38 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/09] RK3568 NPU support for the rocket accelerator
 (driver series)
Date: Mon, 21 Dec 2026 10:15:29 +0100
Message-Id: <20261221091538.17135-1-midgy971@gmail.com>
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

v10 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v10 00/05] RK3568 NPU device tree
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
- No functional changes vs v9: the patches are byte-identical to
  v9 05-13 except for the commit-message rewording in 05/09.

Same base as v9 (v7.4; the series also applies cleanly on v7.4 final,
released 2026-12-20).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical code):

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

