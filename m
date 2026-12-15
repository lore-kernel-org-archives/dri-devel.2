Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88408606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OO2066mb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4D9510ED80;
	Tue, 15 Dec 2026 18:36:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85CBA10ED83
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:36:00 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwI4S434292
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=; b=QktTJfuFkE0AHW9S
 xpwJk0bKVQriI+3SsX/wZNvZUn24RhdqtRWQ6Uwo3y78ukXkeXjkfeNGDXQP/s6P
 /nu5ZMMKRAEl6M6onvzvNiI+gYCYHywixf8RN/+n1PNZGTyvqf73XiDhRVupuW7p
 kXP6/1tHUUq7NGB+1nYIs1/2tZsg4rAM3i+rjYD9/vr5m9qnd4ESB3WWFT/1wkvI
 atgOTkFl/e/BRw92t/0XK1EqaLjvA/n38dPSRi8DVL8jSFHe+EbeeS5thBbDj38D
 wODcf41gRrkOiSJBs3n4+Snvn/ZVUMgoPVKMYqvpBIYrK2YHLc+vD5BkyznU0587
 omO4NA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8rvts-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:35:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7cc06b9ca9eso117614137.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797359759; x=1797964559;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
 b=OO2066mb5kw1GDwfkfMbGPYSgfmYdQXi/1AWERS30yv7oV/XJ8Nzde2p4jPtBkFkH7
 cNWaPUwIDN3vLAF6wEL0PZY41h29/SHNzsjdADYi0QmDH/Dk+Aztuym7aZptts+LyhN/
 WxoDPoUN6IAnaiidbReCHpCbek7+eVAILg2sP5azq2oH0s3ZgzlHvBugY1NaRHpDlp5R
 erGm+7BRrluURCgMfzcICNybu/vNrRVFcwy3/l7yCV6Lus3o2iJHpIWB6/UYxP2lVM6G
 /rTzlOUwxBC6tj2yEqvHOAxzzZ5z64SXhClTeb8ulKpvNUiGwKg2BqmU3TXYx6QS1alw
 SW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797359759; x=1797964559;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
 b=JPokXRU6eZ5Ojvsd5Rbn1MvK5G/UlLFRotx19YGtaje4z2VKw8tsV9tpVq1kaRPkbi
 mjmj8gUOnjJvklkC7KcBrs6Rev//KV4FgBxKid7nG6tY7WChpfZORkY7j93Uk6cf+lN5
 67BSC2aQPaKFLR9zzMFaEuw049FxOa2FwkEucSdt5IaITL1rP07b84KepIerU58bjCdl
 YxAR174KLV6F47ObcO/anMghxMI9XNHH2x/ptuBM3OxrYQyqn+WKPsIM7L2K4zlNEmnH
 SHm3fLsIO+PDsYTRMnP/AJEp0jnJTdzssggdvEN8cg3lVHHYvVOp722MSGkiwo5J4hfI
 mRtA==
X-Forwarded-Encrypted: i=1;
 AL+hErGmW4Sx2WFvRWFOjQKX3F8H0bIT5WIyXhl0egyY0Mzdx2zk85Uom/LbafwuDKpa2HCNBU8Nrq7xjS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7myBEl4ag3MzVJ5xO8wAdZzeOmexAmT7/Y6ozXPvuxnNQIK1P
 0T+LRAJ7lpT6A+z3ByYetj0Nl/Q8G5NwV3VBWw8NGEsFjeO/HoMydtbTaK5vQLjEhnnTJyzDOh5
 OB6nwgZXKgro6Q1g9zt/x3HpMBqc5uRKgjBV828ahsPbBT29mdFnc+xPBXjICvfxDj2wWulc=
X-Gm-Gg: AZFdTZenL5ulnre9BDZ0WroYO7LHHfjjMQ2jm16gC7Plu3nTee8XzJmi/NV0mS37El3
 G1Ykv5RcYa0li9CkrXGTUkg6MRLAsPZVMIuETvv/Xus8LyfTQo7ZhuFIH6NK3SWL9/QvLvbHe9Q
 YLclXoXg6a7J/V98NmnvREEI0j91lMLJGjmjluFdkgDx+jF85Hb/FoKDqvwVbxZKZvB35LnO4eJ
 PAiU87zh+tiu8WfE0m64/9qHi+gIFPPtxBNh71Ab13xauiih2TAfB2zlJz3O8jpy3HlbGsQ/4mH
 A1Kn6xechgM2gii3yhrNNZiNCy3VWCfVqmN0lTdO777l40mv63Wbh+tY2qOqofG4Ky1vg2JRAnY
 Z6/5coJFVkJX3Ncoc7PSsHwheXm9kcL8U7K+mJphFFJCdguZ2hrVdRh/7c1fZM+uOxZE/W3lYTQ
 ==
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7dbd021cd8emr307130137.19.1797359758697; 
 Tue, 15 Dec 2026 10:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7dbd021cd8emr307109137.19.1797359758005; 
 Tue, 15 Dec 2026 10:35:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b994ad4sm173975f8f.12.2026.12.15.10.35.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:35:57 -0800 (PST)
Date: Tue, 15 Dec 2026 20:35:55 +0200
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
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
Message-ID: <5e6dgs4tdhd5d2f6aaoletawdknwqadxpmvrwsrs23aw5osuuf@eol3j3kew6ky>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21888f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: Q7umRLAIrau7T_c-TtTZy6q1IscEKoJo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8asIjNCz0zOD
 ETTkIiZqV8ndBOj7HLi2I2pxNh0ou6QHY6p7wkAR+zsnFxs9gNiHYgABvpZkbK5yACo4L9J5n9m
 LlDotfecTkzJ7W2GBRxrkR1RfBQGo+Y=
X-Proofpoint-ORIG-GUID: Q7umRLAIrau7T_c-TtTZy6q1IscEKoJo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8uRJVdfjzjOU
 F1ADOYKQqEynvEnMpvt6T8L2vnsW0htHobLUykW2R74AUxmOVS0G51wDhTHKpEbAcyRF8/VqWzm
 m4k6l9rRcu1VdU01ug2g+/zrmGyhBgoAkx0hz4nEOSxv2j9QtS3JmGrwrtjkNbzG+WlzRifrxBr
 sOaqXY34/c9t5QexoGThAY9xFlM8OMPBkOIoV9tlDMVSwmu0og5UYodO54k6lm1/QzqRGJyGcgS
 gx8uJd0kie0eFmMF9dNiYc/URDRKq2KhI2SKwWDQWvJ8Bg9X1YCwaPEvqj9Atbt/s5/DPXLJ0Iq
 /jV2r4CX1ET/aktiaM+SEuuuA7o18s4HPqPUOQdqT13PZPACJCdwoSGsETIvIQy6Pg75tsje5nK
 jyFjL5wV/n0SdIrqwzX9S5WzKXtQxNJmz3gRAg7bRkjMtuf1uYwMVI2N2ouHOqEsLslnxNrE3iO
 ayMyT0xb6X4Iqs3Tl+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074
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

On 26-12-15 19:00:41, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
