Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6415606A693
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etrhdhlr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3651D10ECD2;
	Wed, 16 Dec 2026 15:48:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94BAF10ECD2;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C7FA40C4C;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797436125;
 b=NDX1WggrWTiGxv43/TL+KYZ5CwvNF7IRjJbj0s0wiYURl+657gbz6jfblEW+Hs8Bxmk2
 WL/4CHVsvaGsswjMLz+YOUIvYHXuUiNJlqW23kbqPNhAbaOSS9xug/hBmqEvH7HKGBZxz
 xh7hhAgx8xn6Ze0ZHkbZdHTfwNUpCkFnyubfnBQQuXVnBS0vbxEIEwlVLKcY5ME6uSfiw
 d6HM6WhIluqz07uT5f2QJBYP4AkNjrhycPwYI9espuqbJquTyvuYbmh7+waBs+dgEz2Yy
 zx87uPq0VYd8+tXP4+Pap0ToEBag/IQMrNDvgIzDQbOoHIOL/R/awTUtKfgcIbhutqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797436125;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=LqQVrlS8ZTCGg3kSfkEqo7qj+syO2ejGjBw8DZDtKT4=;
 b=Zj0nx9+KHz8fy+X9Hb8HqbmDcuY9g08RPKoiZrTWqsvp3iWlc0loJUvmc28w2cKiKJhX
 0PjuKCyv48lihg/4e5vx1uHbUkgvaiCAaw0hwl6OHiiiNpQ6u7w4CrjkldAp4sbQXTX3+
 aohCh8Vem5veUZwjndQvmShf/1OvWMAV+tErkxJSsfslqcsADtMfH1rDg8hYoYdyD/4RP
 Kaf4kuvKStRSqAUhCSN3B9qDDfkOmYf+9MTloJgFEo7eqie/XoYinf1zmD3oSuaGYVI0+
 zER1CYIqPf9CNbVos12t/wuc546rULLx9GhvFXKSqs9UvWikrvPp+Ef9fcPv+0s3iAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 734421F00936;
 Wed, 16 Dec 2026 15:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436125;
 bh=LqQVrlS8ZTCGg3kSfkEqo7qj+syO2ejGjBw8DZDtKT4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=etrhdhlr0Xf2GYx+MdnUaujhWQ1LdWxMuPWVRMSJbh59pi40z1uWJa2r+XZWIAHt4
 kPEYm5BuSpL9oZ1Q4W9SJftsXLk0J1H2peL4saYvZ4o3xzsE9mAq1nr3+9zDT2Q5hS
 m4ssp4bkjulub4ycJxG5QzHrETz03RcQ4UDt6MsAPSSpG5kkx8vCWjMP3p2bJr8g1J
 0LbTvwJuHDQEgmJddY2ejCLa24rWYuUG7RZ69Lin8pPpT9W7GpyYtvnoitdWIHnwX7
 Vq+lfuIQAJxFQOLYBhrd/gifvGE/rRt4ZY6sSG0ppRHAru9pdc+x2SCzQUl9giYa2t
 f5ksgESEaYsLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DFE84547A3;
 Wed, 16 Dec 2026 15:48:43 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Subject: [PATCH v5 0/5] drm/msm/adreno: Add Adreno 620
Date: Wed, 16 Dec 2026 21:18:40 +0530
Message-Id: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQ6CMBCF4auYrq1pp3QAV97DuCjMIHUBplWiM
 dzdVhdKYly+ZL5/HiJy8BzFdvUQgScf/TikYdcr0fZuOLL0lLYABaiVRuko8DBKh6Bk55ixrht
 TQSeSOAfu/O1V2x/eO16bE7eXnMgXvY+XMdxf7yad736XJy2VLFzJhKAVlbRrggub6EXuTvAlw
 SwlJKkJbdGazgLZpTR/pEkSSJNFZMvaLGXxLculLJJslKotK6jaEj9ynucnKrzahGQBAAA=
X-Change-ID: 20261016-adreno-a620-faee699b382f
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ishu Brar <patches@brar.si>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=7459;
 i=patches@brar.si; h=from:subject:message-id;
 bh=yj9H6DuWH6yWctSQgJFbzjRY4UUTVXwWbfVOj92mYZs=;
 b=ST7lih5goj9QOIxPn1zdzu2YX1IfeZgYxevcLJn1x3LjDjotUx89GZJUzUC1rkpQFj5sRpK9p
 en3ugQ3HHX3Ckm1py/XVM3RPHHwAgvTyegv37L+wUj+VLxi/W5p2jap
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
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
Reply-To: patches@brar.si
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds the Adreno 620 GPU found in the Qualcomm SM7250 (Snapdragon
765/765G/768G) to the msm driver. It is an A650 derivative using the a650
SQE/GMU firmware and a620_zap.mbn. On top of the catalog entry it needs
one A620 specific GMU change: the A620 has no PDC setup from AOP, so the
PDC sequencer is programmed from the driver (xo/mx/cx addresses from
cmd-db). Without it the RSC never acks the second power-up and the device
hangs.

The SM7250 SMMU, interconnect, GPU clock controller and UBWC support
this series needs is merged now, so there are no open dependencies.
The SoC devicetree nodes are not part of this series; they will be sent
separately once the SoC dtsi is accepted.

Tested on a OnePlus Nord with next-20261215: the GPU, GMU and Vulkan
work (vkcube, 8000 frames).

Patch 2 is new: it reads the PDC resource addresses from cmd-db for
every GPU that programs its own PDC (A618, A619, A630, A640 family)
instead of the hardcoded values. I could only test it on A620; a
Tested-by on one of those would be welcome.

