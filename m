Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0BF606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C/SY0MwF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q6GmsLoW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BB8F10EC9A;
	Wed, 30 Dec 2026 18:34:55 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF2B110EBE5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:41 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQLcb2536675
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p6Dta30N2ORgnGJM1Vm9y+0Q9iPsLaQglPJIfTB5NaM=; b=C/SY0MwFJJ/wAPeu
 1NW852vAxpY4FVElifBwCOhjLm5xYBOMIjgVl3JKMLgNjpvW9MZbAQAxxzL2OOOP
 JopOzzd1xM4QGNWS5FqkRRWd06omPWwipKhQqyew9SomsL9LHulK1iMHt8Q9iJXf
 vv4x2uWb2+AvkadHKiQ4+svv1kvUhfAsIjPDVs587uPgVbnWZtxKdXks3AOYiqip
 YnzlamJNUJODddHjSMbH5ke1H9MK1LDnErffgCm/gnoVtGdprg6H2rPbTEJwmGek
 maxjyIGoiZb8H8XDeTZc9xBPO6j47K2/Y6zhjpherqqhawQWqaQfkOHqKhxkRjhw
 ZVCbwg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt8e7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f71af31576so67511835ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655681; x=1799260481;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p6Dta30N2ORgnGJM1Vm9y+0Q9iPsLaQglPJIfTB5NaM=;
 b=Q6GmsLoWWFWCmpDVWn722y2cwzXYtHRqNODxgOPko9Ys0Vjj3sCGAmX5WJff3V048G
 O/LB+dDY54Lx5gT3Olyy50XYQ/UbDYPNBmRusGN67xzq95E3sr4tpzT8t3pLmWkzMIxV
 UCI973v968LfcCcFjttHZx/f2AvbARwCbjN657Oagw+QKaFtE1I01gBsBl+mzge8sQGD
 mkUes+J7spZp/5W1w1NPO7k2DsbHzrgkuIfNBYZECZG/4IWMeOj8ys92OMyDF8yeyXKQ
 +8lv/l9fdvhXgKDlXoEKDj+GE79a+nAdeFd8mwE3JktUcd+UC4FvQBAdO7jnv7xjf/H4
 4bPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655681; x=1799260481;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p6Dta30N2ORgnGJM1Vm9y+0Q9iPsLaQglPJIfTB5NaM=;
 b=cjWtw54Y+oz6DQ0llF3Q2L6Zs9fTqmGjt/JTC997OndfCVt9pajpPZQcO2KI6cekVs
 xHQ+OarYhO96zDre9b5abjSZr/Z4//sZ5p0zeMPLmgz0penR4VVHsf/mZGkosGl708ZF
 dTv/WKj79bhUBT6iAHoue+kHUbP/6ng2dAbgPP5AVsbfhOnYJApHZU+JRBLTqrt+gbh4
 m+hdM3HMW+KqJV1iaQpuAS2JEErR7AtOPbXlGe/lFGeoXxCtKSEGUMV8QreNgBFfRT1E
 lky9C8iAsOvCvpPyYwi2mgzKi8MBMxghgGQrAPHTfqSABu4OW1b01CclOp3SgLgRb8iQ
 ViZA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFzsq0wFhM0dpoV/FsItwzBibRZMbUGKY6xpcKF5wFdaW2VP7CSQC+bpfJF33dAsP+WRfYy36H9Rg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEk45xEe1ojEH/OG27QB/A51VX0xoEwJD8pUT7g1T5WiHGMzE+b
 suIQySQH7XoXMGzV+jUqSzXyiWgYF95kI5KXzsfEQWxh7BLtmWdKa3CaZ8dQW81YeG0zMQ3aQJz
 PuDYDHMOlvMDtRRXDbiTiyiTOXSt590MQPtRR2qQBF3sTCqt0DEURQnCHd5W336CsETyq0fo=
