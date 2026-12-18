Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913D8606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5MrwEyV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDDAC113551;
	Fri, 18 Dec 2026 10:14:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFD031129E4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:14:31 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q4BY923260
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=; b=LhT2h4MrqmbHyVie
 hQtr/u9IMmQCcLyhKu1fNm45DaU6Ju4r2cimZE+XtywJx5iVnRQ7DPXL770oJhbb
 CeVE/N55zY9T8ethneBvHsxJYUD/lsmAGrFLB8k20ZPwG3xJp/X3tHeCz8wDz2RT
 AUGnM7qihUUIwnXc80zQTQv7pBOeHsStumWMM5W0+tC+cbljYehNW9CQymYSZs8K
 Kg40B0Zp8GMSoqipqZZxTkTAmDwfUeS8QjMwctkGXHeb2UG5rn1s9cYZNBgPd/Lz
 rBN+QZvUKaESv7bpaI2ljiZTTn2mDnqapMUrllGnuvBf3BVlWcvvrW2I203XidTD
 2c8HgQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu3nb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:14:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b960b7c547so1813379a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797588870; x=1798193670;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
 b=H5MrwEyV3lZChKD8gdTckwFA3ph+DyQDCskWo6e2NhD2NfDmul8/6P4YrMzpr/nNAl
 cFFg1ULJu2R4Vs909UrsfIIVoMj07xvcaUw/JbhW23TnSoYhY6ym8PlnwUUIqctVviFw
 UK90a4urQ+gor9t3w8aLApNgXlHHZvgE1/KSnqKnljopUGPZIMUcTtFLcm8fLCic0g5t
 8fBySx3Lfxwbtu5PKNiZ1UIL1hCltfhkJxDXIFjgdSSSK+by34ofupDs6CDp4PjmWQbX
 Qw9DrmWiOTo5Qtalgil8hUIIP7hy7c5MSZhKhXZ+6u1hQgEzuRRlTN7n/K63lKXEe2ns
 240A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588870; x=1798193670;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
 b=HVzKLyvhb/45YMmBUBo5J52gL7/8TD+Ri95883vpm1WntHF4WAd6WGOYMqyRusDW0k
 4gag7MbpQ+imrACtxvTeUbU6FoTuBKFmaaPKxx8nqMK2WnNu/z8e6Y2GludZgbwKbCdD
 9dHm2TzldDOlLMr0dCySv62NrR+9DK2XeeDN6Ir/+PT4X3ynG22voJl25FLaRvk534ag
 cH9UtfhZTI+vcPpwFlNffRVcKBCRVRkC/L5c04exTBsdITSSf1pPmKMtOU781fjNzLtb
 vMOmkN0sxcPdGaHejCqQskF2JvRGpAbPYoW5grGWHiUbaLDFCeQsQSDTo/uWoHpQYJlS
 5+Uw==
X-Forwarded-Encrypted: i=1;
 AL+hErHvc1TM02/ZNgQvbyedX3OF9dZ8qgym/+LziGs8a7rq4NW1Mb90MS4TlbrUJGTmMv12934M1h6kejY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4tabH3rewsTHglJNVV4onRCJfJKmiqlwUnIx6y5QsYgnaWgps
 ULaIGB/+Su2eYmg3+0Po3SUL2lumCcLFFCBy7TKn032qvG4TYF6hrE5TrdIT6D2kmjkahOnqq/a
 T5DcnwZu1VShlJ4cxDqOSbc/u2qbNvWU5fkY109TOOJUFdWqeglAKT4T6tXTDD/mrHxx26Nw=
X-Gm-Gg: AZFdTZftl0ZIqQObCk5qIWgR0Zd+EVUzpUmAyb19RDnkZ4XxEthlQnAHQkO/pvGW0nz
 9w7lSKALINbCWqlWB/7lAX3NT7Rx5gW+WdsLRjT0e+DR+RYXTIIGNIxFGDE307bjqjbWhDhQVE/
 TQCmaGvRbAAS5bIl+fTyAaqCTT8K7sPxqjjfpLsWxxB8SZiKKgNzJ850WxHeb++brwhRh1o0Bwt
 4CzsAuXOR5rAc3B8Da8FmuvVvcu/+G8V8XfIFv1Q34kZJXbJ8oGmlKSvReal8nisJg+FYcNk+rX
 IQGg2V4cZ5jNxM43FCvVnd4BaR/fHFTX4DJvX1M6hAMWFABGTfFB9wLYyhmaucwYgiS8A9EiyeC
 o3lE9FWG7VAWgCb6IEbuLXYPtbuLL64sqt7IZYO9+Svmp2JwgZTcD7C5bVKC0htM1dKkxMJnyVm
 yG7jLNpdg+nsc=
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id
 98e67ed59e1d1-3b97023caecmr4102992a91.35.1797588870251; 
 Fri, 18 Dec 2026 02:14:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id
 98e67ed59e1d1-3b97023caecmr4102955a91.35.1797588869761; 
 Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93488cdccsm21504027a91.0.2026.12.18.02.14.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Message-ID: <78a41b0c-6cfa-4384-b2c8-86c77ab0c46f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:44:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250787 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oLb3PQInjMZhCtYDMWEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: b5AvKfkUHemdR1v6Yaci9gN6QJDKXI7x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9Y9taX6eKj6u
 D16RpiaV5Bb4760BaTJ44trnb3vJprHDdoUBc1jVCW/wkujqRW+69WWUxd8WkgM1fTSxkfLMFpe
 T+8I6US496Z8Kct8kKrlbUEnEaW5KcosVwlW3M9EWtV4Rvvsju3ewjKYwkhTd0IT/KH8KYM+ZEi
 hdwpftB7MDMBgZU9lHSy8+r2JIm5rKrMp285ONL+dDHkkdemPijeYgiUzvQSViAmAiPVOWf4/Lo
 MVwzHisWWxB1GMn1JDwB0o0tRa8p9yYB4EvQ6+UZR5j6Iu2fd/3/VykGB6xrXueGYcH+w9qbmGt
 E5Z5qn6C3TcfCKy3gHI4x9HURlErpv75H2bPIDLQdDH1EgAqyBZzr6SDr+i1SR3b6fXNVTcjotk
 xE1zn19Xe0w9Dp/FtGncBr6jl2G0m6jXFsDWtVgh7axvJ7y0/jGj83Od0PCfFsygGh6oMX9XjyS
 rdU6CXSjIafqThXSguQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/We5+Pp4RH4s
 xptA3Sz63+1lZHpc9LBgEpYj/6etE18go589YUkqQFZjeTbqsgkpPG0RQvQYlojK+XdKSksGKil
 UgMZMJfa5asrS5P2Gt6+0qIVYESPc0A=
X-Proofpoint-GUID: b5AvKfkUHemdR1v6Yaci9gN6QJDKXI7x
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 2:37 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
>> On 26-12-15 19:00:36, Akhil P Oommen wrote:
>>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>>
>>> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
>>> Kaanapali fallback compatible so the node is bound only by the
>>> Hawi-specific driver descriptor.
>>>
>>> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.
> 
I will update the commit message to explain better.

-- 
Thanks,
Taniya Das

