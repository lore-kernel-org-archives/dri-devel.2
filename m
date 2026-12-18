Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D51606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMrCtDdU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BE9C1136E8;
	Fri, 18 Dec 2026 13:48:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2487F10F19D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C7F661254;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601679;
 b=LR8P+1QB2OuOLbgETUp6/tgN1ywJP5rNdE2DEZ1dn+P5TlhhWe3zH2W5NBj9obVM7fQA
 xSATA+9AgUchHeEdSrwhpF/3IeI2N8eHFsPOi3CW8KzyXqgqqFviY+dtKN5tPF7dPnHT8
 N02n7O9be1b0cL47TT47VkQsABWTwNYKWlktTeE5NWx/iAvQ11v/O74zSi5Axq64RqbKV
 r73XPGyilgAL64M+Fp+qP5/AsW8FyTOwTg51MiEUKtOpIllnwYY/pEmZQHKGndPS86tOV
 UXqpz20P3b9bo3X2eN7H/Rm4I9ykTtCvawPIoh94icLV2NHGu3WD8sfbQZfqIyNswyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601679;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
 b=lZQWJ7WokUrG5PqSETHYKzbHVuykdr1AtjSSHf/4z0HioxPRdj288GAmO6nioSZexaVc
 8DMB/0bV/yyW0riHv9lXWHRd9f7ftmjhw1T9kRxCMUusr3Xtq1EAycKNoKNfGTpssq6Ot
 w1mp82DbKcdEc/j1RGGRO35lTjmYUiLQzJIfx3MNccUvOWFzsxidanGDEaYjvYy2NQlNr
 vW/72nn8uYmqYMi6FZAgr4w9eKck2Z3+7hMRmsab6M+BjCvQ0MdzWsQTzecMIRxxry212
 QQDlVFaiE8e3+PnJ+BB7z97cxQVBfNHQX43ku6CwkbrE6ffMyoEdwxeSOHdfI33Dcpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D99D81F000DE;
 Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601679;
 bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=TMrCtDdUlLMHjaYKDW2QZqlxyxqtrupQo8+HhcDHBSbScf8SYvKYwAoUyhhGYvdBz
 JwOIUYDxIP7EL118HOC3mu3wuzgURCpRqHGvNx6yOHPD8VFbNC4HuUTeH/omrhKG3k
 kzFOVjjM8D26jJKT1ib1NVtmlNs917MhCsVPkUVEONLRu3zwl9G4M6lftZuUcIl1J0
 p30FYzCAkTHO5aMsScBRA0eTr+nD1ek+S1LL3LY4fcuhxO0QVSDR0c+qXKApvNKE4+
 y3GoLC8XuekfzyPGh1FRYkV6cd3O1Q+vgyvOSGV13y2gI5D5sKdnhjo3Tdo1ZTgdjb
 Xv4PVxQH8ss8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 62AFB552DC;
 Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:52 +0000
Subject: [PATCH 01/20] dt-bindings: display: meson-vpu: allow RDMA
 interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-1-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=1465;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+2LoB5LUnbi4MzZhRHp8I0NprjD9eIoOnf1aLW0y+PA=;
 b=JQgCBUOmmmVAt8lWnkKLDKjNS2uB1uIbUqBB9RnNcFtHtuaeGDGrQtboS5EDoUbxb42rqiMEI
 BhH8vexvMH8A83+IEeC02ms2LMv6dPVI/eUKQT58262g+z36jNTABDR
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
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
Reply-To: ao.xu@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
interrupt is a separate GIC SPI (SPI 89) in addition to the existing
VENC VSYNC interrupt (SPI 3).

The current binding restricts the VPU node to a single interrupt.
Relax the constraint to allow one or two interrupts, with the second
being the RDMA interrupt, and add interrupt-names so thedriver can
look up the RDMA interrupt by name. Existing DTS files that only
specify the VSYNC interrupt remain valid.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..808b00dbe226 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -75,7 +75,16 @@ properties:
       - const: hhi
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: VENC VSYNC interrupt
+      - description: RDMA interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: vsync
+      - const: rdma
 
   amlogic,canvas:
     description: should point to a canvas provider node

-- 
2.53.0


