Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AFC606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mr39ML/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkssFetw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 458B3112016;
	Tue, 15 Dec 2026 15:18:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9DFA112016
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:18:40 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1DN43191778
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=; b=mr39ML/XSHDQMhSf
 eADw0O44OH1/su86ZY2BNhXrNBNIkj2xUaAZZif/9K/vdDl5Z3SHzdT68J2yKqpP
 96RM2dvJmojB2WbVTHr13H90FxdmP+DR8uphCym7nrl1oOUGnI/6XpfbUJVmpqp1
 Um+VuNlD+Q+9+hHF470lYnKVGRX+7E3z7GNaqvOJc9VUvU2djhpMezcLsBHHuGCV
 b5X/4n/sMQ0Or7Ep9zLEdpSEIXpl1YVzi/5JxToUlj2O8iDpsQJwmenz5omR+a9D
 RDZ2gRWT+lGJ9VbkQG1IPwgkypXNU1qrPw2cgpRpc74uhm7QiLpD53ibgSRSF3oH
 nJpOSg==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2296-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:18:40 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71d11f57edcso58840eaf.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797347918; x=1797952718;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
 b=OkssFetwreBZHYIzSiPf7gwKxusqpIgMscXteGxVSwziU/wWI8CEGrlB5RA2Y7UxgH
 q6Ux7OcBcTC50+HDZ8CH23Pk29xSZX/64ZGv/cm258vRYT6D9QRbCv++pH1aMLhXR5Ev
 vAizT3KB4v/yKeNOuJwcUvzzruVyfvwStoUPugLbwVyicwav16EPBXWhFh9LDNdmNrMS
 EcXT1y2lFnqojsvLVfFSzSNq2sLmAK5jgTFMreGpsdP/N+MlDBLRZbtQvH/KTcUS9OT2
 y9dkvwbhAP0aGbMWSIceQKgbh0S3yBQDdLq6rTpj3BiP4A0iywIQs5AohxcACi7qBfza
 4X1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347918; x=1797952718;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
 b=zV6pW2Zd/sgRFYjs1cYNN8RBIhztm/eYs2Lkz4ncwACKLSz6E9nGmXPJ8obK39aLtx
 1eUL6myo/rjHWi/iuLaTZKsFFxNoWQzGG7hsKH9qAoWv2CRQmP5Dtkq2CrBkAwwDxqlb
 7H5jKrksumfWIRmaeH2LjUpYI/nM5D2SkAdD5ZfdqCMGAc8yBKJRVT0w57kLGpdeKLAI
 +vRHOS/DcRY7xOCFcEx4Lb4LB4tSE3arq5/mJqCNm9Ic31r3Ene99bDHdQO8qasQKUQQ
 W2asJgIdIFkXYHH9TVtZQI/Pvf1yfNpjFm81l7132/epVTh53kwt4uyEo5PP+ZwnEiFr
 O6tg==
X-Forwarded-Encrypted: i=1;
 AL+hErFuLaSgSp1MMy6PeqD02tuUA1Zi1ZAheApBpa0h/j8qNDFU+qe9EcGbh78Jfn4DFY0Fw8Rl4LLRCZA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFX3mCRdqO0O4Y2j8Ha2UeLRfNACYdOHyXFqc4ScdQ7Al59QMHR
 C4gjuC6FPcNtLXphYfTSULdeJIVbCvX6Gvp4Pu115LpJ3300MDD1Hgo01/VZuknqK8tink3Z6LG
 zdLUKoVryhx8WiIed1CUohMCLhZk8WviQeZj8kwZ2V0TOTcn/J3N86aNPz3h3L+DFnndpc68=
X-Gm-Gg: AZFdTZdWrIsYU8zmTmpBHq0UQM5CbYeOtsHSa7Lz5TSLveuWkb1rgbK8VkGSsgmuqO9
 Gf+0KuZYtDU8pHvMCbmrkfBWOemmWd4SaZiayivU86ldbfXOlS9QOjgKF2Etst+oUKQpNK806l7
 zCRqyFGiZgf+5bohOENSofHi0xuuCW5DUPkibCZ0FmWtQZONnSILnFgJxO4PyJMFYQLOqCjanK6
 7Unfg9JJ1QZEAcAuJMKr+8vDykUrZHdEyXRzsCpCPwhomuY+gcn27WLSveS77aoObdEupSRaUMz
 514qA+TIdCtxf7XoDE+O/W6hEwrnxx22A0wN3WbnlRijf0Q3pezHHrI64vXc39bwnxNMTDghmPk
 FAJthC7OHYXDjPDHMzG2CiUUoOC5cgz0R0hWVwgwYJIU4oepGX6xTchGpdXyntZGIm4eHc0U=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71c52873cfdmr16434168eaf.0.1797347918276; 
 Tue, 15 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71c52873cfdmr16434095eaf.0.1797347917621; 
 Tue, 15 Dec 2026 07:18:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578919fasm72347066b.51.2026.12.15.07.18.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:18:36 -0800 (PST)
Message-ID: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0da9xnjdT/db
 inDooZOTF9L5CtdWUpG04EXSLPaUUYBY+uL/sWwJc9+qVgXNBZEy45fZ2vNmMMS2kM7C2aRZmdn
 S6zIdqyWyJMviuJRRJ4PwsOODgMwTzM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215a50 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Ga9M1qVIIShf2dQ37SIA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: M4IWF-6M2CqE4W8k_2VGLI1k_9dMZ2Xf
X-Proofpoint-GUID: M4IWF-6M2CqE4W8k_2VGLI1k_9dMZ2Xf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/uFpU6WtBuZy
 uFEb6C8Z79+vsscMkN1M1ewTgU6QIJGAkjuYHHEyR0lK8vfuG+Dc0NkETf6gCktgIC4u2Bfr+yD
 c9ZRviz8MIei7CQM4uklKs4mjelsQldy3HSXmHwsnKIJpUH1bxmwCw7JMhps4A82vC+G4hdVQJC
 YkQLAVp6OxF0wvErQtii6wXc2ZWJI8qi4jRNLj/5zc1AjyCGXYOqnfsbmmKOPTcCseWhM9m45We
 01J4gO6bZFfp9GCmkXhgRto761H+EgvM/x4umRHWap/HhR39yH/3w8u4i7l/fjkqapC6gasA7zA
 bwA+8aR2Qh1yIB6fXISUqUNU7Qf3388jN2C/+eW97nqqFGW7Y8QZPF/dNOaIrPffjAye6R8wNpp
 rHcg1QSyZ4R538m6gJSdc+qjKC5igGbynrg4/p7wJzZ1QC1rYsmmzPEQfiouedrIogGXeM4q71B
 CgIYRdNGdgt7U7Lf7Jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]


>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
>  
> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc = of_device_get_match_data(&pdev->dev);

Since it looks like a v3 is coming, please add a 

if (!desc)
	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");

below

Konrad
