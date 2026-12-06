Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3690606A33F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRLmc5Gq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19C1F10EA5D;
	Sun,  6 Dec 2026 19:30:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FC7710E9D9;
 Sun,  6 Dec 2026 19:30:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4FAA961850;
 Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796585422;
 b=jpLrgo8GS24GbGukE9pe+o5zPhsnqrVSL8E7TEliMgWzdxwb4Zxix5/KreqqsMaVYkzq
 Wr+8nkJDkOjhBXsadpIu/BatEZtkYJPBkeXPZU2pX7yy+2nXTdC2mLNmo5T2HmSzIkhC3
 ClGfOEH5Eg+qQQlOqDT54HXxwFQk7I1Nwm87ceBvhMNS8Aus91FwQd3dszFLMTHwky627
 JvYn8NXWZyuJPCJ/TpMT6UN7dEnR6Hc4QiLdLlR7+QiUUile4kvTfd5aeNCMKFg7l8kJB
 6+UXrQ5Bk/2RU87BJwPXe0gNRSNagIfOcc7E8uz0imtjGSReJ6KsYXrVbRbhUEWcTpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796585422;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
 b=sGCBSOiunP0ayuOPwySv0UwGdRjk3qslCUUE/wKtrzOLwgOLy70p4v1NZ2ZzyaCxud/z
 4JddE9AQ45SXUj5o5vb3hM3XeY0mDFunEn8XJpXAItGVvm/rZpneJ5rW2eIVWH2ss9UD9
 eqm3YOFEIm1sx0u0oreG9eIa3wZ8vwOPrwLRImCHVkatdmYV2r9NdDrfHOcqKGgsBNmo2
 3QJ4mTZyosTNnKBIx2jKXjGyuYbBY/Zwi/cufgx8kEzmV2uxIuNVCW1LztZXV779eZrsf
 9S1fsQk7tu53SSGPGpzNzIlWHdapYJaobOimPn8OZfLU2G3zWwY/4nr0pMb7HRpE4tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2F5C81F00A07;
 Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585422;
 bh=6D2OMlDZnqWvXCfNu8fMgQlU7N9n11gxSfQG3PHiwQI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aRLmc5Gql6uXkCiROop4xziwHIrJYhxIbzsz/bucH7FroULBM6AaFkJUwepLy8XUJ
 ME9vMeIJJNWdZw5yZrc0+wkUs95VRKR7pnvducM0SdrBzQfM7+/AII9MVqhd8LLtGl
 r7VW0zTaJv/YKTW8j/gD0LcyLHwiotgJE7gSeUoPHY5XvpW83QYKh15hsdgYa5TejZ
 jIzLO7dt+++A9bS2FsOAfPLtgAmacXI4anKVoM0fanS0P5BBinZv6OUV2ZYx6O3Clm
 T/qr7Y+gB9R4HFiPnOIB+gPr2Dn8H7ln8ttrx4DdNe7VvA3l8SgjGqvaEzyc0QgvuP
 27K1OsU1+lrbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B829B508A6;
 Sun,  6 Dec 2026 19:30:20 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:18 +0100
Subject: [PATCH v4 1/4] drm/msm/dp: clear REG_DP_AUX_TRANS_CTRL in
 msm_dp_aux_reset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-1-d5de744e8e45@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585420; l=952;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fJaehFNouKqkkXvtu/zXv5onlS81+Lrgyrgf3MBigHQ=;
 b=Sc5OCdUBMYcVqo0lnz3tHVRh0f6usYEO0ry3aOH1Pt/fzXbY78aPbMhz00HyamAQ1C+TUfOo/
 no1Rn3h8HZLD6UvXdUpSsYXMUd907Nw/QXiqsCHS1z3Wn8Te0/7v7Mv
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


