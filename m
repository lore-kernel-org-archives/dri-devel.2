Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1605A606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gh6w/bq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/GdfTsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DF7A10E847;
	Wed,  9 Dec 2026 13:20:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 077E710E7F2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:20:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASWvN3721511
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 13:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8L
 SLKC62fc=; b=Gh6w/bq/PVpOA7VRBvi+FiMdDFKdjIoJusHfv1m7XMIOkDaZwIG
 jVrBzqq6raiptx+ISmsIBCX+lbfTC9k8CEYRC5yYfPisHEZDKI25C3Zqije95I3H
 IxuUdr15SJKmec5ESLM6ywxugrqzU6Q8NLBu7GE5Qv1VVlw5VpYKWYvndDUYIt3w
 rPlnVUmc9OrrV/qb1gmX90ddEkO5iuemYFLCc0UYQgsAF1mGRVE5X3H7dNQGbupW
 vgRajO1sutVhP3yb2Cdc3kKU/3bOVyGAxB2aYV1GA1f8NozkNqwLyLDuiG5wV7zb
 IISiiZjqBy5FRpp1OLI1dLoMUzjI0+bQnSA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23h7a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:20:25 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-387568f8f14so1216369eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 05:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796822425; x=1797427225;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
 b=Z/GdfTsl4nOx8pihOr7lTtTlkk1KP9Wfa9lBTDhbJ1iVEgsrm3ZV08BE1nTBcG6qS6
 qlqucn3AFTD2l9ub12NO7UnaqJOSiqN/DEZAxD/xzu8EyqpYtT9Vp9IzjwE4fWRYuok7
 yJK/vJiRBkMsII4fMz535zf+OsEXAkW0eX18AW7TKlp/Mo6imCntS+2+cm/y4ZZP9eZM
 CrDkqI6HZRLpetRIB1qH5+6qARq4zeMfQ/llHjGS5cNDg5BNrPYTtR8usrLxPSb3pQki
 /3FHa2UWTjCsdJyhkBgRa1yKmSiqBjWCKoamJSKatgr3XVsAL2an2aQQtPepVl/9ipmj
 wWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796822425; x=1797427225;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
 b=FblgYyXYu3yaa/FxvQAnwdqDH8cDhOBkDUjKJTOf/oG4+zsxrY6mwcEm0s4mAGtQJt
 ZJrFfvh3AecGviTn3Xi5G5VH1wJ4SwaYOrQHO8HPY4C8itrLw22yYL+PDV9+BiOSqSQb
 ibItFfiIEIO3uajc67grCPgrv6OsI5XTIwJjf567JcLj4Xqib4oF3YpLBmfVlNg+jYfY
 jkgdjtFpFMeRrs2pQYtOGFYnzIU2bR0UR+YxSMQGB+jBue8urYYrTBmjFDSqRsq9Qm9x
 cGVTd4HR0pujzJElitWgymklshFgAFHwuBC+7y+Ie2v2gk1bQigZe7TP4SNV7wB/e/Rw
 5kGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGLtm8UrVYWwYLlFBWV3SBscPGfv/UHGu5p5aV6Pwzltb/oBixRuiGnoMt0HRXLWl17qNlKZkClBhg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfvIih5TQxiEldKVjqvBAPAwwbrRTC0vLLVk8FKEd6OPQNYBYy
 c3M/tucPT4zqrz3dqtJJXomK4Lu28MhpH8BPgjeYI/kjsBW9Hl2jc/31oDlz1b6PUSABd+qegzN
 ap6SnIic/TU9k4rRr+VCnsMSVP/qZObpmtKZplTsxDrIFY3R2jufX91M5bZ5lELnzQZQzDek=
