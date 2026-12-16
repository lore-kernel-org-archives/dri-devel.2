Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E827606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9u+k/IH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8458E112723;
	Wed, 16 Dec 2026 10:27:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB20112713
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85CB741855;
 Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797416849;
 b=KAOQphoSuJmlqZXJZ7TOEs9SwgefLde5iXZoeU2S8CvEGhyPSwvR/mvd3KUKpwR/C7It
 JP9NA+ve/AWP97AJGx9MyleY3jgnsQjjIbrFjnveb1VXD8f8zXig88cGJjdmSrU1cQ7RZ
 RY2kGfLXWYKxZCktDsWTkZl0vYPUbBLmQcqLWuErP+EaFC6ef2PunHt0IXhq0RL6/Iij/
 Fet1khtyYxLRvJp94KYmIa3D3102bvSjRWN8kFqVRt67/WhE+w0mcrFjVW/W408jsEnfb
 3mX157D9uq139Q11qQkyD8GY0Ipup6fcPhlqdG+bVxmOooNguea5Dus9gCZmwbePWGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797416849;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EFNZ+/Ma+sifC7V6mqf7vONRJ5e3HP8oKwO74nMhSWQ=;
 b=V23ax8K++XBe81e+TtpUrY25oSkIomiUJ+c9BRgrR+jAdLVcx19WmO23HvyxwqJ7Je0R
 fWkF63cH1vnVye786nwsL9q0KEMLkUm+rbhSOg/UcJ1kycTPSXT4VGZCCVPkaUZh3kq6o
 iznO2D6FBA0DCHpHZ3Xjx+lUAfOLd9PXuM2UHeCbJ9zuLOzMguUyp+mmaS8tfbx+Iwmvu
 zazRWpZ/axK5U7X8h/RMf8sbt8qoaALpaTn4IPXRUrK4orkKBDgS0ekVJiXKUTEYbNk5P
 ALFQFcXo7oeQKTVHEBctNIOGbhNT8yMmgd5moI15EWA+FB3ryJc+PTanFYalp4c3VpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DE3C01F01566;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416849;
 bh=EFNZ+/Ma+sifC7V6mqf7vONRJ5e3HP8oKwO74nMhSWQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=C9u+k/IHBZlE87FuPgGQ/CSmtNpXgTdZZAD2dhvapAYT/uLntmoi3+DYSUB2D7JC5
 G+7Ig3J3zgaCSGih6aF0iCkin1+A1XHRGP8Zwpi6Apb1TOAnPDVOEowQb5BkBljCxF
 LMJ4f98y8ZAU3RH+fDQvt5V631ji39JupO9/ujt2y6FoUIml4T8wQK/R1L93eogm6s
 j6pRX1Efm5yHaL5c++yAXfZ/ArB1fLGuZpqSKT5/tcqq2jFAhvIF/EGzeKEHOQZquE
 fHRjLOK/IH7kNyf20G4J2VOlEHW1HN/UcPuzzrPylKuo0pfJd0dMpe8hfPNds9QflF
 3i/sBC5ZOA5Ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 728A85460C;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Date: Wed, 16 Dec 2026 12:27:04 +0200
Subject: [PATCH 2/6] dt-bindings: display: panel: novatek,nt36536: Add CSOT
 XN251
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-iceland-upstream-v1-2-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
In-Reply-To: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=1189;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=KQkl7hmMmBd2+hGCov8bfwF2T/0OX1SR1XFkqOPuLXY=;
 b=nHnEEdOYQWARBtW2IiHyUxSTn1h+Q3vB8NimkR7IfYUumkO8w0Mq8Bsa9ff13Uw9fr99U6ipB
 jG2Nr+lcrjRDs+DCNV3v9FSudKsf0qSp+8m+EGTyf4/TuuAdBswO6eg
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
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
Reply-To: nergzd@nergzd723.xyz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maksym Holovach <nergzd@nergzd723.xyz>

Document the CSOT XN251, a 3392x2400 dual-link DSI LCD panel driven by
a Novatek NT36536, used in the OnePlus Pad 4.

Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
---
 Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml
index 1e86f5329b22..d1b5be7d8f5e 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36536.yaml
@@ -13,7 +13,7 @@ description:
   The Novatek NT36536 is a generic DSI Panel IC used to drive dsi
   panels. Support video mode panels from China Star Optoelectronics
   Technology (CSOT), such as PP8807HB1-1 which is a dual-link 10-bit
-  panel.
+  panel, and XN251 which is a dual-link 8-bit panel.
 
 allOf:
   - $ref: panel-common-dual.yaml#
@@ -23,6 +23,7 @@ properties:
     items:
       - enum:
           - csot,pp8807hb1-1
+          - csot,xn251
       - const: novatek,nt36536
 
   reg:

-- 
2.56.1


