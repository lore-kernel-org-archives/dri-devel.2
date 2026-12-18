Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F27C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBx+P3/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DiBmh7/y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A11A110E8BD;
	Fri, 18 Dec 2026 10:07:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8884710E8BD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:07:17 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7QIXW924878
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=; b=cBx+P3/yUJ7sWo6Q
 sauD3iSsk0BTSjMS/OyVwadID+Zz9mh7uWrIuTfxAGtXFH8PBhHOkh8+AfkDsJm5
 sY0Au8yqrVI86SzetlF9I8uBdbgCn/kOKqDmndx/e2WSPf5OyCtUpriCv2U4sMc6
 LaT7/bLB3CLH4OyGaisI2YpXS2/1efIk0rhtzm5Tam5Anlty3BGK/M3qo1uMFC3n
 Pb+k9keI5umRhK9s0Z+XLSCUin8dOnS1qbJ6GCNCKBA+hGKO+5sAymKmmfQvqPEn
 hGREcMx8+cSXs2i15x4tyFGJRUCftUx9f4eCuxzdZSaWDJAL+4uwGCiENj1b/HQG
 PaKY3A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu2sh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:07:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b93133b79cso1407858a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797588436; x=1798193236;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
 b=DiBmh7/yhUwQV7ZOvugQdEm0O1wR3hlqmo9PIsFaM2LP7M1WyFsKWMvTUQIByvVmtM
 4eJC2JiECnHs4mWEw00QSTfIhSAp3Nc/APUQHnnqnsUyI6c/U3b+5V+s4XqWmBHAx4+y
 f3aT7NwjJm71e0xOYcSp8Udgc1BNkpIBgQFnWk90OJvXJ98yXMdrsjyH/bM/tF2cE5pV
 i+aGhtkT+XS0iL6LUEd2bSdt4TgVh4yyV1q/ZYVo6GQ1CMeg3qCAoXVaVVOyHQVPdBud
 +CNMrEI3+5Q0kf31ZBMtbCoqW2Th13S3qAj48VQPQUhvlWx5wyYdgvGIKKEwITM1rxNh
 CwIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588436; x=1798193236;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
 b=2IkqSA08lwsF5ShJOTUe2tumWOB+kuAEN7DM2El7ltKfg0uwsmm1pltsHNI3fnfZa8
 bbxmS0jDBsEgBKhcx1cGs1PWdmuYJvSH7tJT7884D32Lzgf6QNZSlnpsb5LjmeQGe24H
 j+39BTzL2CX25iZDFkmSVg+lUHzEz5ABtQvUc/O9MQmocsDfcIIdA4hZ3NiPyOrPXG1Q
 1pH79vECkkFr4FuyfrkpWoK4NgqWz9Sgj+Ihhgovw4uyVoPw6YP+Tt+3jOITjRtwjpjF
 tygreYgRCWO3FrGCmsQ0PvMqUR8ThLDw8+JBXKWaamLqhWas3QAraJHG8unJititleBZ
 Iwmw==
X-Forwarded-Encrypted: i=1;
 AL+hErF5lhGXmh9NlW8JNKk8N3CDez+4kP7lupTvk8o7R9FfWvzr9I4VaVuBNc9OxGLjrvSv4l1JF0oMC5s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLWnqLggQtzgtdwvY2RhrIf0hg/HW1jYaD9Xwqh3U8IPVAFLxu
 UPVZidYs0tK7eT1va/g6G/xknMHhUkXUuUSKGAYK8ykhuPr1VDtoWghWQQirpDwJZC/a+gtzk8T
 7Oh1BRZZkNjCmIPt2gw7PpuK/WJsiJHGOE+GTcp41Kld5QFWmCTLG8k+yVyxswn0OHG3rZhU=
X-Gm-Gg: AZFdTZcBXoLLD/WBa7DOIwUVwtlry9fNDbBnUek+DcWwt0BY6kq36EY3sWxhkAHakYn
 lgOumHGX4b9VH2KCKc/KDUIEEr0DY6vCG0c9UqpaApAgu+SIawPk6ACs+y8/x2ruHbJvk9Yy53G
 q5vT8Fkb5YvU0TTaLgN0Kv7Vptw3GiWcjuYSMAJuwwdUUf0ND2Gj8O0vAxR936AtwpNyUpKoZ0L
 +TYSZUIsUPdN7Uov/di89/hxBs9HP9EZ6Qaul3cWKdWLeYAIROgHSS/+49wFHXydfNRzig4relP
 h55n8BtLPHbIvFhTYig1rL3uZoW4hlCPh2SLXSkEeRDkaGRCxY0zopGBSWlt3oLG9ncD5bTPk67
 EiI8Gej1oWLVOkTeWhPrVQxVlHJDA6mrScnT1GfiuMMa4UurLBRbhlNvV9dU0sMdq+Zv7xy6hEl
 u8BXipq2xo9Dg=
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b97013b580mr3909054a91.62.1797588436293; 
 Fri, 18 Dec 2026 02:07:16 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b97013b580mr3909028a91.62.1797588435758; 
 Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531975csm21212413a91.15.2026.12.18.02.07.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Message-ID: <e7d77d85-9027-47e2-b028-f4c2d4f9d1dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:37:05 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b2505d5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=xzrjMoarT9B4oULE4vgA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 0PfqYo4gy7rpF9Trtf2Zd18UReVU_Y9c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2ph8bdudnibq
 au6xwvt/h7aiU5QOg2Hdko1oSRBSEf/1E/FBr2zfLz0vVMJ8tFFRUT16r2G3iZF75b89ZTNCYLB
 ERUKYAdatLS+68rCu/yvcJaTsaji+dmF9l8fgUeBwg/qWQom7NjQnC5yiImnD4wo77VW+rKmZ34
 neoZW5ZSeg6A7IY49RhTpfgx/dtA9KoQsvGorjmFWHf1Kw+NJObivPsyHVx9X8RzNgTUVj7tgjJ
 7FNPEEIG4Cm/C6ViiYdTL0HptW4Kz47OaUR1XxvjeyPo4j/EYg013FNQFTc46arZxCd8crUcHVe
 rw3WXRJwobs95L8yUsb/J4bLrfSIKHU2e+k4YV5sAiHEergPKdYZij6XTopUMV1KEpLCDIH1A2R
 LOIHsVR306zXq3X1mtKPpYR1H3Y8Q94y9MN6X0ODgoCewciXo75ozcYFS1/1rnoDSWwe8kv3D88
 bg0rVrBHy9su4WaKanQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3w5GoHqQCFeN
 44BkqxsXshexsmSGZkHFHRFAPcWBSRgShTfrmXYjrDRGITxEE3oeF8n/eU8AGXK7PY3hpSZz0Wx
 PthdjxBg0LCfFRcFvl/fyopSqyRs8EA=
X-Proofpoint-GUID: 0PfqYo4gy7rpF9Trtf2Zd18UReVU_Y9c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 8:48 PM, Konrad Dybcio wrote:
>>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>>  {
>> +	const struct qcom_cc_desc *desc;
>>  	int ret;
>>  
>> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
>> +	desc = of_device_get_match_data(&pdev->dev);
> Since it looks like a v3 is coming, please add a 
> 
> if (!desc)
> 	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");
> 

Will take care in next patch.


-- 
Thanks,
Taniya Das

