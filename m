Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ACA606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oe88YN4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qm/X8Zr4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE8B210E9F1;
	Sun, 20 Dec 2026 13:39:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF06910E9F1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:43 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9pYkI151815
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=; b=Oe88YN4mrao+slje
 iOFBgK0WlcfW7HTC+MKuFdODjZWBWikMQGSZ7ngC6GI2EZzeeILCgVAFsFP+mqhy
 SzRWc1mBML2X44WPrIkj3ACuA55I3rOxTeBbWcQr884yu4pK5t3JySYHkkfhgBWg
 /rLyRKyFyoMrxoTuXANyCoYEnrdQxw1NBGYxc2+JXi8hB8ZSTeHdYqdEfElGwC/4
 0fF/Di169NICvSzJ1tABcmwD0qirxjkvhEgYURbNnDVXUmELfqJvu/P/e2fPBjED
 N+VprxOQtWzZNZuY9LxRLPUNCgzVFLmP6CxHvzOZMEZ3+OZF2Xx4WxWp/TdW7pHE
 JQsVqg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7mv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b9b995a7dbso714761a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773982; x=1798378782;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
 b=Qm/X8Zr4szz3dQkrY2qWtKfKXVfFBAkO0xK7e6JSt8z6ZMjDzdVMU4rkB4utooMqvJ
 L7JHfjbp6IMMOxzGPQL3OSNQb7+ruJ2uDMNeJFlUA3HDLJ7BjzfS8uqF4w6rACVYNmlf
 rD6g2h8B3W/z7/z0Iipp3BL/JCM1MYuqLYm1FwL076i2CYhnD/tx+NBlpo2Z+Zd4fWo4
 6ysZ5RVSOONuJrW1igW1zgIe4qRXeb6fbzfW8THEuiHeZMavenAdSBAKIyWl0BEnP0Q2
 +EGNtQmcBrmgaX49nbm2R78Kq82Yh+QCk3AI/Cfq4wUfZEGf8rtWdy+SB2OpUm2SLyhb
 AoAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773982; x=1798378782;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
 b=Jgci6/sYRdxzpEIEtriBGFdmouhTFrqOiAZjj9CrGQgJXp3WAX1WK3kzi8BgrmN9Ka
 MpjrgykLIJNhcqVMGDpqLAtk+YIPjOFx132QgvAZo3VvMRJNstI2emo+hpGpyH0qp1V5
 6FZkZBxxQC6aAn8qf3tnZoq7HyKFtcKa796GAEs7D+aWWeHf4HpNC8eqt2IVMSiKCWjy
 Nq9AZLqck5uP//gpm90sv1BWnWFOuo032tgguYmnHAHqQ2jSdWQS3GPFwG6LbhhnEEI3
 ziJofynuxKbn/yg5WukvobEE0UtRbvqPX+00tHP2rA/83ejlOGZjGQSfJ88U3yU7a41W
 b8Jw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLUj9vfdAXKCtghl9KuhSzwzKY8hIMiALfSVxTxhDcHyrHF+Sf0GqaTa4aRcvbnnfrZClEhf0JB0Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE4cV59oYFGCCTDSiiCZbl6n6Ju2dSEgKLtiiZK3Wc8cj3dNdbd
 rZH5Ai+5WtXO4w+dr9B1NQewGhs/kKEC+Oc72rVTPo4wnAWiPeY0fhR6OiJme+crhI7S+2RMHc1
 TXHN/BKZ3kcTLqtd5R/PLa4xlezeHIIq98oHB+216XhfUmPd5rnbK6nQ11DZLIJsHgWEJXgbVhE
 M+yfE=
X-Gm-Gg: AZFdTZdU6nuUR/DrhWoyDBgHb9oNPEpl5AKSLg4ZiIFC2drsXwTnVBLBIu6PZ1/hQZR
 uBgiRLjKgvFX0JZsgv7oSYErnFgNGP+ATfgOsZymJgfGLLiwSfqCu68LL2BeK34tj/W9jPj0923
 wIBuBa/6wgdpay34UAhUajX+KbgVgOK6BByRLpZe60A7+aePDiZpgJXbnWpHvLkxNk2wFpqrBvf
 BTvUt9EiMaIN9uK/5SeJsPx40S0HsJNGdtzgWQSgQh+xD7lb1wFIQjpOmxayyW0RMor/jij5QDy
 u2KSehJikgNCnCHRkG7SxrPsMWDQqAPNsVb+eBpMskfLbEMLFLMOsE4R9Jw1+xdubeSJcFFss1w
 B0/7xQan1Px4maSg/5AhEgBH2K7pc7hixuYZrEb1kv/oYyUncbqObbyd1rjLigpccs0Pg5bew6W
 rIYb+7vAqoivAymSVQne89
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id
 98e67ed59e1d1-3b9b41e8349mr2607533a91.30.1797773981771; 
 Sun, 20 Dec 2026 05:39:41 -0800 (PST)
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id
 98e67ed59e1d1-3b9b41e8349mr2607518a91.30.1797773981305; 
 Sun, 20 Dec 2026 05:39:41 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:39:40 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:26 +0530
