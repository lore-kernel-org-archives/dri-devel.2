Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA13606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eG6PQ1TW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 377B110EC73;
	Thu, 24 Dec 2026 23:46:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD3A110EC73;
 Thu, 24 Dec 2026 23:46:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A05460CB4;
 Thu, 24 Dec 2026 23:46:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798155965;
 b=jZEqvCiGx7hMVP6FN8efI5fzozbBbxYXvQyAuHqPqw7JXQUZFDedjg3dL4+T7BXzl70z
 I8vFooXXQ3HT+V8McMjDz5bUsrHtsyhcwSFBVQR18TtiPJJ1qbpFbAvfzhGR8FWFcjKnF
 Vn24hZyFvt9W09UJzTwTq7c7hvcAggVMifaENydpx/TVMPz57tBKr+7m3XCfS8g9KxN3Z
 KOw2oDOel/qji9uoqrg5UBxW909bQg/e6/VlnNlbvkuNZVsP01EzshCTEZez+91YSACuM
 Puq5zXsRocQlvLtV2uDRD5l1DQzPCwZ2A+bKNsleq4ip3NkB1bj8mAHMmybtU7ybr6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798155965;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yV9CMXbjwMsHdvMHXNe8K2stqeYd/4v9JImvAhySXlw=;
 b=hhEBmmwJCwE/kcpGqnO16pmwXqRsXDMjLPIGbNjoGVi0/TZl4yjRVLi9HUuajKuG4vRl
 zTKFJzpHPShuIEazZsCZx3fEDbjJJfOfR28wLR55BHEDa0zLWSpG6ButA5c55o3SDjMN1
 +jsiEsEiUT7slHqjN4DkQnx27Ucdh0+FhURmfdRtnGuAv2mZJYlwyJSOHWLREQFIDgHVT
 OfiTTxnNydraSx3Z8/+BCHL8UmMFFDbegJ/33q+P/0lpRvn/MNxMsHveOPl5Zclokqw9w
 jYdGoKxvkIRBYwNPwuXs0CdMJgam1s9gRuldTAshtSExW/IM4iMH8ilMGPIKzPL+VaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 299F01F000D9;
 Thu, 24 Dec 2026 23:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798155965;
 bh=yV9CMXbjwMsHdvMHXNe8K2stqeYd/4v9JImvAhySXlw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=eG6PQ1TWML/0NrGpabZa9UDV3sbcLc0yB4XCukwHK/OyfrheWl5sBL+c1J0hc4Hox
 z1pOdrq4jEwaBFBbfi655NTd2METJBeaJBgwexaI50wN4EzsEDotN37xYmn7/wqlt6
 1uIdotZ+BzoT+WY7mynURMpu+YztO8w1mh2qSOC72ssvlqG5uQhS65ooByyZ+3rfPl
 0TVGq2PgC0P9npSbfz2kONS+VWpEFfw/O7KriH9Ao8VtxjAmyym2j5Caw3WIsoM94j
 S2zUBCKfQChzqSR3c1g/4kYyIRPMycdMuTG4Emze9/Us62EVJpIdiJxc1OrAtwa0j0
 etWXYMCogCVZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A957557716;
 Thu, 24 Dec 2026 23:46:04 +0000 (UTC)
From: Danila Dergachev via B4 Relay <devnull+dderg.protonmail.com@kernel.org>
Date: Fri, 25 Dec 2026 00:45:41 +0100
Subject: [PATCH] drm/nouveau/dp: Skip zero-sized AUX transfers on all
 GSP-RM boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-nouveau-edid-segment-v1-1-9101fb741293@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAKSuLWsC/yXMQQqDQAxG4atI1g1osC68SulCza+N4Fgmjgji3
 Tttl9/ivZMc0eDUFidF7Oa2hozqVtDw6sIENs0mKaWpRO4c1rSjSww1Zce0IGwsCkU9okbZU07
 fEaMdv+3j+benfsawfV90XR+YaqgKeAAAAA==
