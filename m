Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C54606A320
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkueAE2x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338E410EB08;
	Thu, 24 Dec 2026 08:48:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C218610E086
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7646440239;
 Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798102061;
 b=K5cBFuWTBVZlKjVZdtTUOERvNBSmEd9b58lsAhQo3xVVyvkEDghALOVliUPrZuVov4fI
 O2Vajyd+fK4UTWGGthY402CRZfc/oGxxN1AIoM0PVcMqn2Jb38evBrh/KMUXF3l6X6Vp1
 1JFZ5aQpo/IkZwadslZIOPek6eh66RFAMifOLywaGuKFLXX8mSAbcUcjM2RCueMkA2E5v
 gSoiTJntRgpVaVJB02pF9ByflHtz1nUHgq48HQ11mfTskyZLQuU9IvmOx+sXCum0Mr6K4
 RZ8Atikz76kV5WxAjdD8Atq1w5br+39GxiAiDHuLy+vdPpAhHLUGvu0olTTz4fmYcGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798102061;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=WC0hm28BQ36GTO4zJxg7puAelcOfABXgTj7FehHmtAU=;
 b=Di2OC8lG6sWacs/qhnlWD+GjkoIjmxnZmNVZKd7HWFcTTUeMjT6pCh2vsxprmDh3unAt
 olHsEiIPWm9xIpSkQq0N7zxyVZ5anMc/6hXt5EBkEE7XvboXPP2QKdt4J7jmB7LMdD8CB
 6munsUyiIxpKZzruvQIymwStBiB8ifEv9UsxcDge3ANmSuYL2QUh6BuyAWuDSQurmNokl
 0ASRoyLguTmX7VMiTgyLyWkb2SMcVqwrMjepQYAq8sq++cVmEkbYd1I5tJhJpEMPPKJ/7
 cbcPNMxhrqQd0WRb2IMPUVA9LUHV3u4DZHPehuwL1rnRZj7Xkwy20TGKGAdXq72rRpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CA9991F000D9;
 Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102061;
 bh=WC0hm28BQ36GTO4zJxg7puAelcOfABXgTj7FehHmtAU=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=ZkueAE2xvRF1exDLHLcqg4qxjTnW6wZIdhlGILGiO7qHn3x+/wU6C9NeAQcHxklxW
 b5g9IRyuP4IsUdNvZWLt2ADd4Sv1A0iyOhynPLQzyt/Pv2cMo1wa/9DacHfvFKmwvF
 yqJ8h+fqnSPx4pKdmqRS2XawErbZSI0XUMHKwz1prwYYK9lLgyS12vbS2OeSb3b/6c
 uIq9Bqu8XEv5/3FWNKAatRxU1aM7MVIDWNRzTcu4ek5sWFRaU/JzL/D4mnw0EaIWTJ
 m9MtMnwZz8fhKQ3d41Q5HLHW/S7miALC7OEg74OdoH8z+i8AJ5HvuERfLm5UL3Jz+v
 wbgc9Zlnhc12A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2645B5743D;
 Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH 0/5] drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite
 Top Panel
Date: Thu, 24 Dec 2026 02:47:17 -0600
Message-Id: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqEIBAG4KsM/3MDKRjlVZZ9EJ2tgVDRioXo7
 gv7HeC70aWpdHi60eTSriXDkxkIcQt5FdYET7CjnYw1C6ez7HoIH6VyDVl2Dm6KMbjRpdlgINQ
 mH/3+z9f7eX7URPlRYwAAAA==
X-Change-ID: 20261219-duolite-top-panel-a56cca505d81
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=1246;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=pXR1GzjbIUcNgMBTSY2GozZ8i8TRFRaZeJPC3cCNmlk=;
 b=YJRyHzGqDsbj/BOsOyHbMnbyGngeo8Pt26WRgVroVpG7A5UZopGpmfzHOKg4emV53ATM5Hpxb
 O32/YXXv0BVA3Nf8chTx7qfyem8EUsTGejFJXFcK1kSG3G4PtHebPb4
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the panel used in the top of the Retroid
Pocket Duo Lite and Duo Lite Plus. The biggest change here is that this
device requires the panel regulators to be powered up in sequence
instead of all at once. So this adds support for per panel power
sequencing.

The patch adding the init sequence for the new panel has three unknown
vendor commands: 0xb6, 0xc9, and 0xcf. I do not have access to the data
sheet to see what these are, thus I have not added them to the define
list.

---
Aaron Kling (5):
      dt-bindings: display: himax,hx83112a: Add Retroid Pocket Duo Lite top panel
      drm/panel: himax-hx83112a: Add panel orientation support
      drm/panel: himax-hx83112a: Modularize panel config
      drm/panel: himax-hx83112a: Support power sequencing
      drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel

 .../bindings/display/panel/himax,hx83112a.yaml     |  11 +-
 drivers/gpu/drm/panel/panel-himax-hx83112a.c       | 275 +++++++++++++++++++--
 2 files changed, 266 insertions(+), 20 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261219-duolite-top-panel-a56cca505d81

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