X-Gm-Gg: AZFdTZfMaCtY7Nd8gWPVJu1SLFwkRQZ6AZ4iBgwkPY4DBaAXqE/QiWFDJSkkPtm5304
 nIJ0E8kBIXRBIVcsLXLI6G4W/LxEbHyAZ4XIsGvm7OkEnONy8BaqTEACGQdnVNkpM1ViyNx3aEP
 ZOP/+zzFLybAQe2OMOoRGFVrsbbT/6GHvcMWBLF39txBrA66EvuFT+TNoF+r0G+jIkyevPRGzmO
 B/n8HYhKxS9dEys3LxgFX8fS0ctgY1VPa5NGWjJvjbxcXX3B1xS4YeF/+tgUtqXGyRrYeGSANy/
 x+1OAm2c46bwPGZjTo9r+VEC9JsxOdE+f9u64aeNVdr7djLRMyt9sYm4FlLb3XcEtmh8Zsqo/QC
 WJ2tonVIsISeMDGOkcz2hyDwSl1YmBUgZ9PDPeKPXS40R6QEMzsc69PKigYX78nBM3cYqX3b1pv
 Dq340myRGGc7tU6xT/T2Cm
X-Received: by 2002:a17:903:4405:b0:2f5:9eff:3ed0 with SMTP id
 d9443c01a7336-2f772371814mr198666975ad.46.1798655680518; 
 Wed, 30 Dec 2026 10:34:40 -0800 (PST)
X-Received: by 2002:a17:903:4405:b0:2f5:9eff:3ed0 with SMTP id
 d9443c01a7336-2f772371814mr198666685ad.46.1798655679923; 
 Wed, 30 Dec 2026 10:34:39 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:39 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:47 +0530
Subject: [PATCH v3 11/15] drm/msm/dp: sequence FEC and DSC with stream
 startup and teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-11-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=20251;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=P1cgK2sFQFNKfQFdcHmwd9VfeKLUP4s3tTGNz0zRKFE=;
 b=7nYSHM7EtokQ1yYCdSrl+s/DLb/J/xNtDo7piqnukPniKFyVmB+cOZIknKWORioDmdDl6rPrd
 Tl8F73Td1U3Dgu1CnbfpWzPnoHZog9jQWVo4FqPfRd9mmeJ0k+Ajluh
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXzNAfO5EoOY3U
 huBzXqcXPAXpdX0qWx3Bnkk6NErf3u8MoM/e4cTVs3cbfGryIZFR9h3GC2q9A7R/cM7pEK10DRz
 XVAYSn52dHvvrYcwfeievdmKOz91ImE=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b354ec1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ShCq0P3gahL9UO30wM4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: XI5QC3rhr5IWH_mPnjpVypr2aeIQuNKR
X-Proofpoint-ORIG-GUID: XI5QC3rhr5IWH_mPnjpVypr2aeIQuNKR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6wDy3P6l+Yro
 seICQwks+deDvTfmpOEv6pY1dsb/IavcqyRMJiVCeTHAyAbbth61q7iiDxeGopO5iO3cOMCA0pH
 PugwzTfnPyBxw/E7pgreN3eSlRHAs3SHJwu4p/7DpD4hepjXXxF2H+saHZjT4E26G5cvHlTSL35
 HxH1pFEZKyI3MsY9bmJYF6E9wG9KjUW4eQ62qjRfByC3h/AQP2FxESXKk6zxNnJWBS2TCO0DR6Z
 9wjGLz7tQkMy/b9lA2ZHZyvjvwaAoh4xnWc+YjP2YPcmcHYg6kFvI+hRGJQgRsFDZ6dEzyEWGqa
 9T5VZAacPMj5JFuDTyrSQHSVeGOPe1JNifeXuoy7C1PF8Z4v3nyMR3kghWOHr2KmInUgNNXHRbz
 OLM5kpClaSBRzDaQ+G+gAb97tw2FLS/q6XN2Zu8kbCQQsiQALBvkD6hNNrDcSz5UgN3tydW1vIf
 SZpEZltzzKeiBWJB4Ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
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

