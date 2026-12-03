Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8638A606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=bMDasuj3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16243112D40;
	Fri,  4 Dec 2026 08:00:05 +0000 (UTC)
X-Greylist: delayed 602 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 21:15:59 UTC
Received: from mta-64-226.siemens.flowmailer.net
 (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C33AB10E640
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:15:59 +0000 (UTC)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 2026120321055434b2876d0800020798
 for <dri-devel@lists.freedesktop.org>;
 Thu, 03 Dec 2026 22:05:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=DqLbQzAvVuteMiqVobAEopeWOgZSBJ7spU2cqi4sHNA=;
 b=bMDasuj3SyMzJH46z8hUzsHX1dOvuWA8lUQ8qz8cKxhPtTTH17vua4ea51rIBAzrb78MuN
 MwbS8WqOs6jyj73gn1WM1HMAOdZuNUcVR1ujoHymRInoZW+zOm7elYK4KU0VAH8Ek2UpAsEb
 RFxG8IyJH9OcnRhsx31YKDugk2s9QXLEu+15XSs/qb87jA8IjjJNdCODyYFgDjqSo8rXx9+9
 GCK9+0XsEDj8r4UYCZ1t7KLEdpOuHeyDtn1+jsXDktbLT2PonZoMLryz5lWHyPMP5Sc1WT6a
 7YALDZMMtBuUGgbR/CHnhxroqMQQXmVXgrJ+k22u1N3Pq+TUuyKKMFMA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 0/3] drm/panel: simple: Add Goworld ILI6150H6 panel
Date: Thu,  3 Dec 2026 22:05:42 +0100
Message-ID: <20261203210545.668975-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:45 +0000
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

Add Goworld ILI6150H6 panel support into panel-simple driver along with
the required DT bindings documentation, including the vendor prefix.

Changes in v2:
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Limit hsync_len max to 140 clocks, as in the datasheet.
- Link to v1: https://lore.kernel.org/r/20261125102700.126248-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Goworld
  dt-bindings: display: simple: Add Goworld ILI6150H6 panel

Wang Yang (1):
  drm/panel: simple: Add support for Goworld ILI6150H6 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
-- 
2.56.1

