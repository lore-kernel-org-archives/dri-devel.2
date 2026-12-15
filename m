Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C1C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWF5a98r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6037510E64F;
	Tue, 15 Dec 2026 18:37:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0676F10E64F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:37:07 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwqZ23144671
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=Iyu9ws48A5uO7gkaE3gKxY+C
 EqzlucYW5kBXRxyRXdM=; b=kMP6y8fOYhZcPrCb/zz3uZR0naix9lO/kcVCH3P0
 61m124bnOJktxl5/BBFCIoPjDquNLO/GVPWbDwB8WaNP+sN6p7mdeuVSLLr2xrVQ
 CyPPZNFbw1FMvN5lO4fliajYG7MCWDv+dt9BmR0OT2VwJok3SGA3hPHLXOvjI4Mr
 uknGZhRgFP4N9XhZMXZksDIupOgKfyijKqh0KTd1nZeCCJPq12p8qoRvlW+YPGoK
 Iq4NYLjf25ZHgMEF8a7QzAMSm23yUkcYVxU2LMPD9JxKV/fj9Pg1qBRDXELKeWDL
 Yr3quC6/9+IMUwLrBfafc2n69cb1D0PgxO7P97aU4m7GvA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma33nr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:37:06 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7db11133c3aso827897137.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797359826; x=1797964626;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
 b=JWF5a98rLN4NKMUc0rMWXEoE+21csCw2jPr+zawkSos0QVELMR57dAPsgmHjhG1c7T
 hJYTMUsB+QrgWYwOddsAFE6sK2xpTR1DqXNG0z71GYAMcdB72MFUT6fIaccg2fUghKiW
 BMqk7jZlGyWS8eL44jLhaUGgNIJV2dqVcANx0gXZ1HmBsIAbeylbhARpCEfCWeFTYgrf
 7mSVRjDup0HhOp8y6d0PX4stSm96VmBg5JcYDR296Yjsu5RPPt8Q/ysSFcODOTiGwoZG
 N+FVTxx3ZH8v/VUZPnR5kFf7FX6NK+kX66L1qzLaJe0vf0Rj+TRAv4qmeeXTQNYpV/yn
 6tlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797359826; x=1797964626;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
 b=t0wHvhgKKtoMKm8ZaSUHyFj8vUWs0ZDT5feYVbDfCe1zIBC74flkPEP8+7IN4HdUnF
 ntcSr1sVeIdiJ+kSF3FM1C+wtFs4YV704xAeNcY+gxPUFR2Yw0RKxMQ/mkzulyV8EljU
 tEJpdoFKq62cB4DW2ELCO9jg7rBBF33lPE/n04x1BLxsMcTvoHrU5frFFjQpmw9dd1Iv
 AAShNHSzbxobLllXrX/klPhibT7ZAhCRifsv9+GemGWZMCS8TdlkzS3vzBuPwdX4G3HU
 yBkvrc86Ra7plMMJOyBL3FP8FFcocbGCNOXaDn8pyS/zL6TF3OdN7wL15LbuLgh/+RaL
 qM6A==
X-Forwarded-Encrypted: i=1;
 AL+hErHdjln6Q13GxV9PBfh9q9EkazkCfzEsmkKiKgzqsJVl34KUznv6NiRex4778FefkQiO3sdbHhzepYg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGr66L6zG62euHfNWSU5pFqxG410+YvHfOHNPsiZljY6KONTzu3
 KWQxkQq1Ba8BZTI3kmLSAK57swi2zT9PyBzgPrSK4Cv+yzKSZNfD3v0TuyCGmnXrBoH21bhin1w
 slUaJ42hPE1K/T9KesBiZ9ATRbAXuBcEFBHgXlFXWhqgLzKmnAW7j6+/P6QTilEfvzJi24O4=
X-Gm-Gg: AZFdTZclftMOWQNS2oYQnxZdk7XRGaPkrnK8inLpaed8/BfrJ16m9RLMSRx/HjVtxRt
 eCsuv7blgDd908i5wR0lhT7F3ypmT0IFFWN6RBbAQiDd8i7/LRJh0sNngJmujv8oObV2c/YjYUm
 z0l9/cZpiVykCmmUdfg3UgAGRtTL/TORwIFoTeuqYRld8lZpeByysWAdh2OIQ8BO7Ac084Nno+P
 eQ5xeyfrqFiwvXUMZMglDzZVp80ncoUPbEnJnc+UT3zpwpNZ0uf6WOMOcSkoqzgsqMJkVkebapN
 Ii82jlJpJ9oiAKoxQ+Xu8swiXcQ8TCR2O5uX1HUlNmDgnuRuImW/c99sUpQ90ZIHc28+S5AMVO/
 YUjbXiCDE2dlIv1134fCiPEPLZ94P3nZRsndPUrjIcIfnI6OsHVROLRkZvcXLcV/8M+6fM8ko
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id
 ada2fe7eead31-7dbcfe6501amr253358137.3.1797359826113; 
 Tue, 15 Dec 2026 10:37:06 -0800 (PST)
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id
 ada2fe7eead31-7dbcfe6501amr253320137.3.1797359825522; 
 Tue, 15 Dec 2026 10:37:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm163347f8f.10.2026.12.15.10.37.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0u05G3iClmGn
 mzP05pfbrnKqPhpGtWXmWKPf8gfqT3TLQZXn6r8dvGpHB2s43bEy0XbSClj6Vdnxdg+QxzGnj2/
 7OPjIZCkqABRLEJJP5tZpytEDw1QjNQ=
X-Proofpoint-GUID: NgJvKWAYhQbVWMl1ePcDcta4t6wv5eFd
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2188d2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tzBPL-TomHu0MZ3JZtIA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9QhW36513U9b
 mT0fusioAWyY/V12OiqBDMUkGzVSfaIjTEn53bfBafRkXPIjU6wai84pZJS8fmcUGuUp7Ya2auJ
 vXTjIItX5fbOwlAssuoZ4hq4x7X/9oxSzXoScPA20azqOA5k/TrIuuXYr2kqQyZ4XfzkDc/RDnG
 0YfLPaDGyUBAWKGyvlY3fTjt+OHmkhSOALlJ8jF3fsyAa/GfgLJFnmLR8kYzQVMwFnlLGeIDxnT
 24XlQgXV8rvSnJb+/pNSAwhQdKjyz19R9B0cLCjPc9qXlhUcWzrt17QULq1/OKBBjM7pguG+lFg
 prhnLX0ndg1BVcj/rfI7J82yeY5/rzmf3skz4u8zhsiAcke6x2UBsExArA2TRELseYYiqMaIdFE
 UbqU8Qew8K4jQTt0GSkfztD/NW+W4hjbeyoze6CQDuQBezl58ZPZ3z43AOwXihv6KWm4i0RJDYS
 1LU2mQazCblIEXNm9Cg==
X-Proofpoint-ORIG-GUID: NgJvKWAYhQbVWMl1ePcDcta4t6wv5eFd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 19:00:36, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> Kaanapali fallback compatible so the node is bound only by the
> Hawi-specific driver descriptor.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