X-Change-ID: 20261225-nouveau-edid-segment-2dede4fe4e0b
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Danila Dergachev <dderg@protonmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798155964; l=3500;
 i=dderg@protonmail.com; s=20261224; h=from:subject:message-id;
 bh=y+pKHLiqm0yVQJgJqjimI+y2WM4YMdQZPbGbbyqeMBk=;
 b=p5jhSV0JsLNlUZ/+6Bws5JsBZEptL0YSEvg4PzoULIqEN+Zj8BJB0BFDBncO5TaZFBd6XUIM8
 HUBiaexaeefBAeLoBLJoArz45MewVX3BqP9N4YaAZN7vO6J7uW1cos+
X-Developer-Key: i=dderg@protonmail.com; a=ed25519;
 pk=h+8z5TnHTwRNEhiyJa3w1aPSP921hfFLUwUKWlQQlhM=
X-Endpoint-Received: by B4 Relay for dderg@protonmail.com/20261224 with
 auth_id=1992
X-Original-From: Danila Dergachev <dderg@protonmail.com>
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
Reply-To: dderg@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Danila Dergachev <dderg@protonmail.com>

EDID blocks 2 and up cannot be read over DisplayPort when GSP-RM drives
the AUX channel. They come back as copies of blocks 0 and 1, so every
mode a monitor describes only in those blocks is missing.

A Samsung Odyssey G93SC has three EDID blocks. On an RTX 4090 (AD102,
RM 570.144) its third block, a DisplayID extension, reads back as the
base block, which edid-decode reports as

  Block 2, Unknown EDID Extension Block 0x00

and none of the monitor's 5120x1440 modes are listed. The kernel log
also shows GSP rejecting AUX transactions, 16 times during boot on
this machine:

  gsp: cli:0xc1d00001 obj:0x00730000 ctrl cmd:0x00731341 failed: 0x0000ffff
  [drm] *ERROR* DP-2: invalid native reply 0x03

drm_dp_i2c_xfer() starts every I2C message with a zero-sized,
address-only transaction that has MOT set. r535_dp_aux_xfer() sends
every address-only transaction as a write with MOT cleared, which ends
the I2C transaction instead of starting one. For blocks 2 and up that
stop comes between the write to the E-DDC segment pointer and the read
that follows. A sink resets the segment pointer on a stop, so the read
returns segment 0 again.

Commit f0ddbb1eed18 ("drm/dp: add option to disable zero sized address
only transactions.") lets a driver leave those transactions out, and
nouveau asks for that on GB202 and newer. Ask for it whenever GSP-RM is
in use instead: r535_dp_aux_xfer() is shared by every GSP-RM board.

With this patch, block 2 reads as a DisplayID extension, the 5120x1440
modes that fit the link without DSC are listed, and the errors above
are gone. Tested on the hardware above only: no other GPU generation,
RM version or sink was tried.

This bug was found and this patch, including its changelog, was written
with an AI coding assistant (Claude Code). It was built and tested on
real hardware as described.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Signed-off-by: Danila Dergachev <dderg@protonmail.com>
---
I have the hardware described in the patch at hand (RTX 4090 with a
monitor whose EDID has three blocks) and can test other approaches or
a narrower condition on it.
---
 drivers/gpu/drm/nouveau/nouveau_connector.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index ebaa29fcd..0bf762746 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -49,6 +49,8 @@
 #include <nvif/class.h>
 #include <nvif/if0011.h>
 
+#include <subdev/gsp.h>
+
 struct drm_display_mode *
 nouveau_conn_native_mode(struct drm_connector *connector)
 {
@@ -1534,7 +1536,11 @@ nouveau_connector_create(struct drm_device *dev, int index)
 		nv_connector->aux.drm_dev = dev;
 		nv_connector->aux.transfer = nouveau_connector_aux_xfer;
 		nv_connector->aux.name = connector->name;
-		if (disp->disp.object.oclass >= GB202_DISP)
+		/* r535_dp_aux_xfer() turns every address-only transaction into
+		 * an I2C stop, which resets the E-DDC segment pointer before
+		 * EDID blocks 2 and up are read.
+		 */
+		if (nvkm_gsp_rm(nvxx_device(drm)->gsp))
 			nv_connector->aux.no_zero_sized = true;
 		drm_dp_aux_init(&nv_connector->aux);
 		break;

---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261225-nouveau-edid-segment-2dede4fe4e0b

Best regards,
--  
Danila Dergachev <dderg@protonmail.com>


