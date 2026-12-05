Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D006606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=0KRCl3LX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF60510FB9C;
	Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
X-Greylist: delayed 1363 seconds by postgrey-1.36 at gabe;
 Sat, 05 Dec 2026 15:13:47 UTC
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B53F110E0BE
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:13:47 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=Ubxs3QCk06CjWQ0wPUVYzljx8W5MGPzReteclOU6Jb8=; 
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483625; v=1; x=1797088425;
 b=0KRCl3LXCAgtto8a0DqIKvjNAMWsUbEVTnhxQcx3IgBQPYi7Mg+K4RFJMZZbcrxiFFHUHfIf
 oi8LeJTVqmZIueGGEdaYuZi9rTJ709+VjizMEWwD4/FVuyySLjK0I3r5SsP9B4De4lpvzZ0i+Ma
 tb6odYAOwjrdBfKX5GDjRWpYObY8hOLp6S1J/dTryCyByfb4g4/m+XOULrZpEt8Gmv1GaNT3z4w
 jeBgnpiXtjp3sVYK40v2SGwq+HicBDn2JGTQGya1XxJDeZJ7I+B8ZvbQSOo104iWOOznU8xRGtz
 kqdzO7cGLBlI4JPEZiXZUPDxhtXLZ4x/kCHzvhJ4WQ1LQ==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 9d7478db39c02602;
 Sat, 05 Dec 2026 15:13:45 +0000
X-Mizu-Trace-ID: 9d7478db39c02602
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>, Ronald Claveau <linux-kernel-dev@aliel.fr>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 0/3] drm/meson: add HDMI support for GXLX2
Date: Sun,  6 Dec 2026 00:13:14 +0900
Message-ID: <20261205151317.4017910-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil and Ronald,

Following Neil's rebase request, I ported the July GXLX2 HDMI RFC to
Ronald's v6 HDMI TX PHY series [1]. GXLX2 (S905L3) combines a GXL-like
display pipeline with a directly mapped HDMI controller and TOP block.

Changes since the July RFC [2]:
- Describe the GXLX2 HHI PHY provider alongside the HDMI TX binding.
- Move the PHY rate table and provider matching into the dedicated PHY
  and HHI drivers. Keep the DRM changes focused on controller access.

I built and booted this stack on a FiberHome HG680-LC with a local board
DT. The binding and board DTB checks passed. The HDMI console worked at
1080p60. XFCE worked at 1080p75 and at 2560x1440 at both 59.95 and
74.97 Hz. The latter mode has a 304.250 MHz pixel clock and exercises
the GXLX2-specific 297 MHz PHY table entry. At 1440p59.95 I also heard
both channels over HDMI with 48 kHz, 16-bit ALSA playback. 4K output
remains unverified on this stack.

To reproduce the tested stack, start at linux-next commit
6d582d78fad9d828e575ca0cdcff8ea47a77220b, apply Ronald's v6 [1] and
the independent DW-HDMI regmap range fix [3], then apply this series.

[1] https://lore.kernel.org/all/20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr/
[2] https://lore.kernel.org/all/20260718111527.119231-1-zinan@mieulab.com/
[3] https://lore.kernel.org/all/20260718090710.70534-1-zinan@mieulab.com/

Thanks,
Zinan
