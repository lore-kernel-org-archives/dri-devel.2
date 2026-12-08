Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0690C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaU5sbQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BOfJVlEP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DFE610F9A0;
	Tue,  8 Dec 2026 11:08:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8BEE10F9A0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:08:24 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8B78uR4098659
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=; b=CaU5sbQxPDbtu1cH
 2PjwOblDgRz/iYPfGS8YMq2GMXmCqc4Qtagf1G2d/VDTD3v6p1BgXm6dbKZXCiag
 TnSygtZ/G/g5EaR6gKccAPsOZZZfnB+V4AgYAFTtyN/zFo5mUHvQzfJEp+jCO7WX
 9RllAvqtEK9sAdpjFBeUfoe9V72TdqqplZIZkXyI2iEbi4Iugm/Q/F07nqDgWOV3
 fbELhh9qGLkyKkIPsHAVAlWJL2NjJGuw+FFW0Q1lsslB4pK0+B2/g3D1X6Tio3sL
 Suc2yDDMGI0of3HSOpN5sgQOLn6VeQBW6N9LIAJZy4CQ8Hgy/AwvtzndsRs7s88c
 9S9O+g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjmcj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:08:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-946038e22f5so147526385a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728103; x=1797332903;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
 b=BOfJVlEPZYa6tj/09zErBz5b6zpyFWczw2KFSt71LE3uQkmXSrtBkOc5q6c7zypTb0
 qVTxzsZVbwdyddF5q9F8lj/buW20RXbXco14eY1xydKSpSOJAORtF2aYQPVJrTYbbZ2u
 TIoYUAf2G1k7igV5hhYgmr723yZvtNOJpKNsyzQcHxvBbDpfN98TVUbziLEDI9H3JGJV
 m2ZtwRM5rfbR9I4gOM03Yk0EE4hDrzr471eG3LWXa529+L29pSFN0Db6Z8duDfPz3XLL
 NCFzstfHSDZctfxbEF01LvL7NHolmzfsadlu/4mN07RrXeMXpD+jTk2dDaoKyS/K4oz4
 gk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728103; x=1797332903;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Zu74fqH/Z6nCSsqv6cSIPg2JjscwUiG6FhC/o9sL/o=;
 b=ETDMxN703M9JnP8bBUDtWKArhRBWwBYXtHcEJit4l619FyHq6ySYYa2wibNklMNkKG
 fmNyA+MjHsVofRlS3BZJ+wpaQkORnX8Dd7FJEz2RhGVGclcdeDkcx+995Mb+ejw1bW17
 aSiiL3e4906cbXOZNFUHpmPySfc3icgtnOR+HC3GLdlbOpKGkeno/Krup9wQjG4rOrp7
 4DMWqJaO6tfmdD5s18XBX3So4QfysD4aesKmQvNvCpsAXDekRN/dgz15UdZZBsHWdpUc
 YUXG1xTXhw1Yww4NBHCq265A3ly5LFRPLniSeE9cYxwl9YRP+uovwY3/47cL17tA1odG
 t7XQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFzwAMmKclPj9szgxAS0lSqDPQJDzW8OJBQtXaALt6/+65xeJzCmssAF+IaKFu1IDn09dw5+I2leJI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+HoMc1dlLQm1/KIsErMMlGvHFsmi/D1KthGobSvljvzJJSVYvf
 0+RMBruzCmJdcKiKmvfag+JBWvGSTn0qcIjV+9sMTO4UgwuARigW3XjO9fIChDphINjqvOSVwch
 WV3jHapP1iq70D5JJ+DvhEd2gILlOT2SD+BHsrMNVPpGybc7kuvFHfyvgfSXj347DuoWlyVo=
X-Gm-Gg: AZFdTZc6eqKOpLioEK8EQ+h3q22J3p5JXWQYn83fwUf9vp9T+v1fXbuRwLddCl+xWk8
 KsF4nFWBFXuaiOxhAjynAWKtzcqFPLLIVinFDrFQm/N8FvO7aJWeRv5hgI6ZB3YtmrfR/nq1XKL
 w1IL1pb9w2E+75KmmeHaohn/VxEExpw7eDxT0eA5Zb7uY2nR8nwHAMFapicICj5yC3Vw/VXHG+2
 wiHGYwnJQAf66NABWfGLIjg71z1cXMVDuuQQDs4dlVL1jupVAAboklIVGdx5Zd9Q946YVMHSj8T
 2hmV3dVrX7Hx7SR08EBQeRw4r7T+cLEVXR14r7m83Y1Cl5O/7AQy3bqBOPXhv2o1B+cLtH+PZgu
 BS7zjxaJrouQxyd18NjbfW81HKhU1VVRmcTt86xfOoe0VHUFhYKRhaBl5DX2EHGnL0VtfbYVGtT
 3mZS4g8v/odkvdYEIMTRzQuqX/AGVK3aqCIj4F
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id
 af79cd13be357-94a82dd3acamr2055985885a.49.1796728103151; 
 Tue, 08 Dec 2026 03:08:23 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id
 af79cd13be357-94a82dd3acamr2055982985a.49.1796728102733; 
 Tue, 08 Dec 2026 03:08:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:08:22 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:55 +0800