A compressed DP stream requires FEC readiness before link training, source
FEC after video starts, and sink decompression only after the sink detects
FEC. The current stream path instead clears source DSC programming and
never performs the FEC sequence, so a checked DSC mode cannot reach the
sink.

Advertise sink FEC readiness before training. Program the source PPS, DTO
and compressed transport depth before calculating transfer units, then
start source FEC after SEND_VIDEO and any MST payload update before
waiting for READY_FOR_VIDEO. The compressed path cannot depend on that
indication,
because its DTO is configured to operate without it. Poll for sink FEC
detection and enable sink decompression only after it succeeds.

Track FEC readiness and enablement separately. FEC belongs to the shared
physical link in MST mode, so keep it active while payload streams come
and go and stop it only during main-link teardown. Account for the MST FEC
payload fraction in rate-governor calculations.

Recheck the committed DSC mode against the trained link parameters to catch
rate or lane fallback. Propagate retraining and stream-start failures, and
tear down source and sink DSC/FEC state on failures, link maintenance,
disable and unplug.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 200 +++++++++++++++++++++++++++++++++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   5 +
 drivers/gpu/drm/msm/dp/dp_display.c |  81 ++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_display.h |   1 +
 drivers/gpu/drm/msm/dp/dp_reg.h     |   2 +
 5 files changed, 272 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index d69bb59fe6ae..e2dc9cdd570c 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -122,6 +122,8 @@ struct msm_dp_vc_tu_mapping_table {
 };
 
 struct msm_dp_ctrl_private {
+	bool fec_ready;
+	bool fec_enabled;
 	struct msm_dp_ctrl msm_dp_ctrl;
 	struct drm_device *drm_dev;
 	struct device *dev;
@@ -631,6 +633,8 @@ static void msm_dp_ctrl_config_ctrl_streams(struct msm_dp_ctrl_private *ctrl,
 
 	tbd = msm_dp_link_get_test_bits_depth(ctrl->link,
 					      msm_dp_panel->msm_dp_mode.bpp);
+	if (msm_dp_panel->msm_dp_mode.dsc_enabled)
+		tbd = DP_TEST_BIT_DEPTH_8 >> DP_TEST_BIT_DEPTH_SHIFT;
 
 	config |= tbd << DP_CONFIGURATION_CTRL_BPC_SHIFT;
 
@@ -1975,6 +1979,94 @@ static int msm_dp_ctrl_link_train(struct msm_dp_ctrl_private *ctrl,
 	return ret;
 }
 
+static void msm_dp_ctrl_stop_fec(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value;
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	if (value & DP_MAINLINK_CTRL_FEC_ENABLE) {
+		value &= ~DP_MAINLINK_CTRL_FEC_ENABLE;
+		msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+		msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+		usleep_range(1000, 1100);
+	}
+
+	value &= ~DP_MAINLINK_CTRL_FEC_SEQ_MODE;
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+	if (ctrl->fec_ready)
+		drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_CONFIGURATION, 0);
+
+	ctrl->fec_ready = false;
+	ctrl->fec_enabled = false;
+}
+
+void msm_dp_ctrl_stop_dsc(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel)
+{
+	struct msm_dp_ctrl_private *ctrl =
+		container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	/*
+	 * msm_dp_panel_disable_dsc() writes MMSS_DP_DSC_DTO* in pixel_base,
+	 * which must stay clocked; skip it when the stream pixel clock is
+	 * already gated (e.g. a repeat call from off_link() after disable()
+	 * has turned the clock off).
+	 */
+	if (panel->msm_dp_mode.dsc_enabled && ctrl->stream_clks_on[panel->stream_id])
+		msm_dp_panel_config_dsc(panel, false, ctrl->mst_mode);
+
+	/* MST owns per-port decompression and keeps FEC until link teardown. */
+	if (msm_dp_ctrl->mst_fec ||
+	    (!ctrl->fec_ready && !panel->msm_dp_mode.dsc_enabled))
+		return;
+
+	drm_dp_dpcd_write_byte(ctrl->aux, DP_DSC_ENABLE, 0);
+	msm_dp_ctrl_stop_fec(ctrl);
+}
+
+static int msm_dp_ctrl_start_fec(struct msm_dp_ctrl_private *ctrl,
+				 struct msm_dp_panel *panel)
+{
+	u32 value;
+	u8 status = 0;
+	int ret, i;
+
+	if ((!panel->msm_dp_mode.dsc_enabled && !ctrl->msm_dp_ctrl.mst_fec) ||
+	    ctrl->fec_enabled)
+		return 0;
+
+	ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_STATUS,
+				     DP_FEC_DECODE_EN_DETECTED |
+				     DP_FEC_DECODE_DIS_DETECTED);
+	if (ret < 0)
+		return ret;
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	value |= DP_MAINLINK_CTRL_FEC_ENABLE | DP_MAINLINK_CTRL_FEC_SEQ_MODE;
+
+	/* Retry after a possible collision between FEC enable and video blanking. */
+	for (i = 0; i < 3; i++) {
+		msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+		usleep_range(900, 1000);
+		ret = drm_dp_dpcd_read_byte(ctrl->aux, DP_FEC_STATUS, &status);
+		if (ret < 0)
+			return ret;
+		if (!(status & DP_FEC_DECODE_EN_DETECTED))
+			continue;
+
+		ctrl->fec_enabled = true;
+		if (ctrl->msm_dp_ctrl.mst_fec)
+			return 0;
+
+		ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_DSC_ENABLE,
+					     DP_DECOMPRESSION_EN);
+		if (ret < 0)
+			return ret;
+		return 0;
+	}
+
+	return -ETIMEDOUT;
+}
+
 static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 			struct msm_dp_panel *panel,
 			int *training_step)
