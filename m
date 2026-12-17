Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37E4606A689
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDJlu4a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82DAF112A1F;
	Fri, 18 Dec 2026 08:34:26 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 224AD113430
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:15:49 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so796799a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:15:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545749; cv=none;
 d=google.com; s=arc-20260327;
 b=TPn+8BEry8AcUW1cvfle5H5/KNp4+G8bAYCdeM+nPjSEk9Olb6ojsXqYkw+XXacts5
 U4fpKWWwU6coYj5V+fHwzLzRQpTWC6Yw35N+WSwtLrJDVo//96iztsvUcD3OG2x1uq3M
 nCBCeLMLP+p1gPBel+bAEGE6b4hJwHIEHJeuRdsXDrbB/7SqHmZRdRdpPlurpyoKzl+N
 KqKAxQeS47Aj4L/CesWqJI7fqiqjAoVmzPWaXzVT50CbCRM1+Pc5pV29YB/aICp7NAfO
 cfWdy5kM1eIq8kWqoGagKEgqeXZTAUNSKzycXAcbRP4Mrig8wN2GDiYyEYtl6FhEA62w
 +m8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
 fh=UYdTlqUIDWU2NjBvFMGOl9QemR1YR7QUW1OUvjj5eo8=;
 b=HuIQHC5EvXkEgNEseAgtFIuLpvcS6a8ph8MwvAGfQyHSNeWg4IXiSgtCP8OxSEAi7m
 CM8aRGWPbHv7ozhz9PI5/6d8umFA6JBkK3Kl0kZ07vroSZKUoNjHjDr/JxR7ISSYouYB
 7P0NdmBA3Z3Q1qFBiaya166cw1VC0AXLHo3EbM3fQY1Y58VXUzpQYCZDHym6rVbbjHEU
 sla7gGi/FPL6Nx+K7mOpufhKEMb770GmOI7ha30skYddQavRQ96wmz7akTHksDyQQDtK
 5LIaPS307GMWR+8X6f8o+zuFU0UwcYTo8XeH3hvL8zBSwZbSKSYmlSQCbkPyPJSRAMVY
 N0dA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797545749; x=1798150549; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
 b=fmDJlu4aJ0cwwu9dtMQsxK+0iFYcE0G5Oug2mAw1yeIRC2rrI/CzvSoTmNAHkgH6OY
 Zc1f5PvP7eZTtnKrmUTJuA0OVmBbOJTfKbSBiGMyKBs+HSrwVFdL4F/sKVyt1lDJ6kQs
 E4QBUsuWoqDCt0SmXePVDRFSEJ4Alu81bV8cB61uGAyuHeehhYXOXhAKHkf14EK1VpLn
 +Ei6gPpkNQvhgs2OejElNk5Oahi2qEE8uHFKKJXZXY99QsSLaBNv9rc/oUm16zGJmO0H
 kpCpdVEAqVn1H+OXHdaBacjqXSAlSq0kjLwE/oAdntgqeJH3yryLn44UEXC+A87K4UC/
 5rnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545749; x=1798150549;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u4p3pSoKxXCDCQuIMnrMVOwFQUyUKABSCb38Ft5X0d0=;
 b=KlMtfyvYUULW4WLL5cdoUXvAzoXSAUcg3dgjROcz7CNZsmZICP2Fp73tqS86Pt1lBq
 oNjnh5J9tBsS6baj1J2ecHMLwvkVuRMArdFzjFD5akECVBcDTp8MX7Zg66k86NFfvkBb
 RSUjDcWUCZMiNBYSZ4Z9yc8M3oH3fuLEBe5S6Mf9ti86LFar36iXd/HISpywjQJ8lwW3
 Ht0fkw5Qaa/ZFAnLYV3OyStl9mGqoSiwzi89VxJ8hd4Ug5P8obeTItd8z+6R98izmVMp
 poY/fNnKJR9uKOoW42t/IHRLD1u/25g5/DSguEAek7IKgSIjkfWofBSl2VKVQ+/kE9Uo
 qRyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFOKKBHJuCOqL1MXj6C75xnphOi5J5zBhp774/oC0UPp6qURjU94yzPWlrNqiz0m4pFCV39HZPzX5g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEPIIBeVfedFSKrkYbMP/h1i88iv+6WLfTtBoaVqO4ypVMzlRRf
 ra9UsK90IUBzB3niY3NHf5PfZWVH8yr8qUv0k8bskpt5hVoiBB6Ny5Ek+/4czbVv+1D1v1tiGBX
 OqMBBqaBsP2b06ABC8dd6mFYiSw+n/1k6RN1c7WphLnnB
