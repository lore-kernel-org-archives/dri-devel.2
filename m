Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABDC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRUlN7Qq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ+OWZd4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4A1D10F982;
	Tue,  8 Dec 2026 11:07:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3016410E66E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:58 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85qQka4098601
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=; b=XRUlN7QqF2KbN3Bw
 1BB/rUkI1HkqZ4KW7BFIPtNkCxN2RSZ3JJiIROxM18vrBqzrOk4Y0Cwo7FpoOTqJ
 /ro0P64OyZtVuK3KEstJgkihY98sv5b9nZeDlILZ52b3XQPnW1FejPsghqCVy/v3
 Miq8RbKiNo4gn7t+5voHf+KgwEwL59Nyw7H1zlCGrV+BLVilk6AH1+tLwD038/tx
 YKIwDS0LhLzxLS2AO4Kgy5BCce/IYnvAXk4G0laF+/BCc2+J96orW4gWPK0CuhPh
 7kzf+xXV6Rzfgcy+Q3KHQUFy4eOihGnIIa6+dyxo17NDv7LN/RoA5XybYxd2Sgvr
 bmTR4Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm35-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f3969a2a7so623736685a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728017; x=1797332817;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
 b=FJ+OWZd4rEYGIokvedtGdjxsuPrgc06BPoTk6vpOtXBeM+BfJ6EDzhZzAAQNbo4HB2
 4Uny1bKsJE0mYT6vbakBvHZ5huZYaKfEidi7kLgcq+Z2HlZ+GkgOQZ+f0od9FtSsvOs/
 1kgOOLdbBOmndYiNlnLnT2WP8hdgZAypneEjaIGdKXDPsm7tINArRuNlWQ0rehNPZoTQ
 8A83NY4O0sS8LvEEqromz/RbclSBG0iScWim/mtjtkRFC4ELKVovP4a2F3MdIgeG6NSE
 csgmquSCeXVVZE99D646bw9j0zHtfs56nOJDootZbFl13CbS0on9zb4Q+ZD914Sj4GxQ
 IVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728017; x=1797332817;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gn3THCYh3qTT2YvtvLWHN5pOZBv2Lnvog214YoYtky8=;
 b=IK8qiQb0tBDXmElkwJDmGuzjYX/WOawujAw68Wn3o4jkMZnCLvRsybIw5Iw9LXNb2f
 jP7cszkb+o21TwRYPoFMXchyMdmp0egB8c8hV0rRI+1FaEsASb4dtVv3j7bsTgbzPTEX
 Xl948QTEj+zvt4q33yrMVhoPdofq7eBUjPM05YY9+V+zWtvWpM1MP4sR2KOJjaqZr8Fs
 EM4xry+FtRURMrH32QbS2gzRAf26Xet055B441/CjngqEhtshiTDwy1cdmNfKijFw70i
 +i/wUh3e5drp1tZXAmK6wbhoXXQ3MgAuyuCC+Fq44cXXt1YtW9WqJNpMwnJIt9cfzBHz
 etCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGrejqrU+p8xO61v6UDgxkyiq3HWnSp/pA8AuT0ZLlku1tuv2gHVompaW73zXc23WdRA7I+/5jRJn4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8pRW4XkrYnfmSuf24cLO7dHV4XGJlzNZkJnWSyACEqgqzIeG7+
 h8NyUZprKvRUQfAzbCGlY76BWw+IJvQuR2xOQN86EY+7iwkqDg3Zg77W+IgNqYTAk2CUE4sTSEG
 u7FMkVJeuAccLFven/X+isgX5lx0gJqzbuXZGxd50wBLUs+YcLDHkGSqEJxB5H+v8je4UDLE=
X-Gm-Gg: AZFdTZeyuMK6uaWbZVMSiei/z+Jpep8LlqsYxB5ezH9NT0bf9w/1HF7Ulzj8DbCL1JS
 8ulwplCWaTaUEZkhqWapapMsonuL2k2W8dJvn92sHkui27UA4fttPgGAm0UsSALqZ7em6I+xm/Z
 aQjn8xn30/Q9zgAUvAEPGaryJHIlXHq7/Q8/23QyjC0g8dG3M95SlDKOgrMQMTp/YhEtkXNZlOy
 MUpVg+qhFG9BZLRjdJxXe+JfJ62LbGt1dxY4D3pVAYOl/et5u1yFBAxwgiIAlAylaXQDAO7aeH3
 MCHbkcTw2Yfq6Eo8FP2w7ND9ymLjp5c/+dF0vh+w7u9jHi/CLXimz6uD1GOVJdE0xIEiJcQJIB3
 QU/9bEPDHEPzDWNe6Ejcxk7gW5c5gwTga4RcAgvm5pkEjY+vryOLiwxDoIA7uk7L7F3FgAsgz4d
 HQCRV3rx4pp4ou0OVuBp/5JxskMxGC4FOPBZaX
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-94a82f4365cmr1984055685a.71.1796728016498; 
 Tue, 08 Dec 2026 03:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-94a82f4365cmr1984051785a.71.1796728015947; 
 Tue, 08 Dec 2026 03:06:55 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:55 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:38 +0800