Subject: [PATCH v2 15/15] drm/msm/dp: clear MST DSC state before AUX teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-15-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=3886;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=NOCq+kAY0u/vNEq1nQpjCl9me/yjXq/2mqRwMPKrXck=;
 b=Wdm/sQ9yi+aum80B1KPPcKf7NuRiRd2SQ4kOTwwiiK6d+XDnyxollStWaBh00fatoEhSYV3dH
 /hRV82IrMmbDP6xVTlQwojnBA+ss1Jg7hWvoHBCCQfyJ3v2Av9UaSJJ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: Si50ZVDPytUcrh6d_BB0uj_6j9V8wKV3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX3K9Ega4DQ6yd
 QL9wrVUs3HIpEIQfWpB3RrUAAV7bGMTPkAf3qf2NcMC1WH7kUnsoTONsCOZaEbWGwW/uC6VXUCr
 Szgkb70P1lHRXpKIsMGs+Zdp+s7f82o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX8VeHM9Fr+yKW
 SxhLnl8IYZ9TvaTyXzw8azcu/yodeCR3A8EYVw9vP7AOkb9pn7E9JEZyiBKyJ302N+7Z+/7sdqh
 kpXz8UUMeDVDeVpB+ZXNvp2ikqam5UnRYXLhlGFlp263v5uH0ZQrqzdzt/LaZmOD8SxHoseyweZ
 BrFkUULiEOHAZMPPSV+nEeV7gQqxdZ1VVH3OlNI9yz2BeAcTQaEt7tnPZO2JyqDF1tcd/l7qgwz
 BuhC0VYikMd+aiw1B2utrBbN8Jat5oltXcoX/BCE0I8UqtxAYHiRzdB4ubhRH0yYlmckTChGPtj
 Y4dsgDPSv7Tt+BSXPta1Mu7N5rTtyw50xmxUWoBgwT6ZCh+BWMVUQ/VMXm41hrYNu7VSX2rpnlW
 nu/9A0fZET0/6UfCYRaCecwAP4EHnSZWWe988qdYS3qm8qbWwvO5qjZL2iKhZcrTn8MVIsd0cBr
 CWnbAY2pnBak1LXiDxg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da9e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EWRvevhUv4CkYwD6IvcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Si50ZVDPytUcrh6d_BB0uj_6j9V8wKV3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MST topology disable and HPD unplug need AUX transactions to clear branch
decompression and pass-through state. Disable the MST topology before
turning off AUX transfers, clear cached DSC state while AUX is still
available, and avoid redundant DP_DSC_ENABLE writes.

Keep physical branch decompression enabled while individual streams are
modeset and clear it only during full MST teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 ++++++++++--------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 14 +++++++++++---
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e45ba1b10091..057783cae4ea 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -508,19 +508,26 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 	dp->panel->video_test = false;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (!dp->plugged)
+	if (!dp->plugged) {
+		msm_dp_aux_enable_xfers(dp->aux, false);
 		return 0;
+	}
 
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -535,11 +542,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
-	if (dp->msm_dp_display.mst_active) {
-		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
-		dp->msm_dp_display.mst_active = false;
-	}
-
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index e054a00de5a4..3bd81810a6d3 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -609,18 +609,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
 static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
 {
-	u8 value;
+	u8 old, value;
 	int ret;
 
-	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &old);
 	if (ret)
 		return ret;
 
+	value = old;
 	if (enable)
 		value |= flag;
 	else
 		value &= ~flag;
 
+	if (value == old)
+		return 0;
+
 	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
 }
 
@@ -663,7 +667,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -1130,6 +1135,9 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 	int rc;
 	bool mst_fec;
 
+	if (!state)
+		msm_dp_mst_clear_dsc_state(mst);
+
 	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
 		dp_display->dsc_caps.num_encoders &&
 		msm_dp_wide_bus_available(dp_display);

-- 
2.34.1

