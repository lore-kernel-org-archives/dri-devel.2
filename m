Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EE6606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pBi+jNAu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFAE310F88F;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B54F010EB93;
 Sun, 13 Dec 2026 23:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W/
 Mwivggm4qipgPW/byPcMgU1GeKVixScuO3VAY5OfY=; b=pBi+jNAuEivdIYOXKa
 aND0+YA1DjnL/bpt9RbNgqUGhxvPss6qmr5CDDxY5CPu6Qr/z1jWPo6exhuMpY1P
 bScK9RkmFBg27BXhRYK7zc1eADvkEONPCgl7O2KtXnhyv+/Mi4RrcBxUXc1c54kk
 D9pC5zCghY6DdTJf/rfFed8oo=
Received: from localhost (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgCXDkJMKB9rSfcvLw--.49229S2;
 Mon, 14 Dec 2026 07:20:45 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
 konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yong Zhang <zy349931@163.com>
Subject: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 07:20:41 +0800
Message-ID: <20261213232043.9933-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgCXDkJMKB9rSfcvLw--.49229S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWxCw1rtw4DJF48XFW7XFb_yoW8WF4Upr
 W3ZFyayrs2kryaqw17Wr4vkwn5Z3WrJFWrCF1kJa4kA3Z8Xa48tF15J3Z2gFyDJF93Xw4Y
 vFs3Xw1kGF4vvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zij-e5UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q2-xGsfKE0RJAAA37
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
PLLs at runtime instead of through assigned-clock-parents, which are
applied at probe time while the PLLs are not running.

Patch 1 moves the reparenting into the DSI driver, after the PHY has been
enabled.  The link clocks are not enabled yet at that point, so the
driver prepares the PLLs around the mux update and the rate changes and
drops the reference afterwards; the link clock enable takes its own
reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
PHY PLL clocks.

The clocks are fetched optionally, so platforms that still assign the
parents in DT are not affected.  The new DT requires a kernel with the
runtime reparenting; the DTB and the kernel are shipped together.

The dsi-controller binding update that allows the additional clocks was
posted separately.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Yong Zhang (2):
  drm/msm/dsi: reparent the DISPCC link clocks at runtime
  arm64: dts: qcom: reparent the DSI link clocks at runtime

 arch/arm64/boot/dts/qcom/sar2130p.dtsi        |  32 +++--
 arch/arm64/boot/dts/qcom/sm8550.dtsi          |  32 +++--
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts |  15 +-
 arch/arm64/boot/dts/qcom/sm8650.dtsi          |  32 +++--
 drivers/gpu/drm/msm/dsi/dsi.h                 |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c             |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 134 ++++++++++++------
 7 files changed, 163 insertions(+), 85 deletions(-)

-- 
2.56.1