Subject: [PATCH v10 14/31] drm/msm/dpu: pass msm_display_info to
 dpu_encoder_get_intf()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-14-22c4606f51ac@oss.qualcomm.com>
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
 Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1951;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=kSG1AwjhdD6UXXB/LAoKM+KcPZ/iXxLYW1hElXuN5Nc=;
 b=syGDjGsCulCWP9z58wZ5WoxvWHG4jZ1ugL9J0EJs/h2+WFv5HBrIlca6MkLqWcI+ilIY/HBHx
 cvrTozcg9USCyGpAZdGjAS3aoRn3pPO1UWEbKIHanz7+tjj4EB0f+ph
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: jgfec5e3-xneddtUXIWpW-GE-gPTI1Us
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4d1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=TTd-C8IxYANZTSfMnlIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwDMZHmmse4s+
 JE+EG+VwvBZL/auk7pjkeWdMMmwXaRoJC3Lk9XOHrcOq0C0HQSAlklFWKTH566vXMj4AxLKM4w/
 WrXffreuIB9x6TXKT5RoRsr8QKLzC98=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX01XHp1qrXgrT
 UYHvZx1SD8X+bNtolPst4jj0uePXLfg2f1ugjEeyPCTBXOh/8ZWi3a0GItiNwbG77Zl7eXJexNZ
 DttjeFzqz8vBJIvvHHb7ywKSXX9flPcEFzoqNRaH5P4NAFzHodIVXWcT27q1++3Goh5bagGD3Dr
 f79e5fCR+OUbYcKGqg4bJTWER2BHsds1Cid7rHT2QtHSmuJ7phhJX/QenCMEmUEFDLNSOkMIQw1
 qfjcaxVlOcFD2dT739rSqvAW9PbTTo2rfz5DL9zUp6zEmp6dHswEDX2SFj2kIKdcof2tWufo1KX
 U9qZ941jUF/+dVkeyuBN3z9InpaA+xi/keoTUtGXFcvD8RcKkzhPz+L5YFx/b4G/WcBzL37GwB+
 h6/zM0spWRhxU3kMcLGt+zSQPgF/I5grrgrwKteHbqrdspFd+BpPpVMyyV+zHAM6zWgktYMvJMY
 EeAXcky3K5DJ1+Fo44Q==
X-Proofpoint-ORIG-GUID: jgfec5e3-xneddtUXIWpW-GE-gPTI1Us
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

Derive the controller ID from disp_info->h_tile_instance[index] instead
of passing it separately to dpu_encoder_get_intf().

This removes a redundant argument and keeps all interface selection
parameters in msm_display_info.

No functional change.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..5e1c98371181 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -1435,15 +1435,16 @@ static void dpu_encoder_virt_atomic_disable(struct drm_encoder *drm_enc,
 
 static struct dpu_hw_intf *dpu_encoder_get_intf(const struct dpu_mdss_cfg *catalog,
 		struct dpu_rm *dpu_rm,
-		enum dpu_intf_type type, u32 controller_id)
+		struct msm_display_info *disp_info, int index)
 {
 	int i = 0;
+	u32 controller_id = disp_info->h_tile_instance[index];
 
-	if (type == INTF_WB)
+	if (disp_info->intf_type == INTF_WB)
 		return NULL;
 
 	for (i = 0; i < catalog->intf_count; i++) {
-		if (catalog->intf[i].type == type
+		if (catalog->intf[i].type == disp_info->intf_type
 		    && catalog->intf[i].controller_id == controller_id) {
 			return dpu_rm_get_intf(dpu_rm, catalog->intf[i].id);
 		}
@@ -2672,8 +2673,7 @@ static int dpu_encoder_setup_display(struct dpu_encoder_virt *dpu_enc,
 				i, controller_id, phys_params.split_role);
 
 		phys_params.hw_intf = dpu_encoder_get_intf(dpu_kms->catalog, &dpu_kms->rm,
-							   disp_info->intf_type,
-							   controller_id);
+							   disp_info, i);
 
 		if (disp_info->intf_type == INTF_WB && controller_id < WB_MAX)
 			phys_params.hw_wb = dpu_rm_get_wb(&dpu_kms->rm, controller_id);

-- 
2.43.0

