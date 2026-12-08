Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF3C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHSghE+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZDkOwD/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DE3710F994;
	Tue,  8 Dec 2026 11:08:26 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37E3F10F994
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:08:15 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886uKV2871964
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=; b=nHSghE+dJ1eXtn9x
 6OW9Wa6lwgZbdX9AfJ6X0FzMRgSczqTG7dzuBIY9oh45Iv9TfKuXwxvhFZ+ck7xR
 sHwQFpqkSuVftOGHLV0fRPYSZfFiNfOdIKq5RmFErNAjoM2jBANxA9bYP/lv6iFD
 CuUZWcKhwzzOpbsI3GHBtKKVTY/CffmD0yWSOhg7/yRUYI1/1jba43yUYkDLIVzA
 cdsGH1/KmLhy/8RnP5xvPjGZfdgTEZcksyrzGjXCJjoDdHCtEcqAMKOJJbZ/4rOz
 3NCByyg0qqNgnIph4HXO0GEGyugpUCrq5n8nW0hs6K5rLB6hoILnt8F6YwKIIxMH
 9PBB+Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8mkf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f3969a2a7so623966485a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728094; x=1797332894;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
 b=fZDkOwD/CAWhplfxH3xhKmnNh+/fwkY3D+0wPLAR0JaviV4zz2QyVQIc0QdIOQNC+P
 8BYqotanrYUaHt82XfzeVI4hNDuNYDZl9VBYeaodO4sEPsgx9B86rSwNPwm18vLXpr3Q
 /qOrd3ZUQn3lHIYkTWBSVsTPV0zAFZQsyv3pxTBzyCslXMCulvZ5EqPO4xtfOX2DU00u
 /y+L1VC73TtQiMzryNSLc2s80q1nJ/9zkVdff5T6M9yqGfyvQIiT26PsjVGxs2Gosr1V
 9YwZkTpQkteZLQsbHxYPVncEsgyka+Bb0kgjoo8pX6zE9vW/AqJa2ebDkviLAYPOrjA1
 mGgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728094; x=1797332894;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
 b=u3K2c3Y9NqP19Hzoln06Xr8EbsoyMeXUe7Rnm9ligepiWEKFNneMWWrhOmpHUhd/su
 6IsCytnM5cGkytQ8OC0ofpRzUZaVTu0UCFduD0DC68I3necfxoaaUKtT/PxgHqT3pSaf
 xXvjhxZCZmwbKXMlakAcq93BhEJbL5p912TMDf/iVEvAnIh8beQsHktvghqO96c+YnPx
 QNfiV5OqQ+M/W70v92xx6kh657bpmHFtzlrlMbax4DiWzTs0dsjkAD4ZzQijDxBBrAp0
 Brbnvns3r5aEe90yv9xwYIZx5CVMuJ2DogwHWUj6dtOol4XPoCToUPsJgpLQeO3Ip9BE
 HAUA==
X-Forwarded-Encrypted: i=1;
 AL+hErG2df3ImiQwX8Uh+9SlO2RhXzLqpKshYGByGuFfBwRxNeS8wVyP/DrbsqgZamUBTnBA1vm8mB/ik3M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z92bbvF3CShJLA3vvO7Qhs8OlqDZfB89775bcJPdgRI9EmnHv93
 Qw3fY+OrGldrN/3PfX9sUClzeAoHhSZ5pM0o0VV7xVwgmrx+F36C4O6JIwFi76FnKe4fhu6gUNw
 FS9fQoXpLDYUcT1tj7PTqxWwam1ekyDOdC0tOBqVoFHyMh/arcXoW1ruJC4xR4yxm/DGO1LQ=
X-Gm-Gg: AZFdTZecphEtO3K5ZDnb13SY8v+wbT3NLzM5/a+pKXHMy4DoRA/mI22U+pHh0MyBSTn
 AslxuHNiHY2oGlJva3RL+mvuZSe6uPqEPkMFUGKZ0XmTX9YoLfmvEOgn844ai3J8+hvKB7WPO+k
 plFZbTHVUh+3VvJFvbCeKkwhWC2by3wc6Lr5lMuP75CHyDi9Bjo0dOIs5T97bV4h8CPSERn/ILL
 QXWrZYq9Ql9ouuc4xfvsV33oU2jOfH2mH/C+dZhSVnV2ko2sTbLOEOTE+VCkYr93uAKTrqk+lpb
 8UxMMzEd8kq5qYCSw92Ctf4hrh5qhVAUV2DVY4uUF5Jz4HdXLT9K0Tk4qTX6CPDXo1Jtefm+xkx
 bQ5fqPz/7ChF/QRD5et/irfIQQuUVVEhGoj1CdyuM/X/T8kNZo+UyUlGLlsU0kNEhpjvwZSRu8r
 nAD9fxBB3TpXde/Nz8AJC5+nm1rjaqPOc2XHPd
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id
 af79cd13be357-94a827e2baemr1976219085a.18.1796728093492; 
 Tue, 08 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id
 af79cd13be357-94a827e2baemr1976215185a.18.1796728092996; 
 Tue, 08 Dec 2026 03:08:12 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:08:12 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:53 +0800
