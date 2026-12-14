Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906F9606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSn76/1L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73A0610EC67;
	Mon, 14 Dec 2026 22:07:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C765F10EA53;
 Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A41434550A;
 Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797286061;
 b=gt8Zkh8WhCOh9tWvRQ0QWVgYock4R3+BOoMsDY+MHvkNKBnpqgrz0905XNHXA8xVKZKw
 AgjQJhBzsW1RC2POJ7xhn9t+DakbSFjcsxTnGnS8AWux8ZkyohIw41G6tuWtIAmhYjdoS
 6R4NHIEgkRwEGfgYV+aDC1y0mnoxOr5OdS2A659lP8OVpQYMesF7Ohzz7Ua8m2ldKOdam
 OSUFi2KM+CyTIUkMQcmZLwcsDe7awgSjtmkgLcyFyCCOsFOrcDh3TgnxVNegOZkrRnScd
 nOpyAMI0WDS5xjFs5ffYqHKhJAl/u2sDePBd/lzKRpsy4Q1hYO72mqQaQwXw3XaqbEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797286061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=aeIXG2fqOiG9o+rJz+4K7bnz6cJp2544uDKQjguKmUw=;
 b=Ro7lGyGYQFS8eGfnH7wb7bGgSADa58txSw29WzN+SfJh1uGiBMDePGBlkke+3pLecwIQ
 6uCQmX0BZcUVUePRCKXRdDf3jUof+BcBJYrqL9qld5iBXkGId22mODXVx63qUD6j02ZX9
 TeoN387uva6hYuhqxatgZVYjQIPmSeGVuUTP0V6hQjeTuEgy3+bHcX4Olgl79mOHvyt0s
 a8NDkE9YGjnp4Fe7mC6/FaJN+fRf+cN/PBeKevNaRxKylPNoe6igwwSCn8g/0wTbGZQvw
 a92t5o17iyBPzxsMdVAIpUNTiDLSdV62qjzw+9OQ0lS3QmgAxK+mlO7eIfECfJ7+nUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E80F21F01566;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797286061;
 bh=aeIXG2fqOiG9o+rJz+4K7bnz6cJp2544uDKQjguKmUw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LSn76/1LvfGAbA37Cl8UEl0rmFXCdNoQ0qjqegLBFckxtPAEKXpFrbgehE6dDYrX+
 xuVUUvaW4hCn45Uv0sRhGxa+CoPXMO9iZEP6Csd/AzndOSTWlkL9n7LukyM4ydSY8k
 Z7OncqBbWdFxPTsvGXtFlJZxfcYu0ZoCWwXxgjhTtXTx7tvKLT7vyJrOoqI8uILYH5
 Uit3k4tsiFz2fw61lr7SbnqGNWF88YKH4DB2QxTBsfUKjpuSsHlQ+Q4722fVjojI7r
 KxT/O9eBl39Z+QhL7XkppjhX1WVkJqP1+HiQ3Dg6B0mfx0B+73d+gkou3ZMmke6hwD
 KP2iza4YwKUqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 70E8553D7F;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 23:05:21 +0100
Subject: [PATCH v5 3/4] drm/msm/dp: allow AUX reset when internal HPD is
 not used
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-3-335e447a02e4@gmail.com>
References: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
In-Reply-To: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=2724;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=h3UrH4HyiORW0YZpowRs5Wmyx5j8n6mcSQdv7kS6OTc=;
 b=K6jnwSyVyafj+7mPKj+IBFaDR0gWVG9LjjBh0Z4D1sZ8D/O8GbSyxTlqJ1mA4eIR/IPx79y2i
 bfbFZaD5YNRBAIeTgkceJeHmVm1kpdr1phQeOF8gkB58SFaOAmMV/vB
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/msm/dp/dp_aux.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index f16717fb328c..41586c634b82 100644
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
+	return READ_ONCE(aux->enable_xfers);
+}
+
 static int msm_dp_aux_wait_for_hpd_connect_state(struct msm_dp_aux_private *aux,
 					     unsigned long wait_us)
 {
@@ -395,7 +406,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 	 * can end up with long timeouts if someone tries to access the DP AUX
 	 * character device when no DP device is connected.
 	 */
-	if (!aux->is_edp && !aux->enable_xfers) {
+	if (!aux->is_edp && !READ_ONCE(aux->enable_xfers)) {
 		ret = -ENXIO;
 		goto exit;
 	}
@@ -422,7 +433,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 				phy_calibrate(aux->phy);
 		}
 		/* reset aux if link is in connected state */
-		if (msm_dp_aux_is_link_connected(msm_dp_aux))
+		if (msm_dp_aux_should_reset(aux))
 			msm_dp_aux_reset(aux);
 	} else {
 		aux->retry_cnt = 0;
@@ -514,7 +525,7 @@ void msm_dp_aux_enable_xfers(struct drm_dp_aux *msm_dp_aux, bool enabled)
 	struct msm_dp_aux_private *aux;
 
 	aux = container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-	aux->enable_xfers = enabled;
+	WRITE_ONCE(aux->enable_xfers, enabled);
 }
 
 void msm_dp_aux_reconfig(struct drm_dp_aux *msm_dp_aux)

-- 
2.56.1