@@ -1987,6 +2079,15 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
 		return ret;
 
+	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
+		ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_CONFIGURATION,
+					     DP_FEC_READY);
+		if (ret < 0)
+			return ret;
+		ctrl->fec_ready = true;
+		ctrl->fec_enabled = false;
+	}
+
 	/*
 	 * As part of previous calls, DP controller state might have
 	 * transitioned to PUSH_IDLE. In order to start transmitting
@@ -2284,6 +2385,8 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 
 	phy = ctrl->phy;
 
+	msm_dp_ctrl_stop_dsc(&ctrl->msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_fec(ctrl);
 	msm_dp_ctrl_mainlink_disable(ctrl);
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
@@ -2307,6 +2410,15 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 
 	msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
 
+	/*
+	 * Clear the hardware FEC_ENABLE bit before retraining so the
+	 * re-enable below is a genuine 0-to-1 transition; mainlink_enable()
+	 * only touches RESET/ENABLE and would otherwise leave FEC_ENABLE set
+	 * across retrain, hiding the edge the sink needs to redetect FEC.
+	 */
+	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec)
+		msm_dp_ctrl_stop_fec(ctrl);
+
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
 
@@ -2316,10 +2428,31 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 
+	if (panel->msm_dp_mode.dsc_enabled &&
+	    !msm_dp_dsc_fits_link(&panel->msm_dp_mode,
+				  ctrl->link->link_params.rate,
+				  ctrl->link->link_params.num_lanes,
+				  ctrl->mst_mode)) {
+		ret = -ENOSPC;
+		goto end;
+	}
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
-	ret = msm_dp_ctrl_wait4video_ready(ctrl);
+	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
+		ret = msm_dp_ctrl_start_fec(ctrl, panel);
+		if (ret)
+			goto end;
+	}
+
+	if (!panel->msm_dp_mode.dsc_enabled)
+		ret = msm_dp_ctrl_wait4video_ready(ctrl);
 end:
