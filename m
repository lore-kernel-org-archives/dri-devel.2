Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08AF606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCyGemaO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjkXZDoG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 503B310E5DF;
	Tue,  8 Dec 2026 11:05:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2ADA10E5A4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:05:47 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886oLr2871855
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=; b=dCyGemaOjgz1MFzV
 AJN0+lP7RZ4DVhDFW2YCaU5SVWror3y9vGFCSjH0zMvaCLN7Mf9Om4XG03VAc1bD
 OWv+Z7ofG9tH50aqieK3+WirXe68D2sIjfo68IfVIa45iXCor0Semo3TO24KlMim
 hyqwFm+iuMarHN6ZchiztdCHflVrNO2xDn/e3Tqu2FNcVsyAum3kw3yccLtiZIvm
 WmsySSpRJ/GPv1Z0eE8/69yCQQ4XsIHLK5XT6jPbNGH+joxKI8UBRzBVGlLTu+ZD
 jySnxH1LkDb54KUIhY7JSDfqG5gu37BjbKNcCHpTH4GDAHr9hB+ghkhvVj9ZEa6t
 0mwyUg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8m8g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:05:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9496ff065bcso535475685a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727946; x=1797332746;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
 b=bjkXZDoGN/n+lPQg+8/HE2Yy1LnfVwH/9Vbj+fs2KdOsY+XImHh1FfSb5q29YmBZnK
 qCf4Nxk5awUB1JwW79hOpUN5lhwLf3jNa/X4Mu5k/WgFvkxCmfeWz5a3ds5dABasffeD
 Fyp7MMPxg5To1Xi3iGTGCrYItSqRpSQRXZmHuy8vuugwN7r4pCVzXDYlYEi+Ry8iveyX
 hJkecca0vcm/Slz5dzU4RI3szm3XZwvhUcGBEZR4dKKvjSq2/6JBzdAJ+DB3dsEnAENF
 03zHTfPJNc6GmqzLS3MNiw42HUPwvaTjeACwLizhPdCBTmjvNptLqEE2G05rhUy4IlX4
 W55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727946; x=1797332746;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UKJkNSd+xtRHoBAZQYZYI3CWZ4SzdPNZ2ZgJRGLWBn8=;
 b=KJ66eygr12IUIeW6iOklhVdCjm6EwqED525wW03YzNHxmFuCRq/Ng9EmyCwAl8SUIh
 ETUnQOjPNS4geC3F6cgLtJ3uJK5ZmPHl0JJIkQNI3n+P9dlExuJVebICjXkhzLE2vDb+
 LZ4if2TQ3Z2vrLj2ub5WhtyiXIhZ5hXavWcWAnOlbv0w9g8bD23dzZtwsS4YuwIaFvZ0
 Wn4rqftkm8mjuKlfcQOdHHbZ3zVaLJHzkkBTO++W2fL9gAPLsNz/Lu7Ck1EWkOUyQGQy
 0hdX4nEQ9cjM3xNRYUf0/CvhS1ek/PJn42m+4W/TS4YCOgNZrvvNGe4/x9lhajBkaswC
 qpng==
X-Forwarded-Encrypted: i=1;
 AL+hErElPiUHe+ADW9rPoCC/NAjIGcMurxPaDgnT5jlQNao5izftYoNz6Q2vw98SXlFe/Fdc4UNZQbpcjgc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8zX/jgvMF48ArxZz4wl2/hdt+6EIwo0Ik1PbXkjlo/SfiHJT9n
 zVjk6bO0DjuyK5+qJ8vUk0tDQV9NY+hlWXe5iIdZdkG5wfbFNfeYy8gv9N9++tLaYZZa/I0VdC5
 A0OPFmPg4huz2b6U4RqejI6P+09FNY0Utf5L+SLjw2ubFc9crHrhMeXfUw6MTqMQ2k4nv+QI=
X-Gm-Gg: AZFdTZe4UvIt2hAB2c6cbOysRSKpn9tG2UKNlPWrp+o8/HaLES0I8KWdx9QKZ51bhLD
 hll3X+eF7wg0FinxvzyTvVe5l0AVeegqaY95PhRkr/oUop5AkOScuc8k5eyHXs87XycNdX1W2Pc
 BaT382Uui5srm03GzQnpinOak8bO+S6QzEp7/6yO3FiY962kNGLdzkBjxSl3MY1/uv8vV7v2Ebf
 PuyoocQLEQuNRvIrK+J73GTOWfrQv72icsM1/F89MKexjS7htmXlOJxGzz2qRFxsYZU+20muUaB
 51RFfE4f3f4/HWU+sQdW4Y7gYyZuikkG3UlNyze1JAS7urfTLtdSE+ESsLzJhYm3AVj4S0k2zyi
 hFDeXOCOrmTfcE1oomb2CMHaxlxytBb9GBJ6xzwx0W4YkI4sgUx6UzbXhpexnRrhuE4r7feK5CU
 D5rcCEUIURl5Ynl9sLNU5wZQpd00YJizzRXEPR
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id
 af79cd13be357-94a82f145c2mr2016071085a.68.1796727946372; 
 Tue, 08 Dec 2026 03:05:46 -0800 (PST)
