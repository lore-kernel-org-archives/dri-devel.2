Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C59606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=HKr7PA2K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BCF710E3E4;
	Tue,  8 Dec 2026 07:54:17 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B13910E13B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
 Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hkJGFBJHoDbxvkYHZ+UkRZURoLf7RTHjT4OFBns+y78=; b=HKr7PA2KibThkNJ7SBycAzsQ8m
 cdq+1sttp/6MlDlM22UPIy5Fo9FeRKFzXQKEo8lO1wpFMuVoy0kW5W+QTmXRH4qWkHQQm03casNsC
 OLA+Oft6xg9HjrwhEgIu4zlW7KFMtgztIs0XSd4UyXjnrOoRaXxJtpfPMYmHDo1P6Pzd285aVCfI6
 gu964XvdHDdMlzhyDAe5S6Vu1041SAthBuHUdKAuZDy51IQYDZWEM9DFexman1/ZpijpPeDtXEQ9j
 Cv+nYaDH/WZGkISW0naNs8CmIgP64s3+yd0g7bXchn5BtQGVbPz6ObUZH8H4CLqRLkOyyH3pgdqQc
 LiC2zZ2g==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664
 helo=and-HP-Z4..)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xaq1X-0000000GtRY-1HQK; Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, kernel@pengutronix.de,
 Fabio Estevam <festevam@gmail.com>,
 Nathan Morrisson <nmorrisson@phytec.com>, Yannic Moog <y.moog@phytec.de>,
 Yashwanth Varakala <y.varakala@phytec.de>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 upstream@lists.phytec.de, Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 0/3] drm/panel: simple: Use datasheet timings for POWERTIP
 PH128800T006-ZHC01
Date: Tue,  8 Dec 2026 08:53:38 +0100
Message-Id: <20261208075341.1718159-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel-simple mode of the POWERTIP PH128800T006-ZHC01 (66.5 MHz,
1368x824 total) is below the minimum values of the panel datasheet.
Patch 1 switches it to the datasheet timings (72.4 MHz typical).

The i.MX8MP overlays pin VIDEO_PLL1 to 7 times the old pixel clock, so
patch 2 sets it to 7 x 72.4 MHz. Patch 3 fixes display glitches of this
panel on the phyBOARD-Polis, the same way as for the ETML1010G3DRA.

Patches 2 and 3 depend on patch 1.

Tested on phyBOARD-Polis i.MX8MM, phyBOARD-Pollux i.MX8MP (both
overlays) and phyBOARD-Izar AM68. The Libra RDK FPSC i.MX8MP overlay
is not tested; it gets the same VIDEO_PLL1 rate as its ETML1010G3DRA
overlay already uses.

Andrej Picej (3):
  drm/panel: simple: Use datasheet timings for POWERTIP
    PH128800T006-ZHC01
  arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel
  arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display
    glitches

 ...phyboard-polis-peb-av-10-ph128800t006.dtso | 38 +++++++++++++++++++
 ...ibra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso |  8 ++--
 ...hyboard-pollux-peb-av-10-ph128800t006.dtso |  8 ++--
 .../imx8mp-phyboard-pollux-ph128800t006.dtso  |  6 +--
 drivers/gpu/drm/panel/panel-simple.c          | 27 ++++++-------
 5 files changed, 63 insertions(+), 24 deletions(-)


base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
-- 
2.34.1