+	if (ret && panel->msm_dp_mode.dsc_enabled) {
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+		msm_dp_ctrl_stop_dsc(&ctrl->msm_dp_ctrl, panel);
+		msm_dp_display_set_link_status_bad(panel->connector);
+	}
 	return ret;
 }
 
@@ -2847,7 +2980,7 @@ static void msm_dp_ctrl_mst_calculate_rg(struct msm_dp_ctrl_private *ctrl,
 	u64 pclk = panel->msm_dp_mode.drm_mode.clock;
 	u64 lclk = 0;
 	u64 lanes = ctrl->link->link_params.num_lanes;
-	u64 bpp = panel->msm_dp_mode.bpp;
+	u64 bpp = msm_dp_mode_bpp_x16(&panel->msm_dp_mode, lanes, true);
 	u64 pbn = slots[panel->stream_id].pbn;
 	u64 numerator, denominator, temp, temp1, scaled_target_sc;
 	u32 x_int = 0, y_frac_enum = 0;
@@ -2856,8 +2989,12 @@ static void msm_dp_ctrl_mst_calculate_rg(struct msm_dp_ctrl_private *ctrl,
 	lclk = ctrl->link->link_params.rate;
 
 	/* min_slot_cnt */
-	numerator = pclk * bpp * 64 * 1000;
-	denominator = lclk * lanes * 8 * 1000;
+	numerator = pclk * bpp * 64;
+	denominator = lclk * lanes * 8 * 16;
+	if (ctrl->msm_dp_ctrl.mst_fec) {
+		numerator *= MSM_DP_MST_FEC_PAYLOAD_DEN;
+		denominator *= MSM_DP_MST_FEC_PAYLOAD_NUM;
+	}
 	min_slot_cnt = drm_fixp_from_fraction(numerator, denominator);
 
 	/* max_slot_cnt */
@@ -2943,8 +3080,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
-	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
-		msm_dp_ctrl_link_retrain(ctrl, panel);
+	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl)) {
+		ret = msm_dp_ctrl_link_retrain(ctrl, panel);
+		if (ret)
+			return ret;
+	}
 
 	/* stop txing train pattern to end link training */
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
@@ -2966,6 +3106,22 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
 	ctrl->mst_mode = mst_active;
+	if (mst_active && (panel->link_info.rate != ctrl->link->link_params.rate ||
+			   panel->link_info.num_lanes != ctrl->link->link_params.num_lanes)) {
+		drm_err(ctrl->drm_dev, "MST link changed after bandwidth allocation\n");
+		ret = -ENOSPC;
+		goto stop_dsc;
+	}
+
+	if (panel->msm_dp_mode.dsc_enabled &&
+	    (!msm_dp_ctrl->wide_bus_en ||
+	     !msm_dp_dsc_fits_link(&panel->msm_dp_mode,
+				   ctrl->link->link_params.rate,
+				   ctrl->link->link_params.num_lanes,
+				   mst_active))) {
+		ret = -ENOSPC;
+		goto stop_dsc;
+	}
 
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
@@ -2976,7 +3132,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ret = msm_dp_ctrl_on_pixel_clk(ctrl, pixel_rate, panel->stream_id);
 	if (ret)