With 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote") the A620
is slower when its clock is pinned; that is not caused by this series.

---
Changes in v5:
- Patch 1: also document qcom,adreno-620.1 (v2 silicon).
- New patch 2, split out of the A620 PDC patch (Sreeshankar): read
  the xo, mx and cx resource addresses from cmd-db for all GPUs instead
  of hardcoding them per platform (Konrad Dybcio). The PDC is not
  programmed (an error is printed) if cmd-db lacks any of the three, as
  it cannot be set up without them. Defer the GMU bind until cmd-db is
  ready.
- Patch 3: only the A620 part is left: program the PDC on A620 and the
  VRM command when cmd-db has vrm.soc, as downstream only writes that
  command there.
- Patch 4: fix the commit message, the shared BCM list came from the
  A623 entry, not the A690 one (Konrad Dybcio).
- Patch 5: add Konrad Dybcio's Reviewed-by. Add chip id 0x06020001
  (A620 v2).
- Drop the GMU protect range patch, it is applied (48fd2742c93b).
- Rebase on msm-next, the dependencies are merged.
- Link to v4: https://patch.msgid.link/20261027-adreno-a620-v4-0-b0095e028c76@brar.si

Changes in v4:
- Patch 1: add Krzysztof Kozlowski's Reviewed-by from v1, which was
  missing in v3 (noticed by Rob Herring). The patch itself is unchanged.
- Patch 2: no code change. I compared the PDC commands with the downstream
  kgsl driver of the platform: for A620 it writes the same mx, cx and xo
  commands and, when cmd-db has the vrm.soc resource, the VRM command at
  vrm.soc + 4, in both TCS1 and TCS3, all with msgid 0x10108 (Konrad
  Dybcio). The VRM commands are only written when cmd-db has vrm.soc, as
  downstream does. The entry is there on the OnePlus Nord (vrm.soc at
  0x43400), so they are written on that phone.
- New patch 5: protect the GMU registers in 0x1c800-0x1e7ff (Konrad
  Dybcio). The downstream kgsl protect table of the OnePlus Nord has no
  entry for this range, so the patch relies on the register list in its
  message.
- Testing: patch 5 was tested on the OnePlus Nord (a 7.3 based tree with
  the line added, not msm-next): vkcube ran 900 frames in a Wayland
  session across GPU frequency changes, with no protect, fault or GMU
  errors in the kernel log. I did not test a write into the range being
  rejected, and A650 and the other users of the table (A621, A623, A702,
  A704) are not tested.
- Updated the interconnect link [2] to v3 and added the graphics clock
  controller series [3] and the UBWC configuration [4] as dependencies.
- Link to v3: https://patch.msgid.link/20261023-adreno-a620-v3-0-2d1d566e5e13@brar.si

Changes in v3:
- Dropped the bandwidth table patch: the GMU table is generated from the
  BCM list in the catalog entry, which needs bandwidth levels in the OPP
  table, provided by the interconnect series [2] (Konrad Dybcio).
- Moved adreno_is_a620() to the PDC patch, its only user.
- New patch: factor the common BCM list out of the A690 entry into a
  shared array; the A620 entry refers to it (Konrad Dybcio).
- Reworded the catalog patch message accordingly.
- Testing: the generated-table path is the one tested for v2 on the
  OnePlus Nord, unchanged here; the shared BCM list refactor was build
  tested.
- Link to v2: https://patch.msgid.link/20261023-adreno-a620-v2-0-1d654c3f52d5@brar.si

Changes in v2:
- Patch 3: also program the VRM command (vrm.soc + 4) in TCS1 and TCS3
  when cmd-db has it, as the downstream driver does (Konrad Dybcio).
- Patch 4: GMU clock gating mode is 0x00020202 as downstream (was
  0x00020200); add the SH0/MC0/ACV BCM list for the generic bandwidth
  table. The bus widths are the ones the other A6xx/A7xx parts use.
- Patch 2 is kept for now: the generic table is only used when the OPP
  table has bandwidth levels, which needs the SM7250 interconnect driver
  and DT that are not upstream yet. Without it the A620 would fall back to
  the A630 table.
- Testing: v2 was re-tested on the OnePlus Nord (these changes on top of
  my 7.3-rc7 port tree, not on msm-next), with the interconnect path and
  OPP bandwidth levels in the GPU node. Vulkan workloads ran across GPU
  power cycles and all four GPU frequencies; each frequency selected its
  own bandwidth level, the generated BCM votes scale linearly with the OPP
  bandwidth and the GMU accepted the table. I could not read back the
  resulting DDR frequency.
- Protect map (patch 4 follow-up suggested by Konrad Dybcio): not included
  yet, waiting for the downstream reference of the 0x1c800 range.
- Link to v1: https://patch.msgid.link/20261016-adreno-a620-v1-0-4a7ed6210d7d@brar.si

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Ishu Brar (5):
      dt-bindings: display: msm: Document Adreno 620 and its GMU
      drm/msm/a6xx: Read the PDC resource addresses from cmd-db
      drm/msm/a6xx: Program the PDC sequencer on Adreno 620
      drm/msm/a6xx: Factor out the common BCM list
      drm/msm/adreno: Add Adreno 620

 .../devicetree/bindings/display/msm/gmu.yaml       |  2 +
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 +
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c          | 48 +++++++++++++++++-----
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              | 48 ++++++++++++++++------
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  5 +++
 5 files changed, 82 insertions(+), 23 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261016-adreno-a620-faee699b382f

Best regards,
--  
Ishu Brar <patches@brar.si>


