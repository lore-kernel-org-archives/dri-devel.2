Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94248606A680
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=cKAVeKJv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC65910FBE2;
	Tue,  8 Dec 2026 15:43:54 +0000 (UTC)
X-Greylist: delayed 635 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 15:22:57 UTC
Received: from mta-64-227.siemens.flowmailer.net
 (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD03610EC02
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:22:57 +0000 (UTC)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id
 20261204151219a1187b97a600020709
 for <dri-devel@lists.freedesktop.org>;
 Fri, 04 Dec 2026 16:12:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=1NUjIDjL33b9e2iO8xn8c5XpD1qvIGRvkjFr7Aqf/qs=;
 b=cKAVeKJvP8wk/ghBXQYkV12kjcbApXM6KHglas6AfGEvvmepMQK5Wbeeest/r825fdkkVN
 xwlb+sMh1UzJO1BwaqtptF1IwLblKYGUbHcA/LLq/5oPPC5uaJprTE4mmG7uMPbdxhRWurV0
 HRjACqM8GL82ga1petE8SrZJvLevGRS/4kC392scfe1oJ4GDnW3L4h1fBUlSGATgEUC7uUsO
 dhzzT08ERTM8JqD7WA16gs6U5t5J6g/ccHA60q8YLmAYuUzM8135Xf38vqSRPOU3ZrFIAlcu
 9PKl1lJJxT7Pal04p2ay508+iIBPqna5oRLxpqMSMxWUK01RC5OHTjCg==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Andrej Valek <andrej.v@skyrain.eu>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 0/3] drm/panel: simple: Add Techshine TS-P0700031A panel
Date: Fri,  4 Dec 2026 16:11:58 +0100
Message-ID: <20261204151201.515408-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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

Add Techshine TS-P0700031A panel support into panel-simple driver
along with the required DT bindings documentation, including the
vendor prefix.

Changes in v2:
- Set .size to the active area from the datasheet instead of the module
  outline.
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Subtract the sync pulse from the back porches and keep the pulse
  widths inside the HX8282-A range: the default mode becomes
  1344 x 635 instead of 1345 x 636.
- Link to v1: https://lore.kernel.org/r/20261125101936.103094-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Techshine
  dt-bindings: display: simple: Add Techshine TS-P0700031A panel

Andrej Valek (1):
  drm/panel: simple: Add support for Techshine TS-P0700031A panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

