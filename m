Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ADF606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7tlLrHk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 803C010E9FB;
	Sun,  6 Dec 2026 19:30:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5E8B10E624;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5193343BF8;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796585422;
 b=HRqQtSYvkzl0jyyzoL3x7Byvwr5WfqBpEhWwvMYi9cH2T31kl48xK9h4QW/4o5VO1G3d
 QH/9331ATaWQ2CeQ3wmcKlidtggktCMIE6rc5dzkCuUsqlq2rMtMITmVX+GfsvQfc3q2T
 Wn3puyCP0t1wNXcSwaHytfeliZGT+pM8RDaJgrkFks2dj4X1tHHUYANDzzVmrn2nYM49X
 cDdDU4E76p62/S6pR6i61JSYSOR/LbCLYMGfd3NFsNxBtsCTVq4MBXnuqiYeBy7hCKNp7
 1kuHZtcJdX9y83vATSoKWAQCFmTh/Y6wEHsoECEsQJ8ON/7ZcshjbNWu2O18AIOJYyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796585422;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qOrW5B0+cQFZ9he8t6GMEQD2zE6gPiw2uyRjt6Ej8u0=;
 b=U6gTHcLwxqGkIyk6UGrKAU0xuOMLn2CioEdyfhO8q7HmSH5gcWmRdWIr1Wj9fKtdvFA9
 J4DDKZQrFy3vqPEqIRkKf6MDpdyT0gzXlvFl9AIrmfs0y/1jiAlG8O76U1PO1lHPyosw/
 sookKGWw/qsMUz828UpkQtAkXT1SIPZMREt/WrYr/1U0tvfVdI68qUfoaj9Pl4RQ87gPh
 q77IqKUDZVwe0ZfWE72O5+HEwIdHkCp8h9tImeO0KGlmlW4R9kHHg4G84g3Lm1HF6n2OC
 Ki2VkoDa2M3S0UH3Xln7Df0VNGHD4/R1hno8dtjQjQdd7P02UWxN3svg2ES8OWdNwNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 83CAC1F00A12;
 Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585422;
 bh=qOrW5B0+cQFZ9he8t6GMEQD2zE6gPiw2uyRjt6Ej8u0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=a7tlLrHkxjrSEttF4S0IEJ3r2Yqxd5i4bHBZo628OVzkjRy/UMcpjV2+vURet/XXj
 msz+wd0k0VCUUchOG7K9w8ovhz4ww+dfxNjKOYGhncitGPs4yE4o0OwGlVQE/4SOq6
 BZO6uyHC8xzefkMoaxlz/cSZXbf0B3pSyIxrJuyttzt6ttDHvSqynwx/ZsZdCjvgsn
 ckTQaW/48KNflbJjX/XTm+qICxIbSiiuQshCBuAvhaOIYz4KzUnEyB75GUe5vtxnKC
 6qgSy8/N/pDlVxxZWipLPfz4ZbUwLp38paVXFEKC3N/FIkWz8s+FSFvPZD6sE+ZRIM
 0DRVLRtZIpN6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1755A508AB;
 Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:20 +0100
Subject: [PATCH v4 3/4] drm/msm/dp: allow AUX reset when internal HPD is
 not used
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-3-d5de744e8e45@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585420; l=1999;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=2Z3RfzRZHinJpz+/k+nLxBFv/lsbv45XQ/6A4c9DJQw=;
 b=AUMsFZd4EXizRnfXboZQfNb3v0vBUflqU8RWt1pqMCsqIVSWpHEZF6jvoOr8GDMJxQPlp23JB
 3iWyav1Yh7cC3y1XBNf8i1/zPuqqUu4sCSCTlXN/lWkHWalSVYlh0R4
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

msm_dp_aux_transfer() only resets the AUX controller after a failed
transfer when msm_dp_aux_is_link_connected() returns true. However,
msm_dp_aux_is_link_connected() inspects REG_DP_DP_HPD_INT_STATUS, which
always reports disconnected on eDP panels without internal HPD wired and on
DP ports driven via an external HPD bridge (drm_bridge_hpd_notify()).

Introduce msm_dp_aux_should_reset() to allow resetting the AUX controller
on eDP unconditionally, check msm_dp_aux_is_link_connected() when internal
HPD_CTRL is enabled, and otherwise fall back to aux->enable_xfers.

Fixes: 0b324564ff74 ("drm/msm/dp: reset aux controller after dp_aux_cmd_fifo_tx() failed.")
Fixes: 542b37efc20e ("drm/msm/dp: Implement hpd_notify()")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index f16717fb328c..5ef67b93173b 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -118,6 +118,17 @@ static void msm_dp_aux_disable(struct msm_dp_aux_private *aux)
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
 }
 
+static bool msm_dp_aux_should_reset(struct msm_dp_aux_private *aux)
+{
+	if (aux->is_edp)
+		return true;
+
+	if (msm_dp_read_aux(aux, REG_DP_DP_HPD_CTRL) & DP_DP_HPD_CTRL_HPD_EN)
+		return msm_dp_aux_is_link_connected(&aux->msm_dp_aux);
+
+	return aux->enable_xfers;
+}
+
 static int msm_dp_aux_wait_for_hpd_connect_state(struct msm_dp_aux_private *aux,
 					     unsigned long wait_us)
 {
@@ -422,7 +433,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 				phy_calibrate(aux->phy);
 		}
 		/* reset aux if link is in connected state */
-		if (msm_dp_aux_is_link_connected(msm_dp_aux))
+		if (msm_dp_aux_should_reset(aux))
 			msm_dp_aux_reset(aux);
 	} else {
 		aux->retry_cnt = 0;

-- 
2.56.1