Subject: [PATCH v10 31/31] drm/msm/dp: don't forward PLL_UNLOCK_DET to the
 AUX interrupt handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-31-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2394;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=aWzyECg0qHT8tjW9mzR9b0yotRLh4bn8rwWh/jCQXTE=;
 b=nKrYQDVZzSLBaJT340wd8pzYVebObfjHQ5yAAkhGva1Eb6nXZgvqRFbRkzEtrWWFmBLsaqXI+
 aNBAIYW2z5PBjVhIRPjnGjaDGrZbT/DCJLHHsac4Ce9EokM4ZupZjY3
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: SE8GF0txFTe0UkQspCfl6Mf2uScSN_y_
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e528 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=M8gZ17ILSS2YGlsJmqwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX06K+5EqJD3o8
 Jp7/Hlsum9nd98lOnOuxT+jGCEdiBEKExI4Lg0TpisnqcVBlZHHsDRxMd9ljnQOKzwS8sX5Z83h
 u3Y5SO33a9a2hLHPtr/h0OgYLm4tR9c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3X99JlO32TVn
 7vaZcZFcip7jsNwqryIMfVWRL8f7wNaB7VbGcPjjoUfnam+SbRmupTq0m8MkwYYLI0hL4es1vVG
 yYw5Q5G58mbo+7S8S0zfgS3qb8Taw4zyAnKg0wfLU9QgUBYjP9dRIVFIxCmJmKMAVG3pheOSIIy
 yToKByXiHeHC91PmLb89gxgRyUmOXsaOpbbdeVHF1RHXC4biXHHHglEvvKWkS1NSFyaiCRQPhQh
 vC8DIjjXWkax+Fi+KuYJ9ULcV+/cSDLjzGrIID2KrG6O1jApbyhWR47HMcnzwIRDodPfgWCvcOp
 Qz/52Ntes2P4KD6y0IGYBtYlqjfkzQafUCg1Q86DPgryXMqIIPGBjicy33JeLGrqVzhDNV/XuhW
 WCRIB0I8FStC3LomlGgbnxrrTN9EnpUDMI+Xrg48o2pAkSPVjuGFVefexmdkS2ILGiCLuvhMcVf
 MZH95paoam7jueTHWJA==
X-Proofpoint-ORIG-GUID: SE8GF0txFTe0UkQspCfl6Mf2uScSN_y_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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

DP_INTERRUPT_STATUS is the "DP AUX/PLL related interrupt status"
register: besides the AUX/I2C completion and error sources it also
carries PLL_UNLOCK_DET_INT (bit 24), which the register description
defines as "PLL in DP PHY has unlocked", i.e. the PHY PLL that sources
the link clock. It is not an AUX transfer event.

The driver enables all sources in this register, but msm_dp_ctrl_isr()
hands the whole status word to msm_dp_aux_isr(). The AUX handler has
no case for the PLL bit, so when no transfer is in flight it reports:

  [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000
  when not busy

This is the error already noted in commit b20566cdef05 ("drm/msm/dp:
Clean up handling of DP AUX interrupts"), which was left in place in
the hope that someone would track down where it comes from. It is
raised whenever the PHY is re-initialised while the link is down
(e.g. msm_dp_ctrl_reinit_phy() after msm_dp_ctrl_off_link()): the PLL
is not programmed at that point, so the lock detector reports an
unlock shortly after phy_init(). That is expected and harmless.

Handle PLL_UNLOCK_DET in the controller, which owns the PHY and link
clocks, and pass only the remaining AUX bits to msm_dp_aux_isr(). An
unlock while the link clocks are running does indicate a real link
clock problem, so warn (rate limited) in that case and only emit a
debug message when the link is off.

Fixes: b20566cdef05 ("drm/msm/dp: Clean up handling of DP AUX interrupts")
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 1989000592e1..30d3ed89fa0b 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3049,6 +3049,18 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	/* DP aux isr */
 	isr = msm_dp_ctrl_get_aux_interrupt(ctrl);
+
+	if (isr & DP_INTR_PLL_UNLOCKED) {
+		if (ctrl->link_clks_on)
+			dev_warn_ratelimited(ctrl->dev,
+					     "DP PHY PLL unlocked while link is active\n");
+		else
+			drm_dbg_dp(ctrl->drm_dev, "DP PHY PLL unlocked, link off\n");
+
+		isr &= ~DP_INTR_PLL_UNLOCKED;
+		ret = IRQ_HANDLED;
+	}
+
 	if (isr)
 		ret |= msm_dp_aux_isr(ctrl->aux, isr);
 

-- 
2.43.0

