Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059FE606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS592KSZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61EE310E086;
	Thu, 24 Dec 2026 08:47:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C24FD10E40C
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8D9E843489;
 Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798102061;
 b=SFqDwBeiE4HiCNLIPQrJEqFz8fYOmU+BPelT5i20KJIRt8dLkzqJjS6adRiATSoSxr08
 ITEQrzVGv8DijGmY4zoVXkcbNHLvpivQ/0Bk4ZSbcggemnaLGNDWJeM9QTQMowZ5Z/V8r
 7uijlpOJyomEH16rqF/lb/P4QOl2l7HZeCWEKPmH7UE565I00ng2La9++qh3QwKPZQ6ou
 XNO/EmkJdZhv6lBHZn4a4S9c4IHUS7Jq/65ahM2xQS4h2SLlSB/JBhunv1nK7aAi/rFnH
 ARwVQIjSK3uAEogiS3MEiedqVhfNF+0dbDwxkdJGwkMgBcdZm+HlsNYjoA+iRCnvMZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798102061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=P2sV8C/pcxp0Cx1YrY3KJWE3S0rmCWPO9eqOdumCdl0=;
 b=VF6jx8bbIQPfMqcbb/wdXezPVOb6aaaYoD9Ayr6qefxCKr74ct0SjPKE3TztGa6a+ylN
 VFuXIszW0pUJW3GFmPCtOTT5EWV2vEjWU8YCuZLGjQC/4zP3qptAJa7S6qTVbdE/eQNA4
 dmGHR1SJJKrjLkm01YqXx8pDz6lr1NvdxQ+xDhhz2B41ZtfXd5JzyabYuxanjCsaOSv/Z
 j4R35KhAKNGCGKoRrOTZaXQviD+AFDt4LiwVr6OorPQDrnL0+PlyFnd7ZXi/FZLAZmgtt
 ZHvIm6m5CMgh2FAP+KjMLltmpfZxqVVmHQ8PPwA7D0SH/wBgyvBH9s+XI1GU8LAmaMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E51571F000DB;
 Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102061;
 bh=P2sV8C/pcxp0Cx1YrY3KJWE3S0rmCWPO9eqOdumCdl0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aS592KSZRIR8eO6v3xRPJBmPgGFJVB/aAXuhRZdjd15oGE0vc/2VNy5RFiUh6pzJz
 yjPBePW3L44zaffOSY6S4fLl7YLD/fVtpTPc1nkqgIa8viuS2OBplZ4+ouYx3lcUej
 hqwN08b8sDVfl3p4UqJX14rxzgoWIzsx1kn4PXlSviOEj62KBB1tbDJ+jcna2jykYn
 2+s7cAmWGui29DV9qegySizBFRJnl2KheaTCSBmFDQ//AWa9f3dek5ZuiH2h0h0Pz/
 Eh/d1fI2b/UmMwiQoLOiNv//FT5fWRv1JNegPflRpwmSR07speEgJf3F26W9er6Mhj
 FvLkgLJtkNoVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6ED7557429;
 Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:47:18 -0600
Subject: [PATCH 1/5] dt-bindings: display: himax,hx83112a: Add Retroid
 Pocket Duo Lite top panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
In-Reply-To: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=1400;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=mRLLgh1uzUTsPojOKkszf2s0drB2hvGBLOtCYslYE/c=;
 b=6+S4FNIo28kPoYJrTg92+NhSqJy37LCmqHxxM7PIxxeCZoKHALP6ZdSS+AVFdZRYUZ95gpmxy
 WiY1GAtUvTSCJRGXlqRy+7uwmu0fTnlzHv5A/r60asEByEC7Vbgd6Bi
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

The hx83112a is a display driver integrated circuit, a common chip used
for various panels. One such panel is used in the Retroid Pocket Duo
Lite.

This panel lists six different regulators on downstream. Add the three
extra regulators as optional. The panel is rotation 270 degrees to
natural, so also add rotation as an allowed property.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 .../devicetree/bindings/display/panel/himax,hx83112a.yaml     | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
index 008a94608c424..9036dadd7f64f 100644
--- a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
@@ -18,8 +18,11 @@ allOf:
 
 properties:
   compatible:
-    contains:
-      const: djn,9a-3r063-1102b
+    oneOf:
+      - const: djn,9a-3r063-1102b
+      - items:
+          - const: retroidpocket,duolite-panel-top
+          - const: himax,hx83112a
 
   reg:
     maxItems: 1
@@ -33,6 +36,10 @@ properties:
   vsp-supply:
     description: Negative source voltage rail
 
+  vci-supply: true
+  vdd-supply: true
+  vddio-supply: true
+
 required:
   - compatible
   - reg

-- 
2.56.1


