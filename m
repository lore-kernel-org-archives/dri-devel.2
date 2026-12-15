Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A81F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Vfp6kXQP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11B9F10ED19;
	Tue, 15 Dec 2026 15:49:06 +0000 (UTC)
X-Greylist: delayed 603 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 15:49:00 UTC
Received: from mta-65-225.siemens.flowmailer.net
 (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4403F10ED19
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:49:00 +0000 (UTC)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 2026121515385495a86a4259000207e4
 for <dri-devel@lists.freedesktop.org>;
 Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=n9SbmRiFrqK4awSCG96WR/h9Wk1i1YCInzHfz5RGD5w=;
 b=Vfp6kXQPlfU2Omoqx4rR/LzYI6X6kXZ3JMWZsQ1jO8zYUiDmfiDZShanZgcQNxgk31R4/s
 Nee5smgUN7hrvW091rdWrMIixwZX8Y1KUZBV+qUbFxi01/n5LZvHrrRJh660/qGlJKi91PXF
 QXEMgeZZfBfkxWmsfyQDizETb3kqLeeS0lDnHUFTy9amlpQpw+aHtN0OzMmpPWYUA3D0aQgM
 53Os+59buI9xK934CSV5G+bDf61n1IOR0BoqT60NduRCxhqPiVU+E6aNskHwdQpw0IaB3Ted
 t9G6pb9zFXcsxPaaGuc9DZ7iyjAFdRERohpjCBn6Ibis1qnnRs8hPhuA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org,
 victor.liu@nxp.com, miquel.raynal@bootlin.com,
 maudspierings@gocontroll.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 0/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:38 +0100
Message-ID: <20261215153840.352578-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

panel-simple ignores reset-gpios although its bindings accept it. One
in-tree board already describes it (GOcontroll Moduline Display, BOE
AV101HDT-A10); with this series its reset gets driven for the first
time. Two panels we are adding need it as well: the Goworld TFM19048B
[1] and the Techshine TS-P0700031A [2] have a global reset input on the
panel connector (active low), and our boards wire it to a GPIO.

Reset in panel-simple was tried in 2019 [3]. Sam asked which simple
panel needs a reset pin (that one turned out to be on a bridge); Maxime
suggested holding the panel in reset at probe and releasing it on
prepare, like enable-gpios. Patch 2 does that. v2 [4] got no reply.

None of these datasheets gives reset timing, so reset is held a fixed
10 ms after power-up, then released before delay.prepare. I can turn
that into a panel_desc field if preferred. With hardware state readout
[5], the reset GPIO would need the same treatment as the enable GPIO.

[1] https://lore.kernel.org/dri-devel/20261207150206.561354-1-alessandro.zini@siemens.com/
[2] https://lore.kernel.org/dri-devel/20261204151201.515408-1-alessandro.zini@siemens.com/
[3] https://lore.kernel.org/dri-devel/20191213181325.26228-1-miquel.raynal@bootlin.com/
[4] https://lore.kernel.org/dri-devel/20191224142134.22902-1-miquel.raynal@bootlin.com/
[5] https://lore.kernel.org/dri-devel/20261201092651.240295-3-maximpedraza@gmail.com/

Alessandro Zini (2):
  dt-bindings: display: simple: Mention the reset GPIO
  drm/panel: simple: Add optional reset GPIO

 .../bindings/display/panel/panel-simple-dsi.yaml |  2 +-
 .../panel/panel-simple-lvds-dual-ports.yaml      |  2 +-
 .../bindings/display/panel/panel-simple.yaml     |  2 +-
 drivers/gpu/drm/panel/panel-simple.c             | 16 ++++++++++++++++
 4 files changed, 19 insertions(+), 3 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

