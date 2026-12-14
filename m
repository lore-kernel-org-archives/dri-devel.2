Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C317606A326
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngni8ygI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C33B10EC04;
	Mon, 14 Dec 2026 22:07:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9ABC210EC82;
 Mon, 14 Dec 2026 22:07:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BFFB612A1;
 Mon, 14 Dec 2026 22:07:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797286061;
 b=utPrUO+Lhy0waUQjPad7Q1vayGfFZwg60Xtw9XRmcJrU31lmunoC9egx6/0v8GDAxhvV
 uJM8/Yeav/XtvfgvcFXqlUMamqDpkGS9Mo1RcgK8/osrHcfget2OxSqQ2scu+VWHel9MW
 pLZF9obpmbphgDA8LumdaLKbTpT4NV837hEpdFe8NYMTAK+1SLUyi30t4PGlAa4bn/TmZ
 +szR34JVHYfhFarsesujNKtwZdwVN620arGfKi+LEzfuiK0GqV2zPqAUXB+wQcVXNa8Ct
 7hBF9Mp8lx2ZKC2k1sdOMnkj7MJZMHSI3s+lsxBZDsvwLtxs6Ym4gltekNpXR3SFXqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797286061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=q1nlIjDNA4k4DfbVHGIGIAcLnAR/2xoOCQ+BE6TC6QM=;
 b=xw35Slzy1e6u5XlSSpFxdKBFvpleaJHBd7/gFX3eFUT8U0absTK0hm6Mj3/mOmNQ7VPR
 z7Wf0qCMrTz9YqhUOSDC0u7K4HGnzIMBdgsNBCPxFGXL8upF0+JJAEJ/Qqq9jnCY0SfIc
 nwfCxIU/1IV0Lcf7yXvfjMSMwalpiOCI/3GgUrsEPdh1wYzCwSQHzmtH55xSLbJUlQtch
 i9VZ0GRwBqSj038pXYXR6ZzHOCat/45siG9mvNRcUGLjO2c+Fy32jE+XzASmr7yBDmFOL
 b++dqwE4/GySTJ7kcSvyZz+9x7+bIwKj+Y93PN4LAvFBXJLrmXG+2QD8IGrkj4lnMKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2AE771F01564;
 Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797286061;
 bh=q1nlIjDNA4k4DfbVHGIGIAcLnAR/2xoOCQ+BE6TC6QM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Ngni8ygIfsJ78uzgRuBUVz3GcqTFGui25slgh4JTm+NMXuYKz5ivm670c0gLjcX1R
 oqzzipJPGApn3rwSjm1X8v9th0HIk13JHhBrMOuYh8HmSbWm59S0JROg++G6dnjZHo
 LeDmgqfHrOPZB9RByR86teWXxteU+cyZ1/cWDBsjNsBwaP5JgnhF5JXs/TyF5WyWSa
 x0Kqi1CkdxI8oP9G4wl60wpoATnCz5QA99jfSuhEX4G4YUsUEayDRcAZFvlttxWsGy
 ow4DtDW6z8I2EyCbrw63bP8YIT7gpHaN1BL4jgn/Stvh8OolWHCW1P3pHeOciS5I1a
 B3MSvGvzM1+6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A677A53D83;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 23:05:22 +0100
Subject: [PATCH v5 4/4] drm/msm/dp: reset AUX controller on hardware
 DP_AUX_ERR_TOUT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-4-335e447a02e4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=1436;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=E2pqEOCM4F4OEmdwENQcwZT9Dr9yzFVjJWB4rvfuB7s=;
 b=oc3lh15+Lf5jMCYT/nxaAXOBDGrbDFcCQrg4n2e94OirnMOYObs0CrcSoUD30rY0FMG+zEys+
 fXlfLE66b45CA5IoDY4m9ScbklqEPY15nrJmY/hOqPQNSPs3E+STfrm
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

When an AUX transaction ends with a hardware timeout interrupt
(DP_AUX_ERR_TOUT), msm_dp_aux_cmd_fifo_tx() returns without hitting the
software completion timeout, so msm_dp_aux_transfer() takes the
non-error branch and returns -ETIMEDOUT without resetting the AUX
controller. Only software completion timeouts reset it today.

Reset the AUX controller on hardware timeouts as well, under the same
msm_dp_aux_should_reset() condition. Keep the periodic phy_calibrate()
limited to the existing software timeout path: a DPCD access can time
out after msm_dp_display_unprepare() has already exited the PHY, and
calibrating an exited PHY would write to unclocked registers.

Fixes: 0b324564ff74 ("drm/msm/dp: reset aux controller after dp_aux_cmd_fifo_tx() failed.")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 41586c634b82..caa2a3dc7da0 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -454,6 +454,9 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 			break;
 		case DP_AUX_ERR_TOUT:
 			ret = -ETIMEDOUT;
+			/* A hardware timeout can leave the AUX controller stuck too */
+			if (msm_dp_aux_should_reset(aux))
+				msm_dp_aux_reset(aux);
 			break;
 		}
 	}

-- 
2.56.1


