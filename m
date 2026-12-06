Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF08606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=how3jVHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FA2910EA35;
	Sun,  6 Dec 2026 19:30:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACD6A10E99A;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4AB78437F2;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796585422;
 b=KFfzNiNsxuyp2Wqck4fgWcyYxckZ4QWczQa6+mAIsjZt/r5vDPzRGBhqPlWZqJaVg8zq
 T1lMeIjgTJR+6S5UqgWSbjpJYFFAExngNlNHm37mVc59ZVbBG7hgSW9AMTfpr5jUkKzwT
 9WW+Af5ROk/TWmdc+yqvvVYforQJRhbJ3TKViwWIqYtH2hgm748HJXGU4oCBdlzP4pUtg
 qo3kufUmaDdeciJYWJqiGCmDosu2ftp72TiNYh004Krra0zzfpllgU+95z8prnKtx8xud
 xT/ZLKKdiIKAoUZucdNSimUgKWk8vHJ3N0zwkEBWGb7ETQG6EiRy9UUjBcT+1KGDJIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796585422;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=0/+ZcQq+NxmfpfAGzgZkKh+eBGMbCouEgKf/SgkQkmY=;
 b=09Ebo07hjtHUtZrz8WeItetSb2gkYalr+aybjOww+hOCV1ZAuOvFGgixPC6m2cLOx1kn
 I65lJLqfjjRI/pFbeNgy5iEJQV/SiYOXUvLbjaSwWj+ankE+W98tUM+pEWjjxZ+z3CZZa
 mzzuPURXGnXcR70y8sfGn4Z0FijzqCR4bwqgFgVPpgTYq1tPaVfwZoEfSAUjp7N2Lk9MX
 x9AYiXylCtm9abpdv3JD4SWOhppS3fPeZ2rFDxDz3JKPcYFlPuO2L3ow5E5lIMFA75ts7
 o+3chPLcQz/nWaZQTnbxrp+sW7Ygz3mWEJV2KRwcOQgPUEk4el8xv8OYUDlSNgKmItg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 580691F00A10;
 Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585422;
 bh=0/+ZcQq+NxmfpfAGzgZkKh+eBGMbCouEgKf/SgkQkmY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=how3jVHx9MrycH+dzxYZiF85uKpSgItO4wab+wjz0yWsWbrXsSzo4brCBvDKOu+G+
 f5il2cnaUVDfrSC/JRgIG9nHweuwtyBJxi4muQZkBGRJf8avAVpxP+nMArGNbI+X0g
 xIttrd7eAuU5RzBR7QlLnXDQtOP6MVKZMiSC5/amLRk05Lh+v0a5d//nFR6BrsH8Au
 Oud1lSJAUQbfZqiu3/2qhufom2Z01kkdtVnraWRWtj5IGCk+sK+slKQVBi5D6avzZd
 eHNWrq32T2u9x3xiP+7ph10StIwbIhRGosy79W63zv3SZ/g9wpW+kAzJag3MK6qiu9
 GJU+wO6HLcJ0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E0C1B508A7;
 Sun,  6 Dec 2026 19:30:20 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:19 +0100
Subject: [PATCH v4 2/4] drm/msm/dp: manage HPD_REFTIMER across AUX enable
 and disable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-2-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585420; l=3289;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=DLL4Ppm+iIzKcAAWZxVdd3p7Ro0MMEn0+KRAzPNTPh8=;
 b=w9vZGrD3MkQs1903VR4jqAtpyFQ4tdxePTeT0tLvJ5/T/9hn3wv9T+3S9MPrl4tYdiS1hQgqi
 UGqJvq56Q0MCTO2duGMlSr6c+k7AUhp5+K4eUlA0TqBmRCoq9FzS1nM
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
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
Reply-To: robertijtsma@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robert Ijtsma <robertijtsma@gmail.com>

DP_DP_HPD_REFTIMER_ENABLE clocks the 1us reference timer used by hardware
AUX transaction timeouts as well as internal HPD debounce. Currently it is
only enabled in msm_dp_aux_hpd_enable() and cleared in
msm_dp_aux_hpd_disable().

On platforms using an external HPD bridge (such as Microsoft Surface Pro X
/ SC8180X), msm_dp_aux_hpd_enable() is never called, leaving the reference
timer disabled after runtime PM or s2idle power collapse. Conversely,
msm_dp_aux_hpd_disable() runs before AUX host teardown and stops the timer
while AUX transactions may still be issued.

Since msm_dp_aux_init() always precedes msm_dp_aux_hpd_enable() and
msm_dp_aux_deinit() always follows msm_dp_aux_hpd_disable(), move
DP_DP_HPD_REFTIMER_ENABLE management into msm_dp_aux_enable() and
msm_dp_aux_disable().

Fixes: cd198caddea7 ("drm/msm/dp: Rely on hpd_enable/disable callbacks")
Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index c48e19f0b632..f16717fb328c 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -90,7 +90,11 @@ static void msm_dp_aux_reset(struct msm_dp_aux_private *aux)
 
 static void msm_dp_aux_enable(struct msm_dp_aux_private *aux)
 {
-	u32 aux_ctrl;
+	u32 aux_ctrl, reftimer;
+
+	reftimer = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
+	reftimer |= DP_DP_HPD_REFTIMER_ENABLE;
+	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
 
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 
@@ -103,11 +107,15 @@ static void msm_dp_aux_enable(struct msm_dp_aux_private *aux)
 
 static void msm_dp_aux_disable(struct msm_dp_aux_private *aux)
 {
-	u32 aux_ctrl;
+	u32 aux_ctrl, reftimer;
 
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 	aux_ctrl &= ~DP_AUX_CTRL_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_AUX_CTRL, aux_ctrl);
+
+	reftimer = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
+	reftimer &= ~DP_DP_HPD_REFTIMER_ENABLE;
+	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
 }
 
 static int msm_dp_aux_wait_for_hpd_connect_state(struct msm_dp_aux_private *aux,
@@ -599,12 +607,6 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 {
 	struct msm_dp_aux_private *aux =
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-	u32 reg;
-
-	/* Configure REFTIMER and enable it */
-	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
-	reg |= DP_DP_HPD_REFTIMER_ENABLE;
-	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
@@ -614,11 +616,6 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 {
 	struct msm_dp_aux_private *aux =
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-	u32 reg;
-
-	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
-	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
-	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, 0);
 }

-- 
2.56.1