-		return ret;
+		goto stop_dsc;
 
 	/*
 	 * Set up transfer unit values and set controller state to send
@@ -2994,7 +3150,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_ctrl_config_msa(ctrl, panel,
 		ctrl->link->link_params.rate);
 
-	msm_dp_panel_config_dsc(panel, false, ctrl->mst_mode);
+	msm_dp_panel_config_dsc(panel, panel->msm_dp_mode.dsc_enabled, mst_active);
 
 	if (!ctrl->mst_mode)
 		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
@@ -3005,21 +3161,35 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
 	if (ret)
-		goto err_pclk;
+		goto stop_stream;
 
-	ret = msm_dp_ctrl_wait4video_ready(ctrl);
-	if (ret)
-		goto err_pclk;
+	if (panel->msm_dp_mode.dsc_enabled || msm_dp_ctrl->mst_fec) {
+		ret = msm_dp_ctrl_start_fec(ctrl, panel);
+		if (ret)
+			goto stop_stream;
+	}
+
+	if (!panel->msm_dp_mode.dsc_enabled) {
+		ret = msm_dp_ctrl_wait4video_ready(ctrl);
+		if (ret)
+			goto stop_stream;
+	}
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
 
-	return ret;
+	return 0;
 
-err_pclk:
+stop_stream:
+	msm_dp_ctrl_push_vcpf(msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
 	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 	return ret;
+
+stop_dsc:
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
+	return ret;
 }
 
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
@@ -3044,6 +3214,8 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_fec(ctrl);
 	msm_dp_ctrl_mainlink_disable(ctrl);
 	msm_dp_ctrl_mst_config(ctrl, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 8db5f714519d..51f1338ce67d 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -12,6 +12,8 @@
 
 struct msm_dp_ctrl {
 	bool wide_bus_en;
+	bool plugged;
+	bool mst_fec;
 };
 
 struct phy;
@@ -26,6 +28,7 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stream_id stream_id);
+void msm_dp_ctrl_stop_dsc(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
 void msm_dp_ctrl_push_idle(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_push_vcpf(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
 irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
@@ -66,4 +69,6 @@ int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 			     struct msm_dp_panel *panel);
 void msm_dp_ctrl_mst_timeslot_setup(struct msm_dp_ctrl *msm_dp_ctrl,
 				    const struct msm_dp_mst_slot_info *slots);
+
+void msm_dp_display_set_link_status_bad(struct drm_connector *connector);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d5b35d7c99e9..50ca2e886d4b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -12,11 +12,13 @@
 #include <linux/phy/phy.h>
 #include <linux/delay.h>
 #include <linux/string_choices.h>
+#include <linux/workqueue.h>
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/display/drm_dp_mst_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_panel.h>
+#include <drm/drm_probe_helper.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -98,6 +100,40 @@ struct msm_dp_display_private {
 	size_t pixel_len[DP_STREAM_MAX];
 };
 
+struct msm_dp_link_status_bad_work {
+	struct work_struct work;
+	struct drm_connector *connector;
+};
+
+static void msm_dp_link_status_bad_work_fn(struct work_struct *work)
+{
+	struct msm_dp_link_status_bad_work *w =
+		container_of(work, struct msm_dp_link_status_bad_work, work);
+
+	drm_connector_set_link_status_property(w->connector, DRM_MODE_LINK_STATUS_BAD);
+	drm_kms_helper_connector_hotplug_event(w->connector);
+	kfree(w);
+}
+
+/*
+ * Marking link_status BAD takes dev->mode_config.connection_mutex, which the
+ * HPD IRQ thread and the atomic commit path that call this already hold (or
+ * nest under dp->plugged_lock / mst_lock in a way that would invert against
+ * it), so do it from a work item instead of the caller's context.
+ */
+void msm_dp_display_set_link_status_bad(struct drm_connector *connector)
+{
+	struct msm_dp_link_status_bad_work *w;
+
+	w = kzalloc(sizeof(*w), GFP_KERNEL);
+	if (!w)
+		return;
+
+	w->connector = connector;
+	INIT_WORK(&w->work, msm_dp_link_status_bad_work_fn);
+	schedule_work(&w->work);
+}
+
 struct msm_dp_desc {
 	phys_addr_t io_start;
 	unsigned int id;
@@ -767,6 +803,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		return -ENOTCONN;
 
 	/* Serialized by modeset lock or mst_lock. */
+	dp->ctrl->mst_fec = msm_dp_display->mst_active && msm_dp_display->mst_fec;
+	/*
+	 * dp->panel is only used for initial mainlink training; MST streams
+	 * carry their own dsc_enabled. Clear it so a prior SST DSC session's
+	 * flag can't leak into FEC_READY sequencing for a non-FEC MST hub.
+	 */
+	if (msm_dp_display->mst_active)
+		dp->panel->msm_dp_mode.dsc_enabled = false;
 	if (msm_dp_display->link_ready)
 		return 0;
 
@@ -783,7 +827,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
 
-		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		/*
+		 * Hold off msm_dp_hpd_unplug_handle()'s link_params reset
+		 * until training finishes publishing its own result; it takes
+		 * the same lock, so this just makes the two mutually
+		 * exclusive instead of letting them interleave.
+		 */
+		scoped_guard(mutex, &dp->plugged_lock)
+			rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			// TODO: schedule drm_connector_set_link_status_property()
@@ -792,8 +843,21 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	}
 
 	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
