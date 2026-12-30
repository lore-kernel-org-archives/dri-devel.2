Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD27C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmLSOA/n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh1q6B3B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A28B10EBE5;
	Wed, 30 Dec 2026 18:35:26 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33A2710EDBD
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:35:03 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIRDeR3624559
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=; b=gmLSOA/nDS4o4rIy
 La96CpCz5nqlfbL160R4I9KzFSTDKCC0Q8zGGHyNAu+/mySl9UA8kcBZtDWmNDQd
 UfsQIJVSafoklpynEDkgLYseCmzgVC9RobNGm0ABjv4ph7IsfkdzvR60TzHKAEeR
 ojNU2RVesJ96HiHuBNREto3sDO5YbF4N5k2nEEby5HO/A77u1H3TjotFbt841z4/
 H7S76s2hPzHscOHgBoQWaP2qMCpG+G1ntgmpeZflqKW1ezt77GD4/076KdX2qH/e
 vBNnMnBgBsXJRjwTp+Z2e6fqypT4fxqqKI70fIy3xYfXyOrguSPJ04gOU+M0P6SG
 RaKpDw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hqje-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:35:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f586c53ab6so71352705ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655701; x=1799260501;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
 b=Mh1q6B3BB1t8V+/WFxj423LhV0vrRLoGAkhMG/ML2u7etCD9UDc1b1y8ZnH4gEyHuF
 HYQ6jn3wfjZk4y8siVFzNuPRHygxf+eoLoJwo7RBlGQvxBgoN3sEneAsJR8K1IKFO04C
 caMC3pbGQfaCxHxK9x+5qkaouuRpwZVHalHvJMCosylqc+qrK+LgUK9mZDzytzolKiPP
 CDSAtUeC3nNR1x2k/cdwtY8st4wryPh5s3WDCawSL4HcezArWEswyT/dXL9zoUeYw01b
 Uewo79lwn+8o8+x+X70fDASruOXwYFXVSPcT/7GWKVTOXHoyVKc9UobppiywFoe8WWkE
 nBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655701; x=1799260501;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
 b=Cel7eN9E1ZdVn/NMJb+i/hK315kx1TC79gd/0sdc1kdfLk0jFMSkDV2QHWTo0dgxOi
 8MhXtdvkknRiNCxe5GRENOtXu4OafVVaigdfYPKZZ+hEorzvmchIaTk5sEWLxMwSNCwf
 NfebQBIQmBwP6uOdyxu6u1luE4LZs1xlUvcMu1qQuaaL/MlGvNdFDv7bdncHdigqU4GI
 cnOeF/p6lMfcfdwGHOxFy4pTTayjHK6Ta5HngsiPsjCK0X3lMR91u1DE2y0b3DII2X2O
 /S4QCJwI/R+O3b1Xc/0ukIBy3sAa6bWFUBYaKq2XAG8k1Ae3gchMk24EYPeAGL1nya+h
 /Yiw==
X-Forwarded-Encrypted: i=1;
 AL+hErHB993Drjj0b6vlqMHzDWA8/49g5lovb0zsIJFmlU0czuzI2zPo0KGzqaBH438P8yDBSzDxIZo9Iz0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE65t3L6F5BsbjROLr5dKpjGFb8nzAt+N97ZRdZxcmTvFqS9lV/
 zJyZaGKRa0PJaTzv0H18XeYHP4bDzuNcU+3L89nHPTsARnx+lZd30HMDxAHlk7eBakVL+D50oo4
 5NC079Gr+Khz5GDf5Gd+kxA1sSShOxOmoHuKP39bdXuH7cyEgga5p3rfXKa3lfWhvTwv/j6o=
X-Gm-Gg: AZFdTZfyWdBn1eG/Hmo7wJoTJubQNsYhIzR/6HLCkmrL4kzIyBRiF3GAuxG6iJz8Czd
 2zeYJaICt+laYM6vU8sPHIHKp1xKJmG1Ewiq5xf/qUj5Quxo63eR3P76zz4GcQW++JLMuIeHbmJ
 CZdVPWTwZ6+GoXJXUfXd3aLMWSCQxTgXv+Et4ZMunw5ImEpgpEXm7pYS8AHxw2bpVTrlNWzldoL
 H2/h+NDNL+sgfLobA0Oo9LwaTAvhcfyo6eiNMBbUrL1Wk9ifEENqRBSUOfIPe2dRnB2ZQhPnVhT
 LBbSJQG9ule2WS2JnEbjXw8G27YltAK9Rh24KwhdpUfMMhYlwjRi++8aYWZO+TAtYsy0mLEFYjE
 SmIqx2UxDOmhSTw6Iv8nt3v/gsdnhnNFTbel5TWzAgfGCU2yZkeof4YQa7bD2gLJDSbc4xbSgZn
 C9bCXzmbnfqCGi3vXrYElI
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id
 d9443c01a7336-2f772129431mr197300955ad.37.1798655700728; 
 Wed, 30 Dec 2026 10:35:00 -0800 (PST)
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id
 d9443c01a7336-2f772129431mr197300645ad.37.1798655700080; 
 Wed, 30 Dec 2026 10:35:00 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:59 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:51 +0530
