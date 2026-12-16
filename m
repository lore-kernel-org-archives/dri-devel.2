Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB042606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wlx9OSnF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30D0511273F;
	Wed, 16 Dec 2026 10:43:02 +0000 (UTC)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com
 [209.85.208.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F140910F565
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:50 +0000 (UTC)
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6b8b20b2538so2051595a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417169; x=1798021969;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
 b=Wlx9OSnFnYqcX5pcG/MftYzF7QHX+jP7xq8JJrnk8/GljRjy/z3zxQIuU80eAKQZsW
 6h07/pZAgKMPaP2boqTeBufPeMj7R1AsX0cgxf10RPX5tDd8881FZXLKnelSm56meTXn
 Bv1n7KEhC3v/tPC52DYHSYqP/q4ZPNcE64XdCJqnjVO5VRMp9lO+Ay1zTdITsyTsN49P
 ki9Bamtbl04Z24DBOFfZIn5NEK3PEAOMFM8nxO0D2zBfFjZIF/des/UOESFKarClxnp4
 P830L37gohEiWSnxWyjMFLfE9uzoYfWK803XiRD6orPaLAcgpJZgLFgK+JiO8ku9Z1jy
 uj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417169; x=1798021969;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/qNWvEM2PeOqUQG/PSBvDf3EJpwUACx9FtG7AKQSsv8=;
 b=k460cjiBbhrsiPphmQU1EtFedJ5hnym5TOZFFXvF94SQRbHqnZXxK4HYAgj5qcTGpt
 ++FrupH5iCNNV0yUkc6nr0XEJyTUdM9uvu7wSA5ALySHKJJQqhIX27DGSECQ0U0GuRd3
 V+bX4qMoP47xPbmBt0zwO0IpcCugjr79icJ0KtPvrHB915O46zzoXhHbdJwfBWqUT90U
 JfjaGQyoXTe5VqCEK6LmHS6ivVY1sTvbRcZ+nYm2amE2257lRfRVkiiHe++ZbosozxnQ
 oFYig1nbFgx/2EUcZgxWVirnwFRU18BcjwvY0ori68d6TnIOH2BcgQTicRd6j+A7LquB
 Kc9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF2xTB0J3nXJofpX9kSMU2uu+oWpXNJAfk3SieekxXhd9k0dFmPd+Z1pMZpX64t2KlKWtk9BiN1Wx0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEaQzhorvq/eyuexQduPgX3btUYEn40J9CM2fA2vd8A20Y2eUg1
 Ds3pWSqEch0OTs+L4eclXJtVNTDoRMkr49Ubv8qiBl1QNRDkoG5wLHXD+Qn4aRbOvgo=
X-Gm-Gg: AZFdTZdQ3VHqBWkZExCEetvA5Gxb5KoBVMBpHalLdEzNouD1FC4Kn2rWUWcv9Wo3zTD
 ryn2mgMAFEDUFaVKnwPtBhps2hGSvxwHc0P+RPX67dPHm0kWycUWlV5kY+Ipj9XO2hAzwWxEwHT
 UM2RdR3fXRYaBkkqzN8n3omP17YbLvbAE2K11px04uV50LQYb4kU4vr6fcbS3/InAdhZEYu638H
 6AV3fbrN8zHrHFj49AryOigS51Q26YslNKWZ7YF8srFhoujOAE7j+zQAFdpWIeSle8M+P97+47V
 i1SQGuE7zxerbInRZgRgwE/KabzRDuCwK4ynl9VJe5hqC4dIWT4SX6Y0r0LTA5vr5SecX5Vjwa9
 ldREFRICVSErqlTq5GyybY5GmuQiQyGM79A8g81KPgwA/JKXKlQlr8TgJAMijFGy24g7nm7E46C
 EWmM9VOVQ81EWXJTM7hIU5NM6uyWTesVno9DXHuVwtfyzIDvg6kSorG06EtlZ5dbvNvnV8wTL8J
 iUE9wXAJ6D0dwbUKb83Ev9Fg4SIxa+4dggsPcsbVuoyEUMqrjbL4qCUgohJd+ELoiyYcIKcd8fQ
 veq85h+tenCRVKTzR6WuD9Yh5uKQ5SH/DK2KBQ==
X-Received: by 2002:a05:6402:3646:b0:6c9:11c2:3baa with SMTP id
 4fb4d7f45d1cf-6c9616da309mr1148114a12.23.1797417167654; 
 Wed, 16 Dec 2026 02:32:47 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:32:46 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, mani@kernel.org, linux-phy@lists.infradead.org,
 jonathan@marek.ca, lumag@kernel.org, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH v3 0/3] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Wed, 16 Dec 2026 13:32:40 +0300
Message-ID: <20261216103243.345527-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 10:42:52 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel showed noise. The downstream
SDMshrike device tree describes both PHYs as v4.0. Switching from the
v4.1 settings to the SM8150 v4.0 settings restored readable output.

I know of no working SC8180X DSI user of the old compatible. The two
in-tree boards, Qualcomm Primus and Lenovo Flex 5G, use eDP and leave
both DSI PHYs disabled. The series does not change driver matching
for old DTBs. A board using DSI needs an updated DTB to get the fix.

Patch 1 documents the SC8180X PHY with an SM8150 fallback. Patch 2
requires the SC8180X compatible in the MDSS binding. Patch 3 updates
both PHYs without enabling them. Can the series go through the
Qualcomm tree after PHY, DT and DRM/MSM review?

On the tablet, the visual comparison used a local board DT on v7.4-rc3
at 1600x2560, 60 Hz. A probe-time PLL warning remained. A separate
boot on linux-qclaptops b46f2b89ca3d confirmed the live DT and active
DRM mode with the board PHY overrides removed. Both runs used
qcom,dsi-phy-7nm-8150 alone for the working case.

In an arm64 QEMU guest running linux-qclaptops b46f2b89ca3d, the MSM
driver selected the same v4.0 configuration for both PHYs with the v3
pair as with the SM8150 compatible alone. This checked matching on
detached device trees, not PHY programming or panel output. The v3
pair has not been booted on the tablet.

An OpenAI coding assistant compared the sources and trial records,
ran the earlier automated follow-up boot, prepared this revision from
the review comments and ran the QEMU test. Host checks covered both
bindings and the Primus, Flex 5G and local gaokun2 DTBs.

Changes in v3:
- Add a PHY binding patch for the SC8180X compatible with an SM8150
  fallback, as suggested by Krzysztof Kozlowski.
- Use that pair in the MDSS examples and DTSI. Drop the deprecated
  alternative and explain the impact on existing DTS users.
- Link to v2 here rather than threading the series under it.

Changes in v2:
- Lead with the PHY revision in the DTS commit message and move the
  tool disclosures below the separators. No diff changes.

v2: https://lore.kernel.org/r/20261215115827.1302369-1-admin@mswin.me
v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

Roman Linev (3):
  dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
  dt-bindings: display/msm: Fix SC8180X DSI PHY selection
  arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml  | 4 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi                        | 6 ++++--
 3 files changed, 14 insertions(+), 5 deletions(-)

base-commit: 457855803966543b2fa0d6407e87df50820ec572