-	if (rc)
+	if (rc) {
+		/*
+		 * Only this call trained the link from scratch (no other
+		 * stream is active); undo on_link()'s clocks/PHY/FEC state
+		 * instead of leaving link_ready false with them still live.
+		 */
+		if (!msm_dp_display->active_stream_mask) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			if (dp->link->sink_count == 0 || msm_dp_display->mst_active)
+				msm_dp_ctrl_reinit_phy(dp->ctrl);
+			else
+				msm_dp_display_host_phy_exit(dp);
+		}
 		goto err_pm_put;
+	}
 
 	msm_dp_display->link_ready = true;
 
@@ -872,6 +936,7 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 	msm_dp_display->active_stream_mask &= ~BIT(msm_dp_panel->stream_id);
 
 	msm_dp_panel_disable_vsc_sdp(msm_dp_panel);
+	msm_dp_ctrl_stop_dsc(dp->ctrl, msm_dp_panel);
 
 	msm_dp_ctrl_off_pixel_clk(dp->ctrl, msm_dp_panel->stream_id);
 
@@ -2041,6 +2106,7 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 {
 	int rc;
 	struct msm_dp_display_private *dp;
+	struct drm_connector *connector = msm_dp_panel->connector;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -2050,6 +2116,8 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+		msm_dp_display_set_link_status_bad(connector);
+		msm_dp_display_unprepare(msm_dp_display);
 		return rc;
 	}
 
@@ -2132,7 +2200,14 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 	if (dp->link->sink_count == 0)
 		msm_dp_link_psm_config(dp->link, &dp->link->link_caps, true);
 
-	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+	/*
+	 * msm_dp_irq_hpd_handle() takes this same lock around
+	 * msm_dp_ctrl_link_maintenance(), which touches the same FEC/DSC
+	 * and clock state as off_link(); take it here too so an HPD IRQ
+	 * can't run link maintenance concurrently with this teardown.
+	 */
+	scoped_guard(mutex, &dp->plugged_lock)
+		msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
 	if (dp->link->sink_count == 0 || msm_dp_display->mst_active)
 		/* re-init the PHY so that we can listen to Dongle disconnect */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index d086a0010e06..b3b1a47de2e7 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -21,6 +21,7 @@ struct msm_dp {
 	bool audio_enabled;
 	u32 active_stream_mask;
 	bool mst_active;
+	bool mst_fec;
 	bool link_ready;
 	unsigned int connector_type;
 	bool is_edp;
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 2e3403bb0d5d..ba8afc1017b4 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -139,6 +139,8 @@
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
 #define DP_MAINLINK_CTRL_ECF_MODE		BIT(26)
 #define DP_MAINLINK_CTRL_MST_ACTIVE		BIT(8)
+#define DP_MAINLINK_CTRL_FEC_ENABLE		BIT(12)
+#define DP_MAINLINK_CTRL_FEC_SEQ_MODE		BIT(22)
 #define DP_MAINLINK_CTRL_MST_EN			(DP_MAINLINK_CTRL_ECF_MODE | \
 						DP_MAINLINK_CTRL_MST_ACTIVE)
 

-- 
2.34.1

