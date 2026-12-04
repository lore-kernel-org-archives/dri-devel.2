Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B34606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=kczsNgmJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8992810FBD2;
	Tue,  8 Dec 2026 15:43:44 +0000 (UTC)
X-Greylist: delayed 637 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 15:23:00 UTC
Received: from mta-64-225.siemens.flowmailer.net
 (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7700C10EBF5
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:23:00 +0000 (UTC)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 202612041512218fac6347e70002074c
 for <dri-devel@lists.freedesktop.org>;
 Fri, 04 Dec 2026 16:12:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Tp8EWDBlw09/za6VVbHUXILROD5Fv65N0+O1lixBQxY=;
 b=kczsNgmJes7+8XaqAAjgE+DJ3U6FQ6C6Pt9/sNba38PLobxuUogRgYxXt/ODcP/4XpvQ3J
 xHHNiB2gWGFOXwMhkEL77Mdvb2k1+8mw2zH98zM4Azuoy5XGJzLP4ecQ44D4OIL1f9Greis/
 ymHV+x1qLvl4LAHmo3NMB3qfBIEfJi9Y+eud/JXYBFafw8q1fG6mQWGsJ+qcnlhJ+PKZaa9e
 JES/8o72LChF1ozdMvM9VoG1T1Ahu6jDS4KwOaw9a4a1urw3K25+LnhYhzQa58Lu6eh6T4bb
 Rd7AUDDrtaj5ffBua4hcKISMFQ3V07/JVyFG6cvu7yj8B8zp9kmgbXHA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Andrej Valek <andrej.v@skyrain.eu>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v2 2/3] dt-bindings: display: simple: Add Techshine
 TS-P0700031A panel
Date: Fri,  4 Dec 2026 16:12:00 +0100
Message-ID: <20261204151201.515408-3-alessandro.zini@siemens.com>
In-Reply-To: <20261204151201.515408-1-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the compatible string for the Guangxi Techshine Electronics
Co., Ltd. TS-P0700031A 1024x600 single-channel 24-bit LVDS (SPWG) TFT
LCD panel, which is driven by the panel-simple driver.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..385ee9acf5e1b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -318,6 +318,8 @@ properties:
       - startek,kd070wvfpa
         # Team Source Display Technology TST043015CMHX 4.3" WQVGA TFT LCD panel
       - team-source-display,tst043015cmhx
+        # Guangxi Techshine Electronics Co., Ltd. TS-P0700031A 1024x600 LVDS TFT LCD panel
+      - techshine,ts-p0700031a
         # Tianma Micro-electronics P0700WXF1MBAA 7.0" WXGA (1280x800) LVDS TFT LCD panel
       - tianma,p0700wxf1mbaa
         # Tianma Micro-electronics TM050RDH03 5.0" WVGA TFT LCD panel
-- 
2.56.1

