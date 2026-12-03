Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19887606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FtjAJ/P6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DFAA10E564;
	Thu,  3 Dec 2026 10:37:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA45810E574
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:37:14 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGQ3J3072968
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=; b=Th6XhCMnTRBljtFp
 g+/oipY3iNjMy9LdQjO9ar0Df8iBJeuWCBWf9eYv8hc2MUFowv6T+/voJ/irAu4m
 Wut4el+O3OrTskHHHREz5611nIDTXTiC+dkmcVC+Q9ch5xktE9Hsp24kaPbscmVZ
 LzcRZIBXxUvHn8cEoTsSyIhMnq7DUD4i8FO7Kt0idbhIaxLbwfqRvWOQvpiIyujq
 do9Uk/+QHcV1YSDt1IFNu1VQ1ozuIza+xTOCveUe0ALH3VAMgz+QRxPOd+lhf15d
 2J/2lsPBZIf8kQ/7+vNkbmEI5IKykAapJbVg+/RL1Iw1h7z1fLog756MIa3zYPtk
 kpv7cw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40yvy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:37:14 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cde02b50dd6so637498a12.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294233; x=1796899033;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
 b=FtjAJ/P63RzakjsMzwpgClxrZ/ZNicLThquFT3ir9N2VJaJ0VIxtBE+HPaJ86KLICS
 Wg0G3GgU2daoN3uP2CpOADlXdZJVrLrNrkxA6skEpUir6adIYAPlb9pSzxwMRw5E/4nU
 CQ4SyiiYjxI4vNrdHdvmoxp+duDAEUFoyxLeW2xKraW0fUsBnAVj61TbJhqcD5bK9oZ0
 cKftD2PIZtfqNHMePd5vVOOixOX17ytZR0COpgEKcpCaVyjCOUVvrPjqRg/g1KQpq2Nd
 lzTWGgxS8O2s5aTlXK8NQkwExV7Ij0QY8HkhlL9dM4XnUlr3PZ5vUNHuKh15BS5TcYVh
 wLnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294233; x=1796899033;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
 b=okefIMxnksx5wvp3bf8JCYX2dmynO3qkDulsDk6HERCsDkYNMW9leId2p0Vz1aqRzw
 H3fpiuBx7Pove7xKoCbumZpnuhX6CkYRwGDjs4eozVU3BD5U0Y7YnKt0XEHUftqkPqW4
 dIQOciQL5yTKLtP3crJwf0yOcI8sjwtXsdItBPlV6p1a8OWDhg3mv7hYGvaY8TY4OGkI
 o3i4Pk7KOOk0p6jjXJ78XU8MikjoGkg+1/50dp6hmg+YfxK9VtpOLxfFziQ+f37ZHTyZ
 icPMwPlHd2zyfLApmotZUibeDwAijUF9GiSZMFGG7CqITt1Xc1wn5lSkHsokBQLBB64N
 l+PQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFczzLmi3eR6veAfhwc16gIAsc8v7Vg3XtHHZGo6at1Za5eNp0JzBGkEWuZcRrQrgAzeqsfpDCI5fY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8S3MUGDFI2R/2o2Zd6steaBGOs/391zNpO0AbgKmMZwS/iARk3
 70uhQsKYoCUMtNCr/dMKr94C41dSBLzCOxZNMsGzP7rwAAM1v6GolaiimcwfvO/tFy/qTs42Q6d
 S9TNOF6Cq83z9on2PmZCNrBAsq0i3YRVnaBWJeao+VJcQcYJKgeMVItNHkS5CMpEtjKmLLTc=
X-Gm-Gg: AZFdTZdG0zecSxMK/pIW/BJTFp6+Sws0E4uC8q0c8EUSfnbcbM/FqUPJW7IPj75Qyi/
 ZoE5T8jCji0vp/fHzoHJ8eg2tNa1lBQgqrW1qSNGb3R31yw5iMpihHczeeGQt7Pj17QzetW8L+J
 PHTjwRhv+xWee5HNV1Yb2tJh3LYvRXlPl9omW0Mf7WQBiwsS3Oqf/w26PCvUko13jzqXaWcxjw4
 fPr/8tfuLNYQPRpeSxc/O5lUwO/FsWAxJdk38UL8I9r5F7Um0W0ebodwgEL5+qMrxAk3u26tR1+
 Ex2tT1FcX76wLVHNWbVlidlThpkP15+130PqLCWfqNqYJrQStTLjneyyIFDFmzLt4Sna8spTkMz
 MpxJ74cgH+HDz4xI1Nzb2dsef4m/X+lLJtx41rdo+TW40814M6vRXYyjUtVMO3VU3d5qGXlY42A
 Tq
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id
 adf61e73a8af0-413f757d1ddmr1240876637.22.1796294233407; 
 Thu, 03 Dec 2026 02:37:13 -0800 (PST)
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id
 adf61e73a8af0-413f757d1ddmr1240857637.22.1796294232931; 
 Thu, 03 Dec 2026 02:37:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:37:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:14 +0530
Subject: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1016;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XpmlXHAXMBqmX1oiOMHmWG9k7h7oWVdLII7Kj4Y9tE8=;
 b=8mKe0a+59kyNsJmMQpACa9Wn/y0qge+D+UxB8FhAd3/3jZ2sYDFyQ0jhs/vZlE9/r697+07cr
 eA1jNC1b/FIAFJBqLY6ktL6vuvd1tV4WBe0C9V4jL1zXe27IRmlK6f1
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11465a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX5jq5DOeCLAVi
 gaakwHPzrcARAi8dyw6wk54cxompgMuFJi/YjtkrRyH9uhMYaLzkwdVzp5M8EhZXrH5tIjqsq+L
 jGp87wUDFuTPTbNBi1DLVp6NAFh+sO+LVu4LLLg3UtcUBnohRwwDpN1xCERTF23RjSq7XxOLhyc
 gbGlXCwPI1rWFoq6yECE8DvyTGOUi5pErexS9IvHKVFEJR4vBhXYravgs+ftEiELuofJbqedLrt
 R3rvm102mqc+WR5vtHNhU8AYI/36l9xIH1IqRqKX9+f3Ob0hIhVZ2t13QZeZgKGVHTfmBNXkLJx
 DLMFLBiolVu8T9bBGkPJ0QelTdCUbEYpHupWb+d+gkmg5Ncv96bV/jf5jC64U4Avd1wm3cyiSFj
 TNgZKoT3XbcXTSU0zJ8T2/TkLum5rlyvZNKLdnfqGk8e7H6EX1o+DiEINjCVtfw2vdxsH5wkq5c
 iFILPvF+QQQYHFP01vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX+XG4J8MlqyYt
 epwCNv+lvfVmzBYQlnqTnbyzW6QJ68N82Wb3Uuuai0XFx+d5vk2iFvZHGoEfiz9Kkp1EELCR8xn
 n3fOXR9138tUJooH+elau+sTFgep+J8=
X-Proofpoint-GUID: cZpkic-nH_QJ7ueeFVgMoRjogJPPgouS
X-Proofpoint-ORIG-GUID: cZpkic-nH_QJ7ueeFVgMoRjogJPPgouS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added DSPP blocks
 - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

