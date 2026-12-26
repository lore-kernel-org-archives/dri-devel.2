Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2925A606A321
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 17:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbGleDuk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98E5F10E2D3;
	Sat, 26 Dec 2026 17:33:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC84D10E592
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9073B43BE5;
 Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798306386;
 b=dOokN5enN1ohwl/V0jcdjaSCYNUWXrEben5lh/GX8ANiXEbW2GXZOkIeZBsQh0Mgllbj
 +osGp2783tVDOTQUwQSHldZwDpcGHb3cy0WgTMK2CY2+MG5Nc24WzJF1Tpr/VLK175tC6
 gR6VZCYWSuf/O/GswNg7t4ZfaBFtFgZpV0N9LtWXAncdbAEbIOCx87KhygAaTX8DQQvEF
 ZavdfnE6ztVpborvLiqF4OttTS6V9lOM5ea8PFcD4CR9lEIPZ12EUjqUqWs/N9NAmxjGx
 o1gyb+PVjK7H2FPQWhVT2cNTTJWTqOL38ujQ9kEdmpwjqA1M1qnOHVxKUQ/KpGBmV1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798306386;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=0tTrbUQn6iJe+PlaaZeMm04pej0EmWDeInFwYalm11A=;
 b=cx4VlVFNyLukCrIMyT3ABkUkGeXcRHT22JjYkxGZ+9gJzNakEUn/g+U7fDZrXAqVonkR
 YVXt6N4SHhb71MIiiZyd/63TeVCjrWc+1l0Pn2kq6bGtAhnwzxmlB326qBJFCR9WWP25E
 npp5m2qWT+bKjO4CdGPmQr0y87N12UGsKKIVUrfQAapkY8nJx18Ok+VCVTlN4L8KEvU0J
 H/AknbVcme9zGJwXuwHGMToedAuT1F9uQKHdJDLeXLzeLxE3EwaIg02ZWmk2wMCh7pAjM
 I9Sb8tCjRLzSL4tVb0vY5GkdvaZ/eLHhIm9UhReafv04XipU3GrlGPPhEpzOVj6Oiqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CBFD51F000DC;
 Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798306386;
 bh=0tTrbUQn6iJe+PlaaZeMm04pej0EmWDeInFwYalm11A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=NbGleDukZRFEleVwdctZGV7E8TzqulVqoxnfCtbOJsIHQom4b0ZTIa+IeFxGwOAKo
 02zUAryqPxdlg+/kaLZTgD5YPNHTEOzyndo5EmEcXwkS49MF/kdhmuWozzT5+s9uKR
 DtKFor1rP6eS62dddm7gNRBnCYOzNAPmtyAm989mrV8MmUMIEFKmFssiGc5MHs3iTZ
 fIbU2qKyPTbHmUSCwMmw8V9fOdx/TWfWPtI8tQBjdX/7tlchRGsEBxUvIK5Jqy/el7
 GegZ4F+mQVAFesceV1QTbfhM/yKptjlrtM1RR6mtbzxZEdyUpupF0OXQ2yl3WK0KLD
 3L52nJgigWdVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5BDC257D9F;
 Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Date: Sat, 26 Dec 2026 11:33:06 -0600
Subject: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900: Add
 Aislpc R36Max panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
In-Reply-To: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chris Jean <gaarai@gaarai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=1077;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=i5YjeLUU/pDtIMI1iDZ+zFFp8O4a91J+wNisxgk8g4E=;
 b=hBpMB2oIPDCm5cuvVtqjauY8JFa9ZMQqWUvrVOt9onmjUW5Q+fEgUqB8JjDprjFQgk+JqVi76
 fVVSpFImivSAA1Hp1hzMR3xbXm4eeHrFK3zEkkcq9C8ZIva09k9wGRo
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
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
Reply-To: gaarai@gaarai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Jean <gaarai@gaarai.com>

Add the compatible for the 4.0" 720x720 Sitronix ST7703 based panel of
the Aislpc R36Max handheld game console.

This patch was prepared with an AI coding assistant (Claude Code,
Claude Opus 5.5); see the cover letter.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
 .../devicetree/bindings/display/panel/rocktech,jh057n00900.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/rocktech,jh057n00900.yaml b/Documentation/devicetree/bindings/display/panel/rocktech,jh057n00900.yaml
index b05f3e8cfcd4..b6eb20487fea 100644
--- a/Documentation/devicetree/bindings/display/panel/rocktech,jh057n00900.yaml
+++ b/Documentation/devicetree/bindings/display/panel/rocktech,jh057n00900.yaml
@@ -20,6 +20,8 @@ allOf:
 properties:
   compatible:
     enum:
+      # Aislpc R36Max 4.0" 720x720 TFT LCD panel
+      - aislpc,r36max-panel
       # Anberic RG353V-V2 5.0" 640x480 TFT LCD panel
       - anbernic,rg353v-panel-v2
       # AYANEO Pocket DS lower 5.0" 1024x768 IPS LCD panel

-- 
2.53.0


