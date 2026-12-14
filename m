Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990AA606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAGo2KPh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E26310FAC9;
	Mon, 14 Dec 2026 22:07:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E57510EC67;
 Mon, 14 Dec 2026 22:07:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50069609D1;
 Mon, 14 Dec 2026 22:07:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797286061;
 b=Z6GrA/2nkbyFCrJgHvb2vm6Chrope69/9u5hi0c9F1JHtz+1FkQt8m4CC5kBm4nUE1DO
 D85mbiV0QmRx/GzrG2AJVe5uVOLimTR56BXyKBuzoTa7pRGjns44ZbiMl1aUC2Oxv8Rzl
 +xSxprvSS6Ev+yDp9P1tVlgkMjCwxlolCXlVd9lIlvv0T8LSRgoeOo1RW4d5HtpdSsFh0
 +XuOYVcmM6ufuCzytX4sFzUPdE+NeS4wNfpdCV/gT2H4C7+cy4+8cYL/HKC33427Vv4xd
 6mShtdiXwVK6PWTu5PRjLtqye4tjdpaxcBJhBfSNSp+Pi50oayOUM9jjDvzSQu6fB1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797286061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
 b=GZqR5+znBUWoeHsEN77DwW7OMiLj7XoAYgf0UJpn/mgTUH8apuq+IW2l8Gx6JMZ6OpUA
 Mj768YNzT2q/Tdvt5gvnDkQIA/mXxrD5KnWTLlqrhdeEHWyWoULtSRGg+56t2qdZWawDh
 ugjg6NucTIeiteXNcmOmmCqHoQjis7DNLIRV4fKWXFQeuJMPN241WRq9hf3lj2qMBkfg5
 kshuS4tYgO2wNiQiplAaGI4lsUxT903CR4iY0o+DL72beCdlz7w86iqIN1KDC8uU2cD0U
 tiyTRJe5Nqh2h+pvcBhiQcSorC0UNibQL9fRH7ZtAX4ZaMotdz+BJMrwyCdqlKLNOsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 79D771F01565;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797286061;
 bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=QAGo2KPhIzabEIU1eDNZ9+0LUpcPuuF5vloijdSRqHRPuUMtesa4l1UJaYf0LiDHj
 8SOGC68xTi8J112TDhKtharbGKIfNarUPodIm+bTeTdmofC63FoxBYDjShn6OExKRr
 fJYmOeGCLCuYY2O8v2F6K5mpTWofVoM1ROC1hxAacBGxhRspr/hU8yJruICCG4jC97
 pHxonf+3BgR0R5TIgbuOj0Zv8eqP+OFU2XCGLIq6Nnfdmls8li7cvDCreWZ4VAJ+Vn
 pPMLqX9R1XRvnf8eaFSMpe7St+uspdBGNqhoRRtDQ2Vei9Jke7gkfh5qIE34kSBl8p
 ttJD1NqHd+Y8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 016BA53D79;
 Mon, 14 Dec 2026 22:07:40 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 23:05:19 +0100
Subject: [PATCH v5 1/4] drm/msm/dp: clear REG_DP_AUX_TRANS_CTRL in
 msm_dp_aux_reset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-drm-msm-dp-aux-resume-v5-1-335e447a02e4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286058; l=952;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fJaehFNouKqkkXvtu/zXv5onlS81+Lrgyrgf3MBigHQ=;
 b=p9mEnizEAg6KmISLDTPJEBRd/Z7KT32m604ZhCMGTGA0NssxdejcRvL3mc5Zh3IYAbOzTTrgH
 /dJOn/gU4eeD9FXcJcmvxTJ8TRMF7VgyV7J+LPUmS7kYkYuhUURRAlv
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

msm_dp_aux_reset() pulses DP_AUX_CTRL_RESET without clearing
REG_DP_AUX_TRANS_CTRL first, which can leave stale transaction control bits
latched across an AUX controller reset after a failed or aborted transfer.

Clear REG_DP_AUX_TRANS_CTRL before asserting DP_AUX_CTRL_RESET.

Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index b52393dcc067..c48e19f0b632 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -76,6 +76,8 @@ static void msm_dp_aux_reset(struct msm_dp_aux_private *aux)
 {
 	u32 aux_ctrl;
 
+	msm_dp_write_aux(aux, REG_DP_AUX_TRANS_CTRL, 0);
+
 	aux_ctrl = msm_dp_read_aux(aux, REG_DP_AUX_CTRL);
 
 	aux_ctrl |= DP_AUX_CTRL_RESET;

-- 
2.56.1