X-Received: by 2002:a05:620a:390e:b0:93f:31bb:e3c with SMTP id
 af79cd13be357-94a82f145c2mr2016064485a.68.1796727945701; 
 Tue, 08 Dec 2026 03:05:45 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:05:45 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:25 +0800
Subject: [PATCH v10 01/31] drm/msm/dp: skip sink requests while the
 mainlink clocks are off
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-1-22c4606f51ac@oss.qualcomm.com>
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
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3144;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LQnqzH0tLV0sgt1vAxEBmNUHm5eloboTA7/9vvi4mzE=;
 b=1CDaR2cpddhdvfxMF3VIf+tcbMjRFl5enb+fBQF5Gn8R3sSsN6TP+67ACWNvEKUw3wQbB5M4a
 lrF8Sv3yfInDKdIvkWX4FhPyExZGUlCT4AWxYl3AmmzlXqSZwWVCmPi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: oBJbnV9ixzDQ3jvCrUnmgSN5WA8IPy4-
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e48b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFHGZmHKE-3D3zYqEJ4A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/gq+a2VVOjra
 SWkPYlYPkXgw5D539SW+CWgzU/webu0AVQlebdCSJ9cq7WrjoEJD2vI22ji/xZqPvDlxXn/Kvvv
 e8SQbRm5FFk+5V9g7upDGU/zlKjVGRs=
X-Proofpoint-GUID: oBJbnV9ixzDQ3jvCrUnmgSN5WA8IPy4-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1+ywEyMreQc/
 b6ibukpyuL1YXpUOQpeKXb/+DS4FfiKBP5QN70OcAWAAbC+b1ZzoKLOaYC7fku4Lqb26jjtYBh9
 CoQbTz/pCM0+ULp4z5kOCua2G76f6zuQUmHismvFEDvQO/BmU0m24pqdih32UpYzgdj/Uz65UmI
 yP7dTuSz7J3G8bg/7GAHaS/C3gIA7CHMpPHNmx9cTSR7ioBV9H+hdfKkcccYedQfDxAk55Q0V3M
 /MpRjqzSGolu6vugjMvuzOEYH9ZUSjFt1RmOpHZgnREdXdsj13urLn+o1mIROr4AZC770ABqBRz
 dKnMcwJckVntSLCg+BZhFHg34+PyjNSJvqCT83Wt4lCTKrQv1CMJWIRGtndPfM78RYL+H/tNkh4
 DNh0TR7u6B9VYqqxZbiGaEACvgfIldhsat1/ALLKxIB6yQicAzu4KWW0dBXsnGDreQ/GQhFwSN6
 MJeJ5BAVAR5BdH8H2Wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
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

msm_dp_ctrl_handle_sink_request() programs REG_DP_STATE_CTRL from all
three of its branches:

  DP_TEST_LINK_PHY_TEST_PATTERN -> msm_dp_ctrl_process_phy_test_request()
                                   -> msm_dp_ctrl_off_link()
  DP_LINK_STATUS_UPDATED        -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()
  DP_TEST_LINK_TRAINING         -> msm_dp_ctrl_link_maintenance()
                                   -> msm_dp_ctrl_push_idle()

That register lives in the mainlink clock domain, and nothing on the
IRQ_HPD path guarantees those clocks are running. Disabling the
boot-time mode for the first modeset from userspace turns the link
clocks off. The sink answers the link going down with an IRQ_HPD
carrying DP_LINK_STATUS_UPDATED (DPCD 0x204 = 0x80), and handling it
walks straight into a write to an unclocked register block:

  [    4.572532] [drm:msm_dp_ctrl_off_link] disable
  [    4.573756] [drm:msm_dp_ctrl_link_clk_disable] disabled link clocks
  [    4.823194] [drm:msm_dp_link_process_request] sink request=0x80
  [    4.823199] [drm:msm_dp_bridge_hpd_notify] 128

The board hung on 3 of 3 boots with a 5120x2160 SST sink attached over
USB-C. On the hung boot captured with drm.debug=0x100 the printk ring
ends at that last line, the drm_dbg_dp() immediately before
msm_dp_ctrl_handle_sink_request(). In the RAM dumps CPU0 is still
running pmic_glink_altmode_worker, holding the bridge chain mutex taken
by drm_bridge_connector_hpd_notify(), and ctrl->link_clks_on is false.

Bail out when the mainlink clocks are off. All three branches need them
running to do anything useful, so gating the function entry costs
nothing: the first one resets the controller, which its own comment
notes "will need DP link related clocks to be running", and the other
two retrain the link.

Everything else reachable from the IRQ_HPD path - the MST ESI handling,
msm_dp_display_process_hpd_high() and the video pattern test response -
only talks to the sink over AUX and keeps working as before.

Reported-by: Joonhoe Kim <26rote@gmail.com>
Closes: https://lore.kernel.org/all/20261108011501.4466-1-26rote@gmail.com/
Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
Cc: stable@vger.kernel.org
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 47647fdec9de..185d2dd55feb 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2321,6 +2321,12 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->link_clks_on) {
+		drm_dbg_dp(ctrl->drm_dev, "link clocks off, skipping sink request\n");
+		return;
+	}
+
 	sink_request = ctrl->link->sink_request;
 
 	if (sink_request & DP_TEST_LINK_PHY_TEST_PATTERN) {

-- 
2.43.0

