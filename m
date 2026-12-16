Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2B5606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7gI5N+s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C493B112D80;
	Thu, 17 Dec 2026 08:05:09 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74757112B5B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:37:18 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-3282db206d3so5599511eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797442638; x=1798047438; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ws2qcfpaB3mRgf8hvwtTjAt4gFAgDyYUdcRuUjAk/L8=;
 b=F7gI5N+sugWZopPy8XY7MCEUiL/C5BJ11CEjnIp6FrfAc4gAbRZMyvFa+vBTFx+Niv
 jU2wUnRLk3ecgW7JcKR65EWhmwDeoU5G+MoAFsVFw69BCXdodB7dbQq6QirYeU39z5KG
 C/kUKMCWz9GQs+7BU4ZSHSasUV81Xq4dnKTloUvuWS7aH7VGDh3hu0i+jqhqXzArtb1P
 GBMgL9/GffpbklD+/4/5/6YwCFxy0TLpaWyWWi7iQc4Uoo9CF3H+z4usBoVoF7aPiUlG
 NW1i1WAN7jMQTqsfk+7jXsUAji6+XzOGQcsdg+9LLPOP4NeSQ/NIRzRjEm2uCc0wkqvE
 WADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797442638; x=1798047438;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ws2qcfpaB3mRgf8hvwtTjAt4gFAgDyYUdcRuUjAk/L8=;
 b=dxs/Q8jzIGxcL4JMIB/73jFJOD5txcrbnGMsDWgHnJzjCr2UPCMbKt11R5lLnWDpQh
 JylN3FFDN2FIxjfsgFxKgXiIyRtxp1QjIRIaF5Naf0LRoqFLeLwymdkchJC+qdK8VR3i
 ZY5D2zI4sIutUwGFOmaFV7iVOCUZqaH1xtRkiwXWXKssbtHxFR+2DQOzhJlM6PRkO2BZ
 Y5nlWgixPeEaB8jLp3lANAoUAhZHGAx6VbuN0j+uS1UiTYMWHDlwIkmRYmE453i8NEiL
 aKinaiiAGezCT+VnmK2pm1aeR5nm1xQsMmEW4x91Xu3oSoM/afVJ2TiCUeO2NvsSWnxS
 3+pg==
X-Gm-Message-State: AB4q+uFK3uftfajGrrHax+1ehdl9uZfS6186apmCaKWkarNAL0I5FV2b
 wUMx3Q0Hi8Kyv3hpWTiRUlPUPxV4GXxQnQD8CwBbFGW8s9kS2loM9k81
X-Gm-Gg: AZFdTZddGtFLG6m9ITTmDplJt7k15GTOBE0hKTgMW18UkW8ngew9J3rhQD/5jzxl6Tu
 C8sa5dKsIgxAy9KcqvlsdLHLHIKW8QF7wrzFZJs/xYgMyocVOgDaqrV91cpfqwprKnxIrlB3pjs
 kvtT4Yob14I0SuU8n7jZk6sjEz483V3YCJL3BtXnamPs1qeB2/HZXFQylxnKikxky+nTP8uAeSG
 YBWR6Hpk1+dFhRFJp5Z+kGpXgw2AA3vGwNYZKzBSjESmVAw11ssS/LI+07iemFIhQBz22fw716S
 uhprOgqAHk0ozI5z5h5mBDiGSn5q0e7dkIkuB5HLUVDsd+43DhY0vRhvjAA3gch0/bHeTE3vd6a
 RescQ9RAGy+dH/99O98MdTEc9Q5gtlpeARS9Mu6RcSgfsrVbcYQotx0re7YQ1t84hOgVxfms+8g
 4iGSJg/8EuTVVFsitZ3UQJW8nBQoy+gNZDsAB7cLvop9yn9Xd/kbfhn49ZNmu9NG1I8CWzJ6fAh
 98t2utRsghjy3dBdFXTfmGXV2BhRamP3RQi5UTbxOKnFwCzhZ3xjGikix68pJen9tJcCOgxB2cf
 2m0wzeIMk7sOWlIP1FVM5VXgyCHwVIKwQvIH30W223dirCT6jncpF6w9k18Njp99d5uhAKTHF3c
 06hhKC+hyT45BS7LGFgV+Qk8hiyKuliMQXB+CVv+GXkZhmQ/CX+o=
X-Received: by 2002:a05:7300:f691:b0:389:cbb7:257f with SMTP id
 5a478bee46e88-38a577d55a8mr3638560eec.26.1797442637450; 
 Wed, 16 Dec 2026 09:37:17 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp.
 [122.26.33.143]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a682d0sm14442128eec.27.2026.12.16.09.37.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:37:17 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:14 +0900
Subject: [PATCH] dt-bindings: display: bridge: adi,adv7511: Fix DDR input
 clock value
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3cSUMnNTQ0PdlJQiXSOLlJQ040QTS/NUMyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBqvwtTbwAAAA==
X-Change-ID: 20261217-adv7511-ddr-28ddf3a497e6
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442634; l=1647;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=+8SjbHFkD96tjSf8dnRmVtBQxGITvhaMbl4XJNZN12o=;
 b=iE4g0ZLRLgxApMLz7BWmGLbwZN9BmeSHx2udOK8MV4VjdLik/ZBvFXQ6Xgs4qqAZXzsIGoRw1
 fjYgBovPkfZCbdTAtiDQvX4Tlvqr45ufaOVu8ZqAgTLmS2szixrtYpW
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

The text binding listed "1x", "2x" and "ddr" as the values of
adi,input-clock. The conversion to YAML turned "ddr" into "dd". The
driver only accepts "ddr", so a devicetree that follows the schema makes
the probe fail with -EINVAL, and a working one is reported as invalid.

Use "ddr" again. No devicetree in the kernel uses this value.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: cfe34bb7a770 ("dt-bindings: drm: bridge: adi,adv7511.txt: convert to yaml")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml b/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
index d29a0d061..a4e5912a0 100644
--- a/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
@@ -88,8 +88,8 @@ properties:
       Input clock type.
         "1x": one clock cycle per pixel
         "2x": two clock cycles per pixel
-        "dd": one clock cycle per pixel, data driven on both edges
-    enum: [ 1x, 2x, dd ]
+        "ddr": one clock cycle per pixel, data driven on both edges
+    enum: [ 1x, 2x, ddr ]
 
   adi,clock-delay:
     description:

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-adv7511-ddr-28ddf3a497e6

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

