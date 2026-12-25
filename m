Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4669606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpTLL0Fj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BC6D10E486;
	Fri, 25 Dec 2026 12:27:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A8BF10E320
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 12:26:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6F7F460CA4;
 Fri, 25 Dec 2026 12:26:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798201605;
 b=CLN0Kynzxp7hGF5REd9mPaADfkHitNZf+5a9TiZEpF7a+JzNs0sF88sSSlVo2m4SfZx8
 gB9WEW6J1LiRBD/pF52kkbrJyKY9EbcBMWtyLPFp7VCyxng7+Wi4Sv8WNHeiXo65nmoD7
 pImEQ2RObbiXQOQ1IlljA+tbNObsPVy1tMi2Ec5WlcsukiK7NoSdfVFHqxXk0QamFMAYn
 Nf1H/yS1DKh0BG3dDqYIOOYFRnWO+xGV3zh3o4rZPjoY8Mv+Qa/s3az+QaYgR5y7+q26h
 0o6fX4fK4rTnF+vV/I/N1AJ0KIG1NqzciDyXd9AVzmp7ws9Aq3hj1Hd0iEt+dYSZ2fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798201605;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=LZFw7ZKsQCPHFb1e/CFlx0OSf1Ibs3TML8Q38Lq4NaY=;
 b=g/c7Tv2xuD4HNG+VAEydLzpyxR+mL5y6ILXqu5BowTmIa1RXQB+UNnKDr3tdNhr2tCQj
 tAG7pl0gtwQOHNUgElbkg8HHM8QcYHuPTkxKUCeQLU5o6iu/yCV+cq/TYCakQZyGH3gr6
 JHbxvEHAXnb4Ud7f2Z+3OCGNQ7D6SguNfZUAEEaNjVNEiSvuvVq1aHX60DkYFcnuuTQRP
 3GtLvOl9si/fviYT3JddzqtrRlFwluR4cL+OGATx01VBs0t3OZbUnxDEVDEanzwdT+N/9
 0V+zWplhAQQoIVMd5W0wg2Wf7ckuz2tyuD4cdd7TCB3RUkGdbzgr5kqmAOZphv/CrXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 91DE71F000D9;
 Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798201605;
 bh=LZFw7ZKsQCPHFb1e/CFlx0OSf1Ibs3TML8Q38Lq4NaY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=mpTLL0FjUHn7XG3bJCSiieAk3fYuqfEpZCu595pxbS195sJf1RhjevS+s3E2Dq7We
 KSvo9FEyT/zv+X/zfBdFX6wraK9+sPsrYzr+dVoESLX6eoWAzPN2C0XnXfM3dE2Idd
 TBwAMqJgOVZuo2Lv50UyAMmanHstZsz5l/JrpyV3XRsfvzd3t7IA2id17vlmvlj09u
 HGjPqfDgAemeJxwOE0D+JE4X4JkEQYOAchApTi2j6gs6J1CWvpHsyijQ4qv7OKF2a9
 SLZCkakAhi/VD5UsHNWUa8UA+ZUowiVLCUsm5KooHcNh77CSgzKZWcR/XZneXhmXJ9
 pK4B4jNeYWXww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EB18E5796E;
 Fri, 25 Dec 2026 12:26:43 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH v2 0/4] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable
 display
Date: Fri, 25 Dec 2026 13:26:41 +0100
Message-Id: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CQAxFr0K6tgYKSsYV9zAsxk6BJghkhiCEc
 HdHLuDyveS/v0MQrxLgkezgZdGg4xCBLglwZ4dWUF1koJTuGVGB7RzMRxtFGeyrF3Qapt5umKd
 FyVSaIheGuJ68NLqe5WcdudMwj347j5bsZ/83lwxTvBk2LGRZ2FVudW+r/ZUZ6uM4vlDBxC2/A
 AAA
X-Change-ID: 20261224-gts9wifi-enable-display-3047c27943ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798201602; l=1737;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=5UkHyANnH9u4FyRLHjMIuW+oULHLFXO/pk32i6grwUU=;
 b=YFAHNgnxhWV1Tn24zHdLSxJi7HPK1su5Ks9qr65NAZRByMc8+pVUCNh7E3on4q9qcdh1SGsk1
 HZSpmiXitPrBySmvYIK6jNC7tZbKFs9qj7u0nSTGajRnxQHY/mYr+T/
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This enables the display of the Samsung Galaxy Tab S9 Wi-Fi. The panel
binding and driver are new in 7.5, so patches 1 and 2 are fixes for
drm-misc. Patches 3 and 4 are for the qcom tree. Without patch 1,
dtbs_check warns about the missing vddio-supply in patch 3.

The microphone series changes the lines next to patch 3. If that goes in
first, there is a small conflict and only the dispcc node has to go:
https://lore.kernel.org/r/20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc

The driver and device tree changes are tested on the tablet, including
suspend and resume.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Changes in v2:
- Drop vddio-supply instead of making it optional (Sashiko)
- New patch 2: stop requesting vddio in the panel driver
- New patch 4: enable the panel driver in the arm64 defconfig
- Link to v1: https://lore.kernel.org/r/20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc

---
Nizat Mikayilli (4):
      dt-bindings: display: panel: anapass,ana38407: Drop vddio-supply
      drm/panel: anapass-ana38407: Drop vddio supply
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable display
      arm64: defconfig: Enable Anapass ANA38407 panel driver

 .../bindings/display/panel/anapass,ana38407.yaml   |  5 --
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 68 ++++++++++++++++++++--
 arch/arm64/configs/defconfig                       |  1 +
 drivers/gpu/drm/panel/panel-anapass-ana38407.c     | 25 ++++----
 4 files changed, 75 insertions(+), 24 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-gts9wifi-enable-display-3047c27943ec

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


