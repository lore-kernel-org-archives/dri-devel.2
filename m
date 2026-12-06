Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A76606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMq7EmDD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A99D810E1A0;
	Sun,  6 Dec 2026 18:49:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55A0D10EA4D;
 Sun,  6 Dec 2026 18:49:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD6CC414AA;
 Sun,  6 Dec 2026 18:49:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796582974;
 b=Rdytl/d8b/s6+tiPtotKNqjv06mOgI+7UxGnB36CtMPPdhITZ6a3/0cT1YeOxBYKo+9Z
 DQidXc/Wp3hI69JIfK7pQRxwNxUekap9HohIBk33oJFkkM1/hnLHPvHU0l4g4ATWhaF86
 EYR4w0HpIJMizRKOOEPzHW58S69vRO183fDrTqNTHakUbGsu9lhGtf52B939703/lkrx6
 n+zhBarFlnNMQ3Lg6q6Dtc17wh0rk2G1tau+x4WsLXcVuWThdSeWNk+H4ycsUZieODDd0
 N+paXPDCFisD1aCuiGo8KyJCm/i4cejZ8YkybgnZBJ8NBMevaMRRCHZfU2OAKn/t3VQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796582974;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3UMB6Vq8Q+Rcsmx9zs3egXuFhjNQbOal24l96AQOvAY=;
 b=EPydzqIjjh1zALfEVUKrdMGi0kgTFX49J+0lx5lme3PC5t3BrxLwkS4j3lcyI6Re8WlW
 RpGhFsED24vyIetKI26um/vg0EyNcJZfulAHgJA0ZAkosCGnbM8NvbVg9p1ikDuFvbDW1
 fLDJ3mLov/W8gCe5l65sACp+v/V/xlbsEJKxSiTiQzgKUEwtC20LlQ+rm/3s90hqC0b5z
 SIHqIOh/HW0r/FWlIxRjAgiISvq2g9kr0PEIwdvKz45p/zMXpOXyRjfoPMGgtcMlOzrMZ
 IV16LyVg1Gg+qRhosO1n2c6WMjZNjQKNJkANMX1Z+LI+VfSOqYrEIhq+2+d7wNOCWKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3365A1F0092B;
 Sun,  6 Dec 2026 18:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796582974;
 bh=3UMB6Vq8Q+Rcsmx9zs3egXuFhjNQbOal24l96AQOvAY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=EMq7EmDDfRitYvyAf6IMgGul56E07+QmKUC2SoFPZOv2Fa7Exn9ge0FDA37wNJrzx
 ClASDMQEZ9nQ0+9wPEIfwQQ9+bk4eJAIhoui6O+qzWsvuIYTD0/v+FXjVj6CUEaAmH
 UYLe7udADBKustOkqS0EbKg46SNQrlxC8FB2thm26APoSRt+HkyZaSro2F+eEfJSB6
 vmQnuEUhNKrPcLrsoO7ugpKUtEKD/sSsbw7ra9CHU0KHrulTYJu0UpkSpZsZyyzWR/
 OZDigWSAF8OHj4gA8+5FySXu3vDHlK0Cj1iUQJRj+w1EmuldqRTYLK21rl/Ajh4m9l
 Cg1qwqGP4jheg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A1F8B50860;
 Sun,  6 Dec 2026 18:49:33 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 19:49:14 +0100
Subject: [PATCH] drm/msm/a6xx: Fix unused upper rail bits in GMU dep_arc_votes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-a6xx-gmu-dep-arc-votes-v1-1-6613b5f90478@gmail.com>
X-B4-Tracking: v=1; b=H4sIACmuFWsC/yXMQQ6CMBBG4auQWTtJqaYLr2JcDO0PjolAOkCaE
 O5uxeW3eG8nQ1YY3ZudMjY1ncaK9tJQfMk4gDVVk3c+tN4FllAKD5+VE2aWHHmbFhjLzV0TQhK
 4jmo8Z/RazvHj+bet3Rtx+d3oOL4FP6KtegAAAA==
X-Change-ID: 20261206-a6xx-gmu-dep-arc-votes-a403de6dae0b
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796582973; l=1717;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=9ijhvkaaMJRYWPZFMMdZehB9Ts6GxFobezzbB9W0Yto=;
 b=ZgCE4LBc8xizg+3c02XMUWn6vkicJXB3h16gmKPNDrLIX/hIYai2gq0Cn8YgFtbCACojnrDiI
 ZSmYc1aYM6/C7KgV8EK/IlOFDSHjusxYmGB39BgxnbC8ylexJGEn9Hr
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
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
Reply-To: gollusciolorenzo@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

In a6xx_gmu_rpmh_dep_votes_init(), unused upper rail fields above the MX
index are populated with (0x3fff << 14), which sets bits [27:14] and leaves
bits [31:28] zero (0x0fffc000 instead of 0xffffc000). The top 6-bit rail
slot in bits [31:26] therefore encodes 0x03 instead of the unused sentinel
0x3f.

Use GENMASK(31, 14) so all unused dependency rail slots above the MX index
encode 0x3f. Targets with a BX rail continue to overwrite bits [25:20] via
FIELD_MODIFY(GMU_BX_MASK, ...).

Fixes: 06cfbca0e1c6 ("drm/msm/a6xx: Share dependency vote table with GMU")
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Verified on Qualcomm SM8750 (OnePlus Pad 3, Adreno 830v1 / GMU v5.1.25)
against stock SM8750 KGSL vote encoding; HFI perf-table ACK err=0.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index b595da86f..d49cf9fd7 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1868,7 +1868,7 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 			return index;
 
 		/* Construct the vote */
-		votes[i] = (0x3fff << 14) | (index << 8) | (0xff);
+		votes[i] = GENMASK(31, 14) | (index << 8) | 0xff;
 
 		if (!gbx)
 			continue;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-a6xx-gmu-dep-arc-votes-a403de6dae0b

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


