Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F67606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CJwd2keW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EE12112D21;
	Fri,  4 Dec 2026 07:59:49 +0000 (UTC)
X-Greylist: delayed 602 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 21:16:00 UTC
Received: from mta-65-225.siemens.flowmailer.net
 (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D7EC10EB6A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:16:00 +0000 (UTC)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 20261203210556326fad4a610002073e
 for <dri-devel@lists.freedesktop.org>;
 Thu, 03 Dec 2026 22:05:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=+1eDKjoOcrtWwLGX9PBuZf4Wp7y6OLqWwRZOf/G6PLA=;
 b=CJwd2keWea35XqB/jf00Md/Rqv49AKjeB0tXSAdF0TivF6OQ3a1CzWi15T2hgKHO6+e8ws
 TMmn9rVG7trGkZSipZYvn/Ye9AEfNq1V904H9O2YTnBuqci6IcYa4OQ6SKgNP4FyGt8/mkAL
 +oJHKU9/Y8fts0uT3EHkFx+I0wmBQlydk7x0VxJlbvLHCmxhSMVyOo5FT4N7hlI699RJkqzk
 Q4e9M1AashIV+/S2D7OstsaXCxWrFxT6og+XI9SqkPPxszWgPPszDLtpaQQQRkKVv3toIhdA
 nMgyTnIT/F9oE6HGPL+vmeWjNiS/TeyjA7hQbv79txfqh15RPPM1iPAA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 2/3] dt-bindings: display: simple: Add Goworld ILI6150H6
 panel
Date: Thu,  3 Dec 2026 22:05:44 +0100
Message-ID: <20261203210545.668975-3-alessandro.zini@siemens.com>
In-Reply-To: <20261203210545.668975-1-alessandro.zini@siemens.com>
References: <20261203210545.668975-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the compatible string for the Shantou Goworld Display
Technology Co., Ltd. ILI6150H6 7.0" 1024x600 single-channel 24-bit LVDS
(SPWG) TFT LCD panel, which is driven by the panel-simple driver.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..3c664175b528b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -154,6 +154,8 @@ properties:
       - giantplus,gpg48273qs5
         # GiantPlus GPM940B0 3.0" QVGA TFT LCD panel
       - giantplus,gpm940b0
+        # Shantou Goworld Display Technology Co., Ltd. ILI6150H6 7.0" 1024x600 LVDS TFT LCD panel
+      - goworld,ili6150h6
         # HannStar Display Corp. HSD070PWW1 7.0" WXGA TFT LCD panel
       - hannstar,hsd070pww1
         # HannStar Display Corp. HSD100PXN1 10.1" XGA LVDS panel
-- 
2.56.1

