Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC583606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 14:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pbPKZAr/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6iTzrwM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04C5510E797;
	Thu, 24 Dec 2026 14:29:42 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0F8E10E6DB
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:29:30 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3pYx3283125
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=; b=pb
 PKZAr/zuu518cIN37JeiPB75i6LYuIjJCWFZvqI3ikfL/qfccZUCPp1DyT5lVz6J
 /B62azZjKzgN92yBBLpP7LJxdLHKpcIvUim1LE6OYChb+CxZARRtbqzbHInlkikv
 4IC9JlDPhNXTpSoRt6tY0/wAx57aZ52k+WiwxRD77Tq5S/TgX2tJSwWFVK9MQTPw
 sROQRA2DqVpBMjT826NR6pTTfBMj7nQHiym34HcJsOEpUE6kn6UoJN/4yvONrXVo
 sP4BQLL3n26MhygZ/Ojox07oDM5sVHyTZ4o0PK1bVfAldETWgtzt9Wge6I5i06il
 pBD2XyQbmI7mL4Q9vRiA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72r7m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:29:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b8f5e7437bso12038287b3.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798122569; x=1798727369;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
 b=c6iTzrwMhWOGLvxxAT/jdIJ2+nCWraUGBbekUfQemjgYR3EMelzqPY+Mz3MGqf2GuW
 tp2noHTN7x5nIVSTk5xtbxxfA+b0SAgh8lfk2KdJMqcYop7t+t/yaAg55dUozTRtkJMZ
 S5kPHIE7EQBGe2ctje9Gg8KI1sFd5ZLOoE1WAKi05V/JxEQKlevKLBoYbqcqs1UayJIQ
 3pGN0X9YOIlByzQi+dUpLdQq/RmNdy90KH7ask6DB24jR0Bxh01BsL6FKASVisVCyJfu
 qi/gaAt9e8/pCvt6pQqInt4DUkk3374CaY/muRTQZgAEv2OY9tsjkPxeun/D0aixnxRv
 ibVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798122569; x=1798727369;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s+NpQp6Zwt6+nRCP5Z4Qhsmo2FtkDI9aVzn1W/epu1A=;
 b=tt8H3tJGTxITbxHPry8zGUf84FFdGVfxbbqCa/Ad5dR0zdyAs/tMqK78tB4+aPqPwC
 bi+2u/371lHyCP6oQbbs7fyvRzj8hG2EZXUREfmPkpqdAjeTpc2Vn/9YA4ap5o0WKMJ4
 xEH0LWcL8c2rv2XHp31TV4cdpD9iBVNs0QLpzbed1OU2uz69L+4XbXp/vXTK4Z6AGHLY
 RzevK0/5banAOR7YMx14wYdFn8CalWLomI25F9t6H3g80xiV0ePgVAw2+sW9ggefMBjX
 FycVRx7WPXApeKhG4eTtQy7aVwmZIzWGYiesHg1skzL41ZFOwO66iZ3+bMxRlkPo1WKS
 Ur0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFl00YAtXR36zKHIw/ugdVVtGNOIIY0WvMGl6iEc0tHfnorUuofcyklXrdVUwa/1ZT+PJZbfKbzsGU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGXdswyhuC6yT2h3gcR2UmXLCrzaMF3mrQSMo3FgnO3xHn9WLTj
 QVW5ppClYlb3xqZUl2DkUDy96Svm7wyM7lXTUVIfVzFXmpNN522S07Uxc2ZC2SDcmH/sifRxtob
 L0WImoeZYM0Lt0eJQjKy+9axUakbUhsG3l5OYePWlY3UlS1p9K/nPsFXvwDd/Xyn1srJZLcI=
X-Gm-Gg: AZFdTZebiI5hJWWrQ1t/UwR6DuDy6SDz/2YEHCmu7iHDH68QfUZTAGpNUr8UDFwjuCr
 TQlYcVLNRxgPPPKVVlwivEv+CepbZ51ehW1jsOrTIOHzHEAaM40fCWR1XqBCFpn/c/tB+HYs32B
 wDDaU7oMu45k2o7SElFwD8Qo7tg+rYnz1h11AfgmmQUOR3TI/aaPhLL5JeCBTMwjS5T12Aj4tDh
 bNQZDtTybT0pdgYQ0rCzDZ94vERG+MAigL+NSPw5/7YlYryPzTIipgzAXiQV2YXunNvhT4rgodh
 y/6ViTpzBCHBKWhpJelU8CIDDxZkJa+wPePxeiaqx2Ht2FqwbQ4U4V5HyiBmhhoGRt4WmdEHQiv
 3SJZcpxxsLVgRGYZLT6FJqNT2K+OX+MBLOSGJox+4me47crL6n+KaICXWOtsFKazpwLFZZW/q1A
 jJZzxdlxY92s+/dCc6Mi+H73vgmNfJrFjMW/mZEnYXJaLqn4l1OAgVbNw=
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id
 00721157ae682-8b91936a827mr27214097b3.61.1798122568803; 
 Thu, 24 Dec 2026 06:29:28 -0800 (PST)
