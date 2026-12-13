Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D0606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKI6QLXo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79F7210F87E;
	Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E5F810E72C;
 Sun, 13 Dec 2026 22:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sr
 C0SHKPvEZNZzQ7w0BOdsc+ZOEwb3G4FupJSDQeb/c=; b=mKI6QLXoELpd1KGmFm
 Vydoe6rX0Pucum7G5m9iW99JG9+lqJSAuykNMze7K488q+KgBv9HobSqg6lSxdy8
 kDFbYkQnNmXl51vAcF4C1NMd21Xv6780Nf7bOV6WCE49NMG/8j6P+6q92es3oj8g
 49vyi2hS6XFLvPacvAfTqlNQY=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3v9X8HR9rE49_Pg--.65338S2; 
 Mon, 14 Dec 2026 06:36:45 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
 konradybcio@kernel.org, sboyd@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, abelvesa@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 0/3] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 06:36:40 +0800
Message-ID: <20261213223643.15250-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v9X8HR9rE49_Pg--.65338S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWxCFWDuFWxur1DWrW7Jwb_yoW8Wr48pa
 y3ua43trs2kFyagr17uF4qyw1rC3WrJFW3KFnrJa48J3Z8Ja48JryfGas7KFyDJFyfXayj
 vF4Iq3s7GFs2vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEiiS9UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6R0pLmsfHf3t5wAA3t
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
PLLs at runtime instead of through assigned-clock-parents, which cannot
work because the mux update needs the PLLs running.

Patch 1 moves the reparenting into the DSI driver, after the PHY has been
enabled.  Patch 2 drops assigned-clock-parents from the DTS and passes the
clocks to the DSI hosts; a bonded slave takes the master PHY PLL clocks.
Patch 3 marks the RCGs with CLK_OPS_PARENT_ENABLE and CLK_IGNORE_UNUSED so
the clock framework enables the parents around the mux update and the rate
changes, and leaves them alone at late_init.

The three patches have to go together: the driver cannot reparent without
the platform flags, and the flags would reparent at probe time without the
DTS change.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Yong Zhang (3):
  drm/msm/dsi: reparent the DISPCC link clocks at runtime
  arm64: dts: qcom: reparent the DSI link clocks at runtime
  clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents

 arch/arm64/boot/dts/qcom/sar2130p.dtsi        |  32 +++---
 arch/arm64/boot/dts/qcom/sm8550.dtsi          |  32 +++---
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts |  15 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi          |  32 +++---
 drivers/clk/qcom/dispcc-sm8550.c              |  12 ++-
 drivers/gpu/drm/msm/dsi/dsi.h                 |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c             |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 101 +++++++++++-------
 8 files changed, 144 insertions(+), 83 deletions(-)

-- 
2.56.1