X-Gm-Gg: AZFdTZdqTgZpck0Qca/Y2/ru9Jy+rtBumrIgaDLcanDmHGnC9k5GXP0RPYyqob3Wd6j
 SvIG+qccVc0TkyXwHQgReWezso6Inj5DV51qQ4xpSYSxyXAdQoXncjniJtE0RTKIqzI2U5/j6Lc
 sfYltb6jFQJcUKQuvLLedo9KYGvGTk9OoUg3xt2mH61n/2w+2ekVbsX3r178KUDCKGos3VmkZ9Y
 BrgmdavDni0OBglon9M88EiOHSnONW4V8QivwLSCxbtECtzFiON8qOk2oCo+btaaBn4Cniju0gu
 VRguvya3l5a1DXOsoC2qWL/NWiuRlHdPCqc8u5vqaO/84AK9SAn8je8P6DR50HQTWaenwO9n7KG
 FE9iBPfQxPZCd4MuSFTY0HnSQd4C/mr4AbmbkRl40Glk4afu3N185bLQJ4Q8=
X-Received: by 2002:a17:90b:53cb:b0:3b8:b73b:732e with SMTP id
 98e67ed59e1d1-3b96fff27f0mr2914495a91.51.1797545748610; Thu, 17 Dec 2026
 14:15:48 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 16:15:47 -0600
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:15:47 -0600
X-Gm-Features: Aa3M54qgCKZR1DBPrMXnFSfOxRQ4zHrhceW861MYcGGdcrQ0zzB-mRgnmisbBn8
Message-ID: <CAJ5MVFLG8qNmLMHoRfc3bpmnDLK8cpmhgOwSoOxNSQcKYUTrWQ@mail.gmail.com>
Subject: [PATCH] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120 Hz pixel
 clock
To: Jianhua Lu <lujianhua000@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 120 Hz modes for the Xiaomi Mi Pad 5 Pro (xiaomi,elish) BOE and CSOT
panels compute the pixel clock with integer division:

  (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000
  (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000

Truncation drops the fractional pixel clock and yields ~119.9999 Hz.
Mutter then reports 119999 mHz over wl_output and Waydroid's
hwcomposer truncates that further to 119 Hz (8403361 ns), causing
periodic frame drops against the real 120 Hz panel.

Use DIV_ROUND_UP() so both modes report 120000 mHz (120.000 Hz).  The
rounding adds less than 1 kHz to the pixel clock, which is within the
panel timing tolerances and keeps both modes at 120.000 Hz.

Fixes: de8ac5696ebc ("drm/panel: nt36523: Set 120Hz fps for
xiaomi,elish panels")
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 34b9123..6937a2a 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -8,6 +8,7 @@
 #include <linux/backlight.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
@@ -889,7 +890,7 @@ static int j606f_boe_init_sequence(struct panel_info *pinfo)

 static const struct drm_display_mode elish_boe_modes[] = {
 	{
-		.clock = (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168)
* 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 60,
 		.hsync_end = 1600 + 60 + 8,
@@ -903,7 +904,7 @@ static const struct drm_display_mode elish_boe_modes[] = {

 static const struct drm_display_mode elish_csot_modes[] = {
 	{
-		.clock = (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000,
+		.clock = DIV_ROUND_UP((1600 + 200 + 40 + 52) * (2560 + 26 + 4 +
168) * 120, 1000),
 		.hdisplay = 1600,
 		.hsync_start = 1600 + 200,
 		.hsync_end = 1600 + 200 + 40,
-- 
2.56.1
