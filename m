Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD84606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaTqKY9k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A14E510E121;
	Thu, 31 Dec 2026 02:30:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 834A510E121;
 Thu, 31 Dec 2026 02:30:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 199156116A;
 Thu, 31 Dec 2026 02:30:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798684244;
 b=RpKD1zmBPGtRAjI/gqpzr1OzS89g+PhkSAhHi7B+qvgRaYI48EcLaKNYD4gfe4/+ka7+
 WcZO0i7/Ofe5Cdb8nY1B3LotSrtCzJ4pl+uJiCy8r8q8auxSXv2RK/aLdysFzO5cB9hMt
 WgN5oeoKklvjrU+UU6Ds0OKr+8LHf92SxfUhP6vbVB21hjPyrZqgbbd2EwZN75XdIFDGp
 gNBG9fbLKW21q96af5o4oCXnR7EMvb0dclO6CS+2SJz4XjsIPnvqo+MIkYXUAd7beisnb
 sACql1lhp8mgsjEE9nwHHIfTyzrMz/x5sm91Fg17Jup2uOUeSGGr/Pdhx3n+lDFFmiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798684244;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ZuOuCtk3Jp4qLR7PcsnFKyCqX2hdDpIxOURuwGoStOs=;
 b=SeMSabC9HrsAcu2rgHt1+j4sZ+7TZy+UfR8gFVfvVe7pXB4nsj38U97Eb1Gf1CJPSNei
 SqePJR2xE+hZ/ix50pbgz2p0PiUC7cPAjnk7gHmAyaTeEDSZf9S1XlCgkmpNDM9aTGV+b
 yA91mQbkhfpacLB8WOYKZOJmbka+2qeDTKA7QOgpXzRyB/XizQLNTzKWSDOjOAyE2ipNO
 g1q613F0ARIpKvbY+UEATPzf9E/cOEnChOdRM2qSrK7bk6Qnn2gDEMWQpsuDWZvSwmP/7
 G2WtT4XwELJvr3WovQBPAvz6vZeiJpmja7A+mP6zleXVQ5TxWe7IgAUIWLoEKSGUBLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5132E1F000DA;
 Thu, 31 Dec 2026 02:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798684244;
 bh=ZuOuCtk3Jp4qLR7PcsnFKyCqX2hdDpIxOURuwGoStOs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=iaTqKY9k+OAtzT59fJ7UkY48RGOVrMulNKgQTqMjQI5X5lbfjcBJ2oSrzAInQGoBc
 WbwToybK1/xKtbxKwZ0zbjCHIV7q71aN6ApCDIUKVuraFUixpa0II4YIrXJn3BSzmL
 xFoFPH7EaihGjArfwAVx3yNvc0QSrp535+MOhI1che6a9ok6gjXUcMtyjKzBCGtpeu
 Ibe+rDyJ2SjjSk0UEEAsH82E8d2RVnEfYQ8lSJDfmi710lavIO+fPqBUUTYdQ+gPf3
 bBHEKbs1BwVrcolrc0DZ8ECS3mNeVP2yh5aJl22EchL4gOgUJdXTw2B1Wlkl1Sjs4x
 U66+PPmLHKryw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A801458D1D;
 Thu, 31 Dec 2026 02:30:43 +0000 (UTC)
From: Zakaria Mahsin via B4 Relay <devnull+zakariamahsin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 21:30:41 -0500
Subject: [PATCH v2] drm/nouveau/kms: fix dithering_depth property
 comparison
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-nouveau-dithering-depth-v2-1-44b3b5a0f8a1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNSwrDIBRFtxLeuK+o+dGOuo+SQeInPmg0qJGWk
 L3XZgMdngvn3B2iDqQj3Ksdgs4UybsC4lKBtKObNZIqDIKJjouaofNb1uOGipItqptR6TVZbCd
 za42RvTI1FHsN2tD7LD+HwpZi8uFzHmX+W/83M0eOsmmmSbGOqb55zMtIr6v0CwzHcXwBU638u
 L4AAAA=
X-Change-ID: 20261230-nouveau-dithering-depth-5bf95ffc7df3
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Zakaria Mahsin <zakariamahsin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798684243; l=1458;
 i=zakariamahsin@gmail.com; s=20261230; h=from:subject:message-id;
 bh=oFnvBaAY1UzSOv8zh84EZB7LHUA28NF/Ol2M+xv48QQ=;
 b=oAkGNyMkgHePc6FNhEcp1+3BTX9zLNHMJ5vV0uRxo7gcM/ImR7M+JOWOsQbVboW0PB6hqpsQg
 Y76kNyAhP/9BNq3wDZFPCZmnatzT8/eNuT8iDz35Elief/SEuJy66uS
X-Developer-Key: i=zakariamahsin@gmail.com; a=ed25519;
 pk=WukH/6OoGhMOIA/gLTqU78a8g33CbROoxyCWwJGYQuc=
X-Endpoint-Received: by B4 Relay for zakariamahsin@gmail.com/20261230 with
 auth_id=2057
X-Original-From: Zakaria Mahsin <zakariamahsin@gmail.com>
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
Reply-To: zakariamahsin@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zakaria Mahsin <zakariamahsin@gmail.com>

In nouveau_conn_atomic_set_property(), handling of the dithering_depth
property erroneously compares val against asyc->dither.mode instead of
asyc->dither.depth. Fix the comparison so updating dithering_depth works
properly when val matches the current dithering_mode.

Fixes: 616915ec7629 ("drm/nouveau/kms: subclass atomic connector state")
Signed-off-by: Zakaria Mahsin <zakariamahsin@gmail.com>
---
Changes in v2:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://lore.kernel.org/r/20261230-nouveau-dithering-depth-v1-1-c44bbd060d74@gmail.com
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29fcd..435cda0ef 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -195,7 +195,7 @@ nouveau_conn_atomic_set_property(struct drm_connector *connector,
 		}
 	} else
 	if (property == disp->dithering_depth) {
-		if (asyc->dither.mode != val) {
+		if (asyc->dither.depth != val) {
 			asyc->dither.depth = val;
 			asyc->set.dither = true;
 		}

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-nouveau-dithering-depth-5bf95ffc7df3

Best regards,
-- 
Zakaria Mahsin <zakariamahsin@gmail.com>


