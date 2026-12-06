Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1407606A68B
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDWgiCol
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C46710E00A;
	Sun,  6 Dec 2026 03:08:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF0F010E0D8
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 623114431C;
 Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796526516;
 b=RlGJWGe1yXSMWVAQ7easVcpa8HcHOyGLSyMXv/0RbonWF9M5V+olNWSddshQuJ5nbX2p
 IGQqijn70ejQL2NY4ZxGfp72ev99RSVnV6lAMGJfMMPLCZr7KLwhrmAzAQIjP5If1lsTK
 GrU2RyNzvYWgy6vyvJomNcH567XvOks3j7n/oTupPRpRy7N7HnK83kuYO3jqRccuFjR4S
 1sE+8wPO92VkV+ak8cH2RnG+IHFOuK2y+BpCx5+0lvsPaGNkkxn56rTn2XGO25oB+U0pj
 tHagUBLvzX65r2lbpKCpKSseQGvcQuNdSeT0LzgZ7/voAIzCJveeRp1z+KUw6a+jLiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796526516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=sTnZKsGQQolcFp+oF5Qgfkbbph+dBYKCl8M2Xwh3oRg=;
 b=NVZkxdZv+guTrbjeR1Qq8UAmWrnnZDya0Bd8JjoEOV0vrqOr29/8xPag4s3452XwGZKa
 Hv1er0MjAxJV/rHqzzBt3eVtwhncjOlhqGu7suOWvtVYb6s1HUnRxisvRie1lU6buMl4Y
 T+sKpRaRbi6O2bsYFHrOub9RYZn2ZlildbU/mq9noXR861IiHK4gzR5CfFnZXtEbplE9u
 QvaUig/JGKg6CoJVE21FPfkOCyQL+buOmZW51FmX+VHJjZo05FxN3vr5EA8GOsmOA1HmL
 sU8y/HRIn+IRbvQ1V5jiEDT2AXq+eod3bAWlFzZx/kIKT7umqCI2Hg+3Uqcrl6MTM0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B691D1F00A07;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796526516;
 bh=sTnZKsGQQolcFp+oF5Qgfkbbph+dBYKCl8M2Xwh3oRg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SDWgiColg95TSDdJPLJeJUeQpHNINeu4q7JwhZQq8+6ajcK1aSnc7vgVIZx7f3cki
 vZnU+Bqc4ixxp+9Ao7yfHDXSudyVjTbU3h5nISDofReYVel3zJv5wfUIhAr0oLCF4F
 zawdEGafX0VVHgahuhcFq9kVsDdGLzMI4l4K2sxB/zCFPQtt9f2/70DPvpgMzKhLBd
 cWt/MFgzG/43gg370VcrBi7MS0tT2jiUS7TIc/QzoZ8lF38hW21IPEeFgCgQMFHY+U
 VSGC5rM3X0AeAyfrw2uJe5Gm5xDbqLjSL5nZtAG1dNsHU0A4LiTIDDHT7f9OBvOvMx
 nVR9vA3vDuIFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 42B9150588;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?=
 <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:33 +0100
Subject: [PATCH 2/5] dt-bindings: display: rockchip,lvds: Add RK3128 LVDS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3128-lvds-v1-2-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=1183;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=q+jsdtQAJtiN7twADWxyjbS+vKUNTe7+uVFK2KJeCZM=;
 b=+DelCPyvdgisHHkjvYkoopNigcBxWqBHO3CUNkiv9w1I0JJvvkO/f6nz8veLLF80G1TxCD4sm
 RCWyy7G0ioOBrkkjHCzjAe2lWfb3YnD2ZS1x+YtTb0WkCh/KJcC3sz3
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?=
 <matemolnar88@gmail.com>
Content-Transfer-Encoding: 8bit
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
Reply-To: matemolnar88@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Molnár Máté <matemolnar88@gmail.com>

The RK3126/RK3128 LVDS transmitter is the shared MIPI/LVDS Inno D-PHY,
configured through the GRF, the same as on PX30. It has no register
block, clock or supplies of its own, so describe it like PX30.

Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip,lvds.yaml          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip,lvds.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip,lvds.yaml
index 03b002a05..249a7402f 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip,lvds.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip,lvds.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     enum:
       - rockchip,px30-lvds
+      - rockchip,rk3128-lvds
       - rockchip,rk3288-lvds
 
   reg:
@@ -87,7 +88,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: rockchip,px30-lvds
+            enum:
+              - rockchip,px30-lvds
+              - rockchip,rk3128-lvds
 
     then:
       properties:

-- 
2.43.0