Subject: [PATCH v10 29/31] soc: qcom: pmic-glink-altmode: skip retimer
 reset on DP IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-29-22c4606f51ac@oss.qualcomm.com>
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
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4168;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=p9+WRhbFHw/v0eEcytejM8N3gm8n+YzQpDU8OGtAz+c=;
 b=YqFWCaDq4ZvwBYWHWigK4Lg87UwM7VvTDIn7C8/lkOkfqgEkrRa3SC7IZfrQm5EoSBodMXqMT
 DUXYAB+VjyFAOYhHSLV9wtXAogqu3LxUxhGONvBR1BD/2P2xcuP9cR0
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: fm7IBhNVH9RUlNL4BTyMuAQo_8_OOKsA
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e51e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rzLW7fUJNTnmvIt_Je4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+b2OpWh4XJOm
 vInHOIWRTc110+ceV1lDkW7m2QotAMVmPi608PnMaEQkKzQ+VW7kgAeIVbiZMUMXHONhCsQtYPv
 5OXQa76x9nOADXW0EkcXOZTIe3IqpUc=
X-Proofpoint-GUID: fm7IBhNVH9RUlNL4BTyMuAQo_8_OOKsA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwMc6FzWU19i+
 msmICcr/z92y13d1fAlniWHr3TUNWKGFH9+NnzCk9DwszFDNnEseSj022BSiF045E8Q+7G+k+OW
 wjWkcj0Wyr2c3S15NIJoObj/cQZSjkCqTZE47JjtLfJz4S05fvv7Rt8TuXiHH7tg5hz+UwuSHYL
 EzetTSpsFnSim4ZY0DkCoo6+YQI/gkKbN65duwCmjhmUqvDUFF8/roISyG4LhFZDtK7Jz02lmYO
 WYaFzGigp3VCzfL/viq5xXmgehMn/oLdI9vdBRLJui4mRAoFUV3bQ5vGn2BmLEMOCs+kMNukDTE
 7kTzcycwvq0hEhnpaBI+8WNKaJaahDWZ21G2Ve1q9bh5O/azX00ON+IYKTuOVx9q+Fflqs1mlVU
 bOHkcD4S7nt5HliIVr/ORmvIn9L96spkRtSvX9I0sEX5vm+MqkBR7/hZSXp2PjmVTccLnx8Xe1x
 LCNp9PNVU24GUZuq6pA==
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

A DP HPD IRQ reports a sink-side event and does not imply a Type-C
routing change. Reprogramming the retimer for every IRQ can reset or
disturb its datapath while link training or video transmission is in
progress, causing intermittent DisplayPort link failures.

Cache the successfully programmed DP retimer mode, HPD level, and
orientation. When an IRQ arrives with the same state, leave the retimer
untouched while continuing to notify DRM so MST sink IRQ handling is
preserved. Invalidate the cache on non-DP modes and after a failed retimer
update so later DP transitions are always configured.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_altmode.c | 38 ++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index fa7ff8b929e3..383fa4d49371 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -121,6 +121,12 @@ struct pmic_glink_altmode_port {
 	u8 hpd_state;
 	u8 hpd_irq;
 	u8 mux_ctrl;
+
+	/* Last DP state successfully programmed into the retimer. */
+	bool retimer_dp_valid;
+	u8 retimer_dp_mode;
+	bool retimer_dp_hpd_state;
+	enum typec_orientation retimer_dp_orientation;
 };
 
 #define work_to_altmode(w) container_of((w), struct pmic_glink_altmode, enable_work)
@@ -180,6 +186,7 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 					 bool hpd_irq)
 {
 	struct typec_displayport_data dp_data = {};
+	bool retimer_state_unchanged;
 	int ret;
 
 	dp_data.status = DP_STATUS_ENABLED;
@@ -200,10 +207,31 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 	port->retimer_state.alt = &port->dp_alt;
 	port->retimer_state.data = &dp_data;
 	port->retimer_state.mode = TYPEC_MODAL_STATE(mode);
+	retimer_state_unchanged = port->retimer_dp_valid &&
+		port->retimer_dp_mode == mode &&
+		port->retimer_dp_hpd_state == hpd_state &&
+		port->retimer_dp_orientation == port->orientation;
+
+	/*
+	 * An HPD IRQ is a sink-side DP interrupt, not a Type-C routing change.
+	 * Avoid rewriting an already configured retimer while DP link training or
+	 * video transmission is in progress. The DRM HPD IRQ notification below
+	 * is deliberately still delivered.
+	 */
+	if (hpd_irq && retimer_state_unchanged)
+		return;
 
 	ret = typec_retimer_set(port->typec_retimer, &port->retimer_state);
-	if (ret)
+	if (ret) {
+		/* A failed write may have left the retimer only partly configured. */
+		port->retimer_dp_valid = false;
 		dev_err(altmode->dev, "failed to setup retimer to DP: %d\n", ret);
+	} else {
+		port->retimer_dp_valid = true;
+		port->retimer_dp_mode = mode;
+		port->retimer_dp_hpd_state = hpd_state;
+		port->retimer_dp_orientation = port->orientation;
+	}
 }
 
 static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
@@ -214,6 +242,8 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 	u32 cable_speed;
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	/* Device Discover Mode VDO */
 	tbt_data.device_mode = TBT_MODE;
 	tbt_data.device_mode |= TBT_SET_ADAPTER(TBT_ADAPTER_TBT3);
@@ -271,6 +301,8 @@ static void pmic_glink_altmode_enable_usb4(struct pmic_glink_altmode *altmode,
 	struct enter_usb_data data = {};
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	data.eudo = FIELD_PREP(EUDO_USB_MODE_MASK, EUDO_USB_MODE_USB4);
 
 	if (tbt->usb_speed == 0) {
@@ -307,6 +339,8 @@ static void pmic_glink_altmode_enable_usb(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_USB;
@@ -329,6 +363,8 @@ static void pmic_glink_altmode_safe(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_SAFE;

-- 
2.43.0