X-Received: by 2002:a05:690c:f88:b0:8b4:cab7:9b72 with SMTP id
 00721157ae682-8b91936a827mr27213867b3.61.1798122568166; 
 Thu, 24 Dec 2026 06:29:28 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ecb6f3sm77097897b3.29.2026.12.24.06.29.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 06:29:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
In-Reply-To: <20261219154003.33024-1-beat@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
 <sashiko-outbox-279606@kernel.org>
 <20261219154003.33024-1-beat@softbase.tech>
Date: Thu, 24 Dec 2026 09:29:24 -0500
Message-ID: <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
X-Proofpoint-GUID: b_StKRDhClNJSMh8w9078ZlZyp8Yr-yj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfX3sERIBAC9lnY
 rlMolHbDGZwJCOwO0YNZpxXaD2a2ToKARtjh10+A2ABQ1JfiWfqK0hB3shFXjsVEiFbWLeyWRYb
 /MgVTPTMqKOkTaQk2RcAM2lV/Irwacs4/Op6Or/GifG2f5KXhlNIBlVry9VF6xGZjCg80P0IYuw
 SoBVgTMYRRjrtKia59nP+2/nk4WxWX0SoT9iI9atAeY4QwwZpqZ93IhdFsKQRRMAskyEoaVZuQW
 PGozjdcF+VdobcusHDtMMAIAh6jT4I0NQy7PFt/dg/O1D+5jVwL+S6rjoAOtx66xNWn9h1KIJkk
 5WlKIsX60vL75db5isO5UnvAnIlX1bELzyOKV0JbdjJd/hkEYLcAX20L7y2QjsdD28mZRyMb3qB
 5ZIn3Z6i4rVfGyoDAR6klmIMO2VPEetRsjGz3X+F8TwseihptDbmofkmkfmf1fg490i/muO4cas
 NilrKUV83QLdkhAhgqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NyBTYWx0ZWRfXwNRzZ3HaDfdb
 QlkNXGvPtviNxRfxo/CJlF+YDSe3rJj3PQ6GEuibVEYDSDuvF6miDp3BE8RicGfLz55IPOQBvr4
 P2aKvMmmKeW6w3ZTYyvPVixOb82d7H8=
X-Proofpoint-ORIG-GUID: b_StKRDhClNJSMh8w9078ZlZyp8Yr-yj
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d2c49 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=6jbKIeu7AAAA:8
 a=ce_DQm_W7C9VyS0JJfcA:9 a=MFSWADHSvvjO3QEy5MdX:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240057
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Sat, Dec 19, 2026 at 04:40:03PM +0100, Beat M. Liechti wrote:
> [...]
> The Sashiko report is valid: with patch 1, a modeset that also clears CTM
> and GAMMA_LUT can leave PCC/GC enabled in the DSPP behind the reused
> mixer. I will fix this in v5.

I reproduced this with v4 on the Eliza EVK. A writeback session with an
inverting GAMMA_LUT followed by one without, on the same or another
CRTC, reads 0x204060 back as 0xdfbf9f.

v4: https://lava.infra.foundries.io/scheduler/job/748480#L3901
v4 + fix: https://lava.infra.foundries.io/scheduler/job/748480#L5880

Since a DSPP is wired to its mixer, reserving it whenever the mixer has
one lets modesets disable unused PCC and GC. Here are the main dpu_rm.c
hunks on top of v4:

@@ -332,13 +332,11 @@ static bool _dpu_rm_check_lm_and_get_connected_blks(struct dpu_rm *rm,
 	}
 	*pp_idx = idx;
 
-	if (!topology->num_dspp)
-		return true;
-
+	/* The DSPP is wired to the mixer, so it always goes along with it */
 	idx = lm_cfg->dspp - DSPP_0;
 	if (idx < 0 || idx >= ARRAY_SIZE(rm->dspp_blks) || !rm->dspp_blks[idx]) {
-		DPU_ERROR("LM_%d, invalid DSPP_%d\n", lm_idx, idx);
-		return false;
+		*dspp_idx = -1;
+		return !topology->num_dspp;
 	}
 
 	if (reserved_by_other(global_state->dspp_to_crtc_id, idx, crtc_id)) {
@@ -358,7 +356,7 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 {
 	int lm_idx[MAX_BLOCKS];
 	int pp_idx[MAX_BLOCKS];
-	int dspp_idx[MAX_BLOCKS] = {0};
+	int dspp_idx[MAX_BLOCKS];
 	int i, lm_count = 0;
 
 	if (!topology->num_lm) {
@@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
 	for (i = 0; i < lm_count; i++) {
 		global_state->mixer_to_crtc_id[lm_idx[i]] = crtc_id;
 		global_state->pingpong_to_crtc_id[pp_idx[i]] = crtc_id;
-		global_state->dspp_to_crtc_id[dspp_idx[i]] =
-			topology->num_dspp ? crtc_id : 0;
+		if (dspp_idx[i] >= 0)
+			global_state->dspp_to_crtc_id[dspp_idx[i]] = crtc_id;
 
 		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
 					 pp_idx[i] + PINGPONG_0);

The rest is in dpu_crtc_check_mode_changed: check that num_mixers > 0
and every mixer has a DSPP, not just the first. Feel free to fold this
into v5, or I can send the full patch on top. Happy to test v5 here.

Tyler
