Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6BD606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KUxcAZdf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1994010F0FD;
	Thu, 24 Dec 2026 06:01:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BB4810F0FD
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:34 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SSxL3721996
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=WpG7H90Y8YfUAG2C
 ctWjj9kR9xknMchYsIQJDj2+E6FhrJr3etyPuw6GZSgNBq578HUWU1fpTjzprMBx
 hEaXylhf9GLdKmuRg7x6r5Vh9fiHSanmxbI6NTGwAW4Yk21lnRp9R3KFLJRFx2ak
 VrQIZfHaSCTTr1pJG8attAZ7OdBfp3zeIjdWCRGu9CDnWeGPBJWrTBRdP6dH/b/V
 mCiEDNrZP1D/+9B3wnhKd0WVjxeQOxujIDjR+imKGEE20sN48MyuDVxEnLNY/So3
 4ZT7YKwUWJVqOwR05QR6JeBPXNASpRXAS0jU6HDRotgCzY86v/79FwIvmiGi3r5Q
 klfQlA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcth1x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f13f7adbaeso2405416b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092092; x=1798696892;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
 b=KUxcAZdflYTgdJaxrfD+6kBCBOuLq/goAti4xWar+V0ItEkxuLKvt9sy+p2Ogh5LuA
 y/vefqbOOjAGiQkFdX10KaybMNQlbW6edM/g75bccNEZIBZRFhR2xKMAwOoRGhVjAcVX
 FXUfAEPdUCIhZZfTfD/ncQCI4nAgSldXKfdi8mgfwm0Xq+Ir7AG6Uo7HDpTl1AbHDPMe
 XydL7F4pXrkSbKIMyft1W3m+XQCzrNr3sPuNNOUU21UcyWvYQr48Excjo0eALnqckGRb
 j9hv1KowU/j4v1z9+nN3QrUoOXJ+hnnQ8KKBYfncaBchxavQjS/aKlHVFlJs4AY3pnZf
 vtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092092; x=1798696892;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
 b=eBLxC9Zee3dNENPfpfIonKb9c7PW/KQ8UtEfmslMn6ZoDVXeDryBAOuKJ6ZYucS75b
 YfqkOkjqdUkHjVva46JBP+QLQWCAKKoNBObCPAWqmY0hb4gNwA7cHi9iNqiYAIB4cuHz
 NFbaTjDyQ/qAyd44utNYyDnvwS/ZhbNIWyLTWpdCNm7gVOXC/0k4J7aTDubM7GNFnwMa
 MMgPLo2ipR8DpAi2ThgBDJaKJcJ1Kcfoi+SSNZ0zAIuqbMMACtkYCzRdUcwhDSMz2DJw
 N4zTNUa0D4RSdXYkKpTiuKjVExUR+RP06p2FdMYvjogtToyCsSmeqDbDMNYVcSqWvUaM
 q0kw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPCD86tCqhBVZWt6QvWcRhxppZx6KI38ovxtHuR+aHqHwoSM3U0xw4tevL5DF4EnipZL0srUnVNcg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFb65FqQhY5xJV8+dLGnhFS5yCfJNeISKDbOe6QU8w1TZvXye1x
 AjzrTBoWCRQZs/Fj58W2voAEMArdFYQkNPEXFcGEEDq4kLI6xs3xSLA90jqtNMRPEomh3jmw1Ez
 atlOJzyZRhxBfT1DZqTXxQQSg6BVWb8If6nzyJ1B1DfmPYLfltDzGtoJKXCza0jQkvlRCnjE=
X-Gm-Gg: AZFdTZeoVs8XBmycsppqSfwk47wkstKUncCX/WdncJZbOiPCMAhlDuAfhb9HL/++J7e
 nNEng+z38lZG4fT8Y35X3wwbk597N/kNu9P1Qp5rVV1fQo7EANm8N5J0+VWvrvW9U+8zh9WKNjW
 DmU8UpY/Xjga1jtbT6uscyL8y6D/u2lzIGEVu7nb2aNxVoUgBRK598cLLY0DVk7wGZMH6yoZwxL
 S09nmN0/lJpTb9aMmH1PqoD5KyzDekUXchGoHGn4HCmFpJDcvgfRtdqJoVf8wp1x2hJDQa/+mfR
 lEmygKA5Y92YOL8AdRazCwrn6n4qHOCkr8OK734YFtFIo7nI4o7KRT8UDCzWDulGPbBVOnRcruU
 KK9ns/te5RW5AimuZ6iSv5PuCeuvww5nAJ0NJatNyajuSeBdAM38rddHarSy0H2BJWf5sKOJ1md
 LCX3FruhhInCkmqf/bh8U=
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id
 d2e1a72fcca58-8f274d916f3mr7415019b3a.35.1798092091931; 
 Wed, 23 Dec 2026 22:01:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id
 d2e1a72fcca58-8f274d916f3mr7414980b3a.35.1798092091382; 
 Wed, 23 Dec 2026 22:01:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:01:31 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:23 +0530
Subject: [PATCH v4 23/25] drm/msm: Support KMS backends without a display IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-23-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=wbey5voIBOq28+scqWCpI6KI4y/6ihaGkxvxGvAqAtdtp84NOBJu6uoyJobQUHK/sl2Th4XcS
 7LuIOOMPn/BBfDY1trvcVfiawoSsf8wWYN4rMA3uKKpj8aFMZZ8AyH2
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0Em3leSRQEIu
 deWCRk4gl/rxJKqG3/BBfS8LILcfVJN5U9liYGmqi5m4CWZ0YtGDH5dPWN90a8jqRySwVDC+aGU
 HzzY2rE96WvnSga5HT8I42LVF5V1Cyc=
X-Proofpoint-ORIG-GUID: onwjwCAcLLzfmtT67yNAK4Vr8OPU6Pcc
X-Proofpoint-GUID: onwjwCAcLLzfmtT67yNAK4Vr8OPU6Pcc
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb53d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxo8IdS0/z7Ii
 Av9Z2330ESWdCIrApU8aSMebGHKVKNk8oqdB1bnBkLxCUXYsVV6YKHikfuiNrUQ9ufDW+KiUTfI
 6FdFTUr3faLXyfrSIrxZWWJkc7AvLN+J8XsNuneTMgmkuzxSKk+e9hGRRldd8iDFGSq9A/2agfr
 veFE2kEXEp89zpnozCYf+BZaAaKf4CMFCy1n+lgDu6oxECZ/5EWhig9cCFb+11oQg6yxWiv1zmE
 K00Mo8BGPg9b3+j+huvQuf7GHtXxeGJE2+AFXnT2qmrU++hQ1Iaod//edWiUhteym3csNIJk0Cb
 gc3CGTn6rBEGeTt2IuQcf3nQyu3pEGifPigdfxii/bDwmvrleoxtGKhADxqlCWn0ePjP6jsjBG3
 lSit74M/R6zvGgRxJurdKLj7b4qtULbYI/gc8en22uAiGH9a2hTid02+5mT+DgSQplG8gRkj3cZ
 QlACESHG2FK3seq1kRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

