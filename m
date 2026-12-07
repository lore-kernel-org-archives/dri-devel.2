Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F9606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=FUUMokFW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8AC010FC27;
	Tue,  8 Dec 2026 15:44:16 +0000 (UTC)
X-Greylist: delayed 602 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 15:12:23 UTC
Received: from mta-64-228.siemens.flowmailer.net
 (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3C4C10EA85
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:12:23 +0000 (UTC)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 202612071502184c19f507ed00020749
 for <dri-devel@lists.freedesktop.org>;
 Mon, 07 Dec 2026 16:02:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=lxPmZT0zojng6uTlUGJrsUMiLIQRMF3jKjX83180DSU=;
 b=FUUMokFWeAl72yrfJbY3c6CAbBhBL0PzvYIl8Y61YQwmyFHVSGNCs5zBuotArJT4koP84Z
 1SHq5dCR6aggHBNzi360q6zFjACE+j3vU3a7I8YDosJt11EpUjL7VlgWnpNSQaW2FA/NA4Pi
 aSAKTkaMpU50qq0MIfY/+YvB8cv2qSeLIbqU5uU70G6YajUE5/1mXdBS2z5iwQOofGNm4fyl
 8IsfKKNmzc8KgCBZy47OyjiJn7bgfTOezV9yxXtUopPbkyzfkSAbWb58nnesA8rcPu4LsDiF
 47v9PhugLBqypn8dKItoBTyTsIG9TpxwRTVa1GzQZC38l41uWHIBM0Ig==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 0/3] drm/panel: simple: Add Goworld TFM19048B panel
Date: Mon,  7 Dec 2026 16:02:03 +0100
Message-ID: <20261207150206.561354-1-alessandro.zini@siemens.com>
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

Add Goworld TFM19048B panel support into panel-simple driver along
with the required DT bindings documentation, including the vendor
prefix.

Changes in v3:
- Use the module number as compatible: goworld,tfm19048b. ILI6150H6
  is the driver IC of revision A only; the panel was also shipped as
  TFM16701A and TFM17839B, same timing and outline.
- Subtract the sync pulse from the back porches: the datasheet
  counts them from the start of the pulse, Linux from its end, so
  the default mode becomes 1344 x 635 instead of 1345 x 638.
- Set the .size height to 86 mm: the datasheet active area is 85.9 mm
  tall, so 85 rounded down.
- Link to v2: https://lore.kernel.org/r/20261203210545.668975-1-alessandro.zini@siemens.com

Changes in v2:
- Set .bus_flags = DRM_BUS_FLAG_DE_HIGH to match the timing flags.
- Limit hsync_len max to 140 clocks, as in the datasheet.
- Link to v1: https://lore.kernel.org/r/20261125102700.126248-1-alessandro.zini@siemens.com

Alessandro Zini (2):
  dt-bindings: vendor-prefixes: Add Goworld
  dt-bindings: display: simple: Add Goworld TFM19048B panel

Wang Yang (1):
  drm/panel: simple: Add support for Goworld TFM19048B panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 33 +++++++++++++++++++
 3 files changed, 37 insertions(+)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

