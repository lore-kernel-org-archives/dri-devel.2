Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFA7606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqwebRY0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 668A510E2D1;
	Thu, 24 Dec 2026 07:36:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9050B10E2D1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:36:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C117605F4;
 Thu, 24 Dec 2026 07:36:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798097786;
 b=SfZLeD4nBEuPWWfCJbDj6BnDzhApVwD+bA+eBBdhKMeauyPecWpDXBkU8fVzsUjaQrY1
 weSQwq2p2/MDNJ4jZpPIT/yORsfKsDvuDuoGbSSfIz50aV4z+xLB1P/9NBCsND0dCaxIL
 YSSSDt+dBITZDVBMnJXlc0Wr33Dht9Q23kYeQPGmZoKisI9AqWJRcLfixCdtPTvCgFyEE
 Cxvbaqa9Z7/T9qpBwpSP6ovezBpG5k42dsLUr/yTuX6dweuvZVo81oBdQ1X++K3KCE2pv
 rf3AY/Jywu+WKCTx17dpNPU4WNcs7MgcTw7Op7EZtumTKu5kvTLZ1sbo0aHv1fbVlLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798097786;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=RcSW5Cr2+b31DSaoZXGhRvvbwhERyW3ePudlR3BxmQI=;
 b=raRQIUfqmLzPolx+RmqdDwL7vE1Je4yfU+wFDw5l0bokmWyg/qw6fNpgqTr5AA2l0QO0
 FPwOADW3adghNtC69A0db/5F3pYPxI6T2R7V+S2E6dNx1rHc8u3gzZx8YfU8ARs4+YbbW
 6LMCgZRZTYn4dkPKk1zXLwDWwuxeKo3x1RzmfbSd1gDg6bb8pEML+HZ6O04uNwZiFgklE
 IRRMFOeqQe0nKa5Q/Br7XrHwzXcVILyDB3jLrtTs3AvbxaIjqCvVjb31+JjaIU02ALXAp
 7py+VMubg+Cbz54X3cQjl9fq/dGriZmpu7dVTAEldD37MuLjOriGmAcCPXEma6sOgUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D37AD1F000D9;
 Thu, 24 Dec 2026 07:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798097786;
 bh=RcSW5Cr2+b31DSaoZXGhRvvbwhERyW3ePudlR3BxmQI=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=KqwebRY0qoMjht5SmcU/hxje/pjwqCxJbQJNjUP4wIgnpcFjMkwn6/mioDno0LzcD
 u+Ybot79d/P4GoGm20sZsDo21S8XYG5pXOVlZRwKL96vxJ75wTnev5Mqi85e3myCty
 ZkfPPmY/nRXlcE32sDWtgRdSfZGNf02GlEYSWZuu/xKtREOcJLu83W1Sw+XDChaHWq
 JplRMPv/Do59EsWuIa5mpEe872azSTM4uPTDQ0nY04RDwlKmCMux15GMHGGL0wiTjT
 V0D0VyYYmjiTHtbyJUe7bYk6s9635FvnlOpzKIxImPF2Td6E1gfsgYFQFNbaV9H2SA
 b6YUTo2ROz44Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2DE5E573DA;
 Thu, 24 Dec 2026 07:36:25 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
Date: Thu, 24 Dec 2026 01:36:16 -0600
Message-Id: <20261224-ch13726a-drop-120-v2-0-1dc3e4863b8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2ZMO1gUVt7DsKj9oZMIJa1pN
 IS7GzmA27f43gbFZ/YFBrFB9pULpwUGQY0AG80yeWQHgwCS1CmSPdqo2gt1Bl1OKyqSGLRq5fX
 8sOQ0NALW7AO/D/M+NgIil1fKn2NR1a/+06pCib3Wxsjggg/6Ns2GnyebZhj3ff8C1KSpm7IAA
 AA=
X-Change-ID: 20261209-ch13726a-drop-120-f513084bc2d5
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Teguh Sobirin <teguh@sobir.in>
Cc: dri-devel@lists.freedesktop.org, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097784; l=1133;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=ZVYZE1cUF33nquppCti+VQXIpB+y4yavXeMtHVcw5yM=;
 b=RcuJpskCuqL7syBXo0o3yICPEKVPpra8uYdL2Sj1p3q2rtp/G9KfdixKs8mobk7MoK8pllBdm
 Lr5yNbD/HvyD2N74jsbC8IY4a4XPGCMoa/KnktAloBZH4NVFlbPtJBb
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial submission of the driver included a 120 hz mode as the mode
worked enough to push pixels at 120 frames per second. However, the
colors were off. The expectation was that color correction would be
needed in userspace to offset this. However over time, no solution has
been found to make this work. Hence, drop the mode. At the same time,
switch to the preferred cmd mode as video mode was only used to support
120 hz.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
Changes in v2:
- Add fixes tag to patch 1
- Enable TE signal in patch 2 as suggested by sashiko
- Link to v1: https://lore.kernel.org/r/20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com

---
Aaron Kling (2):
      drm/panel: chipwealth-ch13726a: Drop 120hz mode
      drm/panel: chipwealth-ch13726a: Switch to command mode

 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261209-ch13726a-drop-120-f513084bc2d5

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