Subject: [PATCH v3 15/15] drm/msm/dp: clear MST DSC state before AUX teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-15-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6392;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FUGlRY17omq8RtRO+fbOtnsACGR82AE0pA5DEDvRrKA=;
 b=xBkJMUiD3uF2TcdiMWZhBBJcWxXxx3/E02b2UAiLJUGJ5mrL3j6WtdyKIJMQHezSdh2xseOGL
 xFvpxwJMFPXAKpE5IPsUB58qU2lt0pvQs6im1qwpefAFtg/9gYOB4MW
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: JKfGw28x4cDKSBbQVm6uKBYFojabVuiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX7cABSMXoNRf/
 6iJcoNhCjZx1ot12wT4OeNFENdwQCnKH33X9OIqUYvuEBgvzDptChG4Db+WTTwRgHy/5+7n/gNf
 a+6667QXAA3eMWDH5uXTFZDR9JkMpMQ=
X-Proofpoint-ORIG-GUID: JKfGw28x4cDKSBbQVm6uKBYFojabVuiN
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b354ed6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=O8rkq3X0JvQfXlpbtD0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXxbiMB9bjcxgg
 pd64Mj9ACCxaPf1n687wLlP1IQ2OCgj52741WhhqGTEJ+DTxYfSkPPhAnUyD0+pA2uPBH30QODz
 ugn/MgR+W+A0welO+ZOXS69uy+jIIJoE9KCzS1+O6YhVtzER+JnxETmURf4VhIsTFNJw8ZpNv4R
 2F46y/TE0V9OU3TFfeP2VIuH05KAInhaie816egY37v2B4eb9BdMjgS2+vFj0tZTifARFv/jyT3
 BDIuK5jFY++eXn53ia4CLwxXWi7IhhLCFblaEasRGQVJFvp/N1vkriwac4Kpw97eJ6QIWqL3Hf+
 6UeCACB4U4S3vGyCBw4y02NjqVWp+oAaeucuOBtjJdghOR6CKkpOitNTNdTva2ynAk1ZJortVQS
 YFvdSzYrPyaJx7SQ1obRuiMUFkIlfQFZ1bxRvOj13zTz5let3CwJU+2DhqZcqn6FDj8a0akkV+C
 jBQHgpGWh+z6jo1260Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 drivers/gpu/drm/msm/dp/dp_display.c | 25 +++++++++++++++-------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 42 ++++++++++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bbbabe2dc588..6a110f98bbe4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -560,19 +560,33 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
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
 
+	/*
+	 * This handler only runs on physical unplug, so the sink is already
+	 * gone by the time we get here. Disable AUX transfers before tearing
+	 * down the MST topology so drm_dp_mst_topology_mgr_set_mst()'s
+	 * DP_MSTM_CTRL write (and any DSC-clear writes) fast-fail with
+	 * -ENXIO instead of retrying against a dead link for seconds.
+	 */
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -587,11 +601,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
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
index b45b9445e1a8..c0ca50930860 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -662,18 +662,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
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
 
@@ -716,7 +720,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -958,6 +963,7 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 	struct drm_connector *connector = drm_atomic_get_old_connector_for_encoder(state, encoder);
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp *dp_display = mst->msm_dp;
 	struct msm_dp_panel *panel = msm_dp_mst_panel_from_encoder(mst, encoder);
 	struct msm_dp_mst_encoder *mst_enc = &mst->mst_encoders[panel->stream_id];
 
@@ -965,6 +971,26 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 
 	msm_dp_display_atomic_post_disable_helper(mst->msm_dp, panel);
 	msm_dp_mst_set_decompression(mst, mst_enc, false);
+
+	/*
+	 * msm_dp_mst_set_decompression() deliberately leaves the physical
+	 * branch's own DP_DECOMPRESSION_EN set across stream teardown so a
+	 * sibling stream sharing that branch AUX doesn't see it toggled off
+	 * and back on. But once this was the last active stream, no sibling
+	 * is coming to turn it off later: msm_dp_mst_clear_dsc_state() only
+	 * runs on full unplug, not on an ordinary DPMS-off/suspend that
+	 * leaves the hub connected. Clear it here instead of leaking it on
+	 * until the next hot-unplug.
+	 */
+	if (!dp_display->active_stream_mask && mst_enc->dsc_aux == mst->dp_aux &&
+	    msm_dp_aux_is_link_connected(mst->dp_aux)) {
+		int ret = msm_dp_mst_dsc_update(mst->dp_aux, DP_DECOMPRESSION_EN, false);
+
+		if (ret)
+			drm_warn(dp_display->drm_dev,
+				 "failed to clear physical branch decompression: %d\n", ret);
+	}
+
 	/*
 	 * The port's dsc_aux/passthrough_aux can be freed on hot-unplug; drop
 	 * these cached pointers now so a later clear-all pass can't dereference
@@ -1219,12 +1245,22 @@ int msm_dp_mst_resume(struct msm_dp *dp_display)
 	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
 }
 
+static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
+{
+	guard(mutex)(&mst->mst_lock);
+
+	msm_dp_mst_clear_dsc_state_locked(mst);
+}
+
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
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

