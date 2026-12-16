Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FACF60A5BDD
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT9HsYN0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 215151124C1;
	Wed, 16 Dec 2026 08:11:53 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2570D891D7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:47 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso998924f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
 b=AT9HsYN0Wf9gsQ1m/zOgRQKMNwQfAKUTks/y1X3tNKIjGawDUkrTS5BIMiCZ3KR/1E
 uNRPURXiHePf4xRNScHwN//TTVEdgONc2C2TqAIv48qM5sa+wdWHcjtd0pBRlT1/Im8K
 Jju5YJk+S0x2/24QiqBFx81/WapRvDxC+/J0BxZw8EtLecnuxu4TBAV/zym+RV0HYJXl
 XnLayBukyLiKixRAV82ZKUGOaPkaH/prFuBjOGnZFlDUCx7u3PLGAOgJnNl5lLxg/oAk
 zNxDDgKatwa4bs2bNWJ/KuKF9Xs1eRO1VJ4zIbN6t5/nz1QZk1JUmr2T/NUDrmHGssAR
 DVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408705; x=1798013505;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
 b=sdL2Bvj/j9WnKrC3p35v1B7hI9QEgfiw16fE970vqT05MiB3wKoelxT3xhYQqNjITa
 tx60llrQ6+wp/1TNd5IubwnhiWc7QRTxSHDaMKQGE/NKOBrupAqAFHAaThSmTJxm/7VD
 5SC8C4FvmmtbaqO8wjG3pXawhOJqdY0Fw4XGnFc1HNW6NY6vBkNoPtJ9IsByApp5+TSO
 K2HGfk2OjPMs38nMc8+qj5gKsWWWt84RVQ/HE6T2ynm4y+Tk+rPg17TfDhKMKI+XoqEk
 hfaUsKqk8J4KCV1P3JYF+6Z58eC3csx4eSgc0daHzXRQ37OvaSvf6LUL8iCXBGlhpOz9
 nfmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHYE+XZrqlp5zlLtRXl6puGgTGyGX6rpepUhBlfOZaqJfLRxOS401PgxFj/sSpZch0/AIIluPYxBis=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9dqKDrCE/L2915DGK3puYY7TJLklIPah3xzoC+47HSobqpOyr
 O1zZufLSEtA0N02Md8LcqVkabNsta+mKX3bJW5tCOcIRLpbeMb0uNuas
X-Gm-Gg: AZFdTZf/9UKcrugsTdxIFBwDpQj7R7khE4gddg25+7B3nmTZ+5PYniuAAlkzXXtJpod
 ZFCc0ryItdQiTkn2LhSA3ULMF21UlMC06XTOo1gdd4y9MFsWy+hhZr1owcdqhNvrKIGKnAIT3UE
 dhERcmKb78WonS0+2y7FSN3wozVs92ZPhXfrn2lgWhNCJZBvewLrxPuPCiaBMTnlupzck0zwzMH
 yl9/umsOF5IpfYj1LhHpET5jovHBolKdmXxD9I91rW2Vwf3XRDMBgKRdFfSV9oOgtHCs0qAdt/b
 p//BIukGfD3qZtx93ktuvgmVbQGqOHlNhSLq5Rli4UTVgv0Y3XohuNVAXpfEGtJT/WmXd8HjiRI
 XBqp6jnR22v35DwY77uu++T3mUdcVtSH2CsH+Ohz8zsTBjCgQ34T2mKoBXl9zxLtVhgoZbZgpIX
 OB7Ndaz3j98vH9JGXrKzce15hVr+Hd+/ttEnL++HFw1Un0rDLcv4p+oF0juzb5LSNi9NU/fG8b7
 kIols5UOF0pqzC6jKsyChnpNPZkqTHEQ2QqhXNPzJo4QdtWEZhxU0Q612qBfYlWiiZqww5yHIxq
 yNCKd1SRkvf77CIC1vJ4tN8+U30uPkoBFW4y6wy7VwzPmc+Cr405Vs3On3RFF/OqCNHIYqwHg/o
 fs1G67SvJNEaZLsLjC4Zn
X-Received: by 2002:a05:6000:1788:b0:498:7be6:8d69 with SMTP id
 ffacd0b85a97d-4ea596e8c28mr3600814f8f.6.1797408705513; 
 Wed, 16 Dec 2026 00:11:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:30 +0100
Message-Id: <20261216081143.2332759-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
