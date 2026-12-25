Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A1606A323
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+j5sS+J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7A6B10E282;
	Fri, 25 Dec 2026 12:26:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00C8E10E282
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 12:26:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 632A944555;
 Fri, 25 Dec 2026 12:26:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798201605;
 b=TsXQ2Js3prtBG/wPoC6MXsFoRcxrP7LqG5xmZTIiPsO5w6BlDTVnKP72LXS8X9YI2IQp
 5pezwQtdEngqsPsm7h/pZs5Z5SNSVDTARvZTo2FW8UWNUFm+ok8o2Tp73IfhCKU8tBQ7R
 xHaYm9xePRwuaAti8tHUjQG7Ahcwx5Ol9eJypU5MfC0wE9QT1POaJCkeP4ZtVJZ9spFnU
 +6zdIWshVtTle8eh/M3ovJZUFxSuln1XuLOa2k8euKssOZN2esI9uP6BYg4gpx+wL/QZf
 ZrXev/PH/h7/Z+rg5CPmoD5ZtQwN6xR7ToS6tlhLLuK24yWRRYAd6RIKnKlxpWKgJYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798201605;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jG2pu/j+p2V8yedRTkOxrQq0O07QPfoQlJOawW1Fxek=;
 b=ypwxIppOsBJjLlZg82wLC15iKyvb2XGm4HTGx8vTen2rJiFG/vb5Eas5bLZPPyZoN+gK
 /blYdnWTBagNav/ifCBNLCsQBttFco6mgvsfabOSyHugcolRb4RnQt39GDjUIDP9K+0L+
 9dGIiOaURUtysCG04ZQVN01N803vZEJ1Xfoegv4Ql9WkRkoxjzhvNa8LM9vDMvnL+ZRR/
 fRz99fZ5HDmResbLJgb+kkfSml0haCv6qsbPFff/KT5OYFmZScl9Vz0lVblYv79yi2kvW
 XsLgT1onf2H0AKHDSiz2Whv7cpdMY+nBAzvhrN7594CaPXtkk2RawRHVYaKnL/6lRwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AB0EB1F000DA;
 Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798201605;
 bh=jG2pu/j+p2V8yedRTkOxrQq0O07QPfoQlJOawW1Fxek=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=k+j5sS+JLjKJA7cNU4wyGwOOxicB7Drrt6uY0lOQC2va6JNTaNr/O7y4bN1rD+Lkj
 OQFySJkzENCVDs3bvx+bvF6gAaibGWiH0decV5o2oeHux8ZvvE8B1pbY1zlQNOc42l
 QXtT7i+rR5D/je4tsmfc6r8AUYLPLl0lm3j28FO1H6ElEDzaIEx2mXnMGoTHZ5Xh6s
 3kdCwBnYLNP+ciYeQCSfsu8CRSCOax+1WPlcfpJSRA4YcFRgnUXWOdTV9G1v6KcCm1
 FUfvvExMLWQ9GsTA4UHYyUnlzzwHCHeTINVwcnm/QrZNv8RvvHqwTJhTyu23v0kdBL
 suyvpbsFssvBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3B6935796D;
 Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 13:26:42 +0100
Subject: [PATCH v2 1/4] dt-bindings: display: panel: anapass,ana38407: Drop
 vddio-supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
In-Reply-To: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798201602; l=1428;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=2uiXVSzCig/kCtEgKtTSqJjl5WbolnE2MRnZBOF+OmY=;
 b=Gu/Ls1n1AlaLHVQF7neiHEDI7qKAj3J+A+WDq7D9rtyECIU+gdzwuoyXJY4Xk/S0vKoS9xqft
 gXWuLFkYvdYA82OUlLTLUIi704ofrqGCqL9VlXqG6EogimBTJAW1lJ8
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Content-Transfer-Encoding: 7bit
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nizat Mikayilli <nacht@dxdmail.cc>

The panel node in the vendor device tree of the Galaxy Tab S9 Wi-Fi lists
only one supply, which the binding describes as vci. The panel also works
with L12B, the vddio-supply in the example, turned off.

Drop vddio-supply. The binding is new in 7.5 and no device tree uses it
yet.

Fixes: 175aac4cfd77 ("dt-bindings: display: panel: Document Anapass ANA38407 DDIC")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../devicetree/bindings/display/panel/anapass,ana38407.yaml          | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml b/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
index 7811ea355026..a5903cdbc5c0 100644
--- a/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
+++ b/Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
@@ -29,14 +29,10 @@ properties:
   vci-supply:
     description: Analog voltage rail
 
-  vddio-supply:
-    description: I/O voltage rail
-
 required:
   - compatible
   - reg
   - vci-supply
-  - vddio-supply
   - reset-gpios
 
 unevaluatedProperties: false
@@ -55,7 +51,6 @@ examples:
 
             reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
             vci-supply = <&panel_vci>;
-            vddio-supply = <&vreg_l12b_1p8>;
 
             port {
                 panel_in: endpoint {

-- 
2.56.1


