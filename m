Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9053E606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Btw07vZW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0572510EC30;
	Fri,  4 Dec 2026 17:15:22 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 838E910EC16
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:15:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 26508C026D8;
 Fri,  4 Dec 2026 17:15:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 317BB603C4;
 Fri,  4 Dec 2026 17:15:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6517A11EA08A6; Fri, 04 Dec 2026 18:15:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796404507; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=t+3Cnmtqq6Z4CNfNspLYtuW+KuL5s85ziEp/zpdzQDY=;
 b=Btw07vZWdwhsJnIU96n/U6n+2zZHKveF/rYHmTN54B4ZlzWylOQa3czGw1mro16aRt688+
 0yTiZh8+K7ZaVmPJ6dM+j0VdghOp283jbUXLt6ab1SYXZWBxqWurw71znDv/3UXMgEpdLB
 Q+d1fejMdPL8GmN7k7MKHMnaiN7zeiivRcQt5IpkVbqQP/2oCi50uZBlT2ydZI5L4MAFyT
 2KS88YvcDOfk/JHKqfGs0IeebgAd8JLP5poQAfWNQgm61ZSBbQdE9zRUNZygtssWZSW6En
 5xy2c1bjWDFuIS5B1+PTASHq46MSXKnybXFQqCvL1t9hiOqFMyPpIQP5xWvLNA==
From: Kory Maincent <kory.maincent@bootlin.com>
Subject: [PATCH v3 0/3] Add support for Saef SFTO340XC panel.
Date: Fri, 04 Dec 2026 18:14:53 +0100
Message-Id: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAA31EmsC/23N0QrCIBTG8VcZXmfomW6zq94jInRqE2qGmizG3
 j23bgq6/H9wfmdG0QRnIjpUMwomu+j8WKLeVagf5Hg12OnSCAhwQkFga2R6BnOJNvmakanHGhR
 wyRVvWYfK3SMY66bNPJ1LDy4mH17bi0zX9aMx0v3RMsUE25rUmiohhWiOyvt0c+O+93e0ehm+D
 GD/DFgN22rZUAHawq+xLMsbLrWKM/gAAAA=
X-Change-ID: 20250129-feature_sfto340xc-d2b25a5b5748
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for Saef Technology Limited SFTO340XC LCD panel.
Add alongside the number of lanes configuration in the ili9881c driver
as the board on my desc use the panel with only two lanes.

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
Changes in v3:
- Remove the patch trying to fix panel-common binding as it was not the
  right fix.
- Read the number of lanes from the data-lanes property of the remote
- Link to v2: https://lore.kernel.org/r/20250424-feature_sfto340xc-v2-0-ff7da6192df2@bootlin.com

Changes in v2:
- Add new patch trying to fix panel-common binding.
- Read the data-lanes parameter from the port endpoint and use
  drm_of_get_data_lanes_count instead of of_property_read_u32.
- Link to v1: https://lore.kernel.org/r/20250408-feature_sfto340xc-v1-0-f303d1b9a996@bootlin.com

To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: luca.ceresoli@bootlin.com
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Kory Maincent (3):
      dt-bindings: ili9881c: Add Saef SFTO340XC support
      drm/panel: ilitek-ili9881c: Add support for two-lane configuration
      drm/panel: ilitek-ili9881c: Add Saef SFTO340XC LCD panel

 .../bindings/display/panel/ilitek,ili9881c.yaml    |   1 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 261 ++++++++++++++++++++-
 2 files changed, 258 insertions(+), 4 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20250129-feature_sfto340xc-d2b25a5b5748

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