X-Gm-Gg: AZFdTZdmM5yuSbdH+V38q6Ba9Mfib4RvRpLATvRM5j4dN/QTXirpWit7mIeZMdrBq4n
 x0HDkyiNDru9bErXm5XxtiolIgrnET2cmEd5RNCKTMlj3nRlpQExrMYbya0A4znijEiBHcMUbkf
 RqKlZykXcxVqlLmmhfoj8cw6h8t6YJFqd4p/oWt4pd3zSxNF4ePwH5JFa5N/lVL6KeRUvD3KjGq
 75QGjklB8exXxnlRq8wWIjxPCZIbKGB5Sc8q0GnKIHxYHgAOulkoY+mweFzw3a2qzy0kNrBTnXh
 A+cNxqA/PAN/KtZ8ucDE4F4Yuxb7t6Qnhcf8BfrbvfBPDAAHkrVQwhLcSc//vIKfWLf5vazvqj9
 kDjOkX2ueCtAN526ZWJg/oc6mCAXIQBJ8vWIjril5H4jR4T/zdn1v6vamSrYaXwLEb/NNm6v4ng
 5roMeEoKp3sMyexGsF+4/AfPTZ575GMwkI
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id
 5a478bee46e88-389bc40a3bamr2847023eec.41.1796822424502; 
 Wed, 09 Dec 2026 05:20:24 -0800 (PST)
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id
 5a478bee46e88-389bc40a3bamr2846985eec.41.1796822423717; 
 Wed, 09 Dec 2026 05:20:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becacae2sm18637161eec.3.2026.12.09.05.20.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 05:20:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] drm/msm/dp: don't skip the EDID read after detect()
Date: Wed,  9 Dec 2026 21:19:35 +0800
Message-ID: <20261209131935.604069-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: mqSrF-qFwJBMeWYUOFkMYdQ4_jGONLfe
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b195599 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=e_a1TOhTg1W6eA6P_rkA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: mqSrF-qFwJBMeWYUOFkMYdQ4_jGONLfe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXxEGkhZy9Aw55
 27d8wd0NfpVFRVwgBy89yshbOe/oJQnJjLLP6FFerp8THCGYPi+vA57B7V1Q6Kecwi+XGqv6TDC
 /v7udAZsVjb0lb0ipfKINJhEam0AaxEdzJwY5+iCF4B7aFRIMWH9zuJTxGxT4EpEAxXhado6Zbs
 hTMhDG4f8auZoIcMKEw7K9UK8Ha6Fng+lsq7Ju05QsptcXWp3UUi5fXbpJNfbixyWLT4e/YsaoZ
 RwP4Z4kDqIAVkDTSlHxqRm9u1uaYtHeVIBcWv/bSEfZ46eF0K3Hlo/EBIgOMVq5A3RjJxb/Exvo
 DzVjxd3rY+NGaoROlG+bWinp0WnZY7Jb34sExvsD7mC7gOpuJFUAUg2efQHKpBti3RmuTdlL3Hs
 DYMXssYcV9rKDzKZK/EvPkw6c9JT6mpX2FVjln/TusU3dUWeAR32HBHjcCIjxqNQwj0OrLw1IJz
 Nrje7ALpZGQiyD7m8KQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX5+CTrezRCKlm
 b80x1EvXJAMywlCBfq/LNA7w4zdXpvrfkzUnW9UsUr0ynKaJKA28aM4HLrpLg8lj0uwfKLBPlYA
 gYuvOknP9gsV8praFfkTAbn3A5oAPTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090049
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

drm_bridge_connector_detect_ctx() calls the bridge's .detect() and then
.hpd_notify(). When msm_dp_bridge_detect() finds a DPRX, it sets
dp->plugged and keeps the runtime PM reference. Since commit c354a5ff0cef
("drm/msm/dp: don't take extra references on multiple plug events"),
msm_dp_hpd_plug_handle() returns early when dp->plugged is set, so the
following .hpd_notify() never calls msm_dp_display_process_hpd_high().
The DPCD caps and EDID of the sink are never read, and the connector
reports no modes:

  [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

Skip only the runtime PM reference when the sink is already plugged and
process the HPD high event regardless, so that repeated plug events still
don't take extra references.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 5afe2b4037ca..cf774d7784c3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -420,13 +420,17 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
-		return 0;
-
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret) {
-		DRM_ERROR("failed to pm_runtime_resume\n");
-		return ret;
+	/*
+	 * .detect() runs right before .hpd_notify() and already sets
+	 * dp->plugged, holding the runtime PM reference, when it finds a DPRX.
+	 * Don't take another one, but still read the sink caps and EDID.
+	 */
+	if (!dp->plugged) {
+		ret = pm_runtime_resume_and_get(&pdev->dev);
+		if (ret) {
+			DRM_ERROR("failed to pm_runtime_resume\n");
+			return ret;
+		}
 	}
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
-- 
2.43.0

