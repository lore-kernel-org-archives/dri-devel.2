Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B19606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Voa15xtj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 099CA10E840;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB3C110E840
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:29:58 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIuh7v744495
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=; b=PqnabzkoISnAQbMQ
 ioVjAV0RKA4Yfsf0EonI40P01vZIZzuRXFQAjUzBLOsO81qPJKqoUnzcYnPZOY71
 x/rmxZKfYtqUeuNppun+ccF69eGj9aNVrXRW4UUOInjpJDkE5eI5+jjlYtVF0fOo
 71TWMt0zrirgCzxa9Fzr2dOn+6+9dzIFxIh2ltVUnoKBMug/WD6YHEPAjJ0cM2lF
 /2vB6XlpwQm6qUXgwDgciuTVBY+jUZOsKdnaTual+/F8JNTVqQovmjI/SXk61Omz
 eYKouf6nfKbX/OZbbq+40biODCFUnjwf2yNoWdcDkMBiNIyOOq1+BksLPGec51OJ
 ZkoRSA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevut49-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:29:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bcaa0b4972so1982960a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 11:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798658997; x=1799263797;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
 b=Voa15xtjhjjxiuqowS/UxifSezbbODe6yLywIWFEMzxg5KfLpj2GljbEQGNkCTqiBo
 GakyT/XiCwnzTFam9y0JhMd2VTayUXXq2GzXEb8eV+QXtDkRa3/Y3etKxkBdqn+/6vOz
 yf5uVRFn2tBSGpw/o5MAVUQ3Pad1Wbe4qCcRO+rJUJOdhMhcyzndi3GA4BDtzrgArQS7
 yCB+NFkskN/v2CU4MJVVsqCcW4YVJ0/qV+xb0rQvSM4lhkG6mK7RxaoahI0g1WVf4pFz
 CENJkxBVoxjubOHS9AkE9wnH0gN63l7NN9/fGhVsRS2/EqcQP6+GT5XbgzX6Ospr9ury
 jibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658997; x=1799263797;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
 b=qWiC1YtZZVU4biDeDW7JLUcPR3z1spgLSsxGr/EUhhmAKEz0elSDs5BXfebh0O95hL
 7wzPe5xh7RaKv89X1xasObLWfmjyfleimp9QO7DiG6cvz1/zdxAFJr2+Wx6lywQm17VW
 diOV9/91aWewiCVKoh8t/PnWaGREr2JYMTR40RdjE/pUwMb69Es0CGQDCDT/q+XpyygM
 JCgJis98VD6VLLpZX7LYFo+NabFeyK+BCtWLOgcZyUUnyy/ypCuYhTq7XSlIfdz9A5DZ
 zfvG8+hwQOl7uImnPNEcfSLjWZ8ofqbKa/bPiGqu1hYrVTsTFxATSgrgdbypcO3MQtih
 KT6A==
X-Forwarded-Encrypted: i=1;
 AL+hErHBrdeV6k6RPqIJCltWv8jxjch1ZjwHrQepybFEu1hzHpn9/qZ1s5czqn/ZaDxl+TLKwXd7frEKoJg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFv7rKCOj+NopGo+HQPAEsd25Pw9HpQxrpzcqT4Ooc1ZSMSBNaw
 nzN9HsNcVbvftNAV6tBcFmJmactVxcy0FBWHtzz3qhBkIClepC72yxnk9/IYuMdxpUqQNLMtfZP
 4ktowqaqDZoVtfp8q78hIvHvNVvwSe45/IwWq61B4mRInAx4bYkxTCzzjnLlcX28YKw50kkk=
X-Gm-Gg: AZFdTZfF/FE8GxkbMUBTJciecD/FnlVUgN3pcbrvRf/1fKTJD39KoV175JbBgboybkQ
 dtICxXD/VSSnXYwWwNKfDFjvosvmO4Nn40gBdw1kBSTbSjeK7nPrlqUfCSQ0cquKCZOA6G1AlOP
 9vtjjO9PNCFJaALp2v2YBW30xKREDlDIbpA90nL4E0rXWvu3OLe4M6AQTwETm66r7MoqiBjkWUf
 8mNs3azPekZkEV9njSk8OR1tFc4xY03Or7OnPvhX0K2mKxlZbc2ZIWZSgw3BnaEraptBR7n0gz/
 lumaro4Y4hGla5zItrCqxiA5cId5lydeLIYU5siEP2Poc7zFQ2tkCrGvKlOEsv67+13Ku1Lo9IZ
 ZhOTOQvzecWpSppnpQb6GJmD4go39aOqeBiUAwPe1tzx0Udb051ud65orWnjmdqBFPAUwbOoXBo
 vod79UOV2q
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id
 98e67ed59e1d1-3bbc4060688mr19473836a91.46.1798658997332; 
 Wed, 30 Dec 2026 11:29:57 -0800 (PST)
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id
 98e67ed59e1d1-3bbc4060688mr19473812a91.46.1798658996829; 
 Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm58093104a91.10.2026.12.30.11.29.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Message-ID: <7d252fa3-7291-4cee-9634-bedc244f2068@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:59:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
 <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX1a7fKp9Ew0CE
 W6fbYm345PVg1Da6a29qJwzO9s+6yIPqM5kObG7BV9gPEanVoyaHan/QKVm1JGmikc9M2NBIyvN
 yDITrklgwSUY7LmZhRvD/+gRxX7qeQ0=
X-Proofpoint-ORIG-GUID: M29uEd7QZYyuDUg4SfsWy90QMnl3UWsa
X-Proofpoint-GUID: M29uEd7QZYyuDUg4SfsWy90QMnl3UWsa
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b355bb6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=GMqeiC-AThkal4myrkQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfXz+sxW5cP2ePp
 mmY9n5p5mqbZjlxuaUePxlsBIWEm/tAmYThjbCrPZjAVWMfHWi9J+6gJ0C2EXUqBScZwbNlIDbR
 a0k9O8hGo15cMwdJz0JxUUs41C/OL/jJArxO3ZbHw/41i27StV/PrP2HK/n9XH7jFwJX8QwMT4+
 XPggrRJZogEtv1HnvkZDb03QyEqDF9n8oI/Aka2IN+8lz8UESwmzMWwQPlnOBy9wMbNKRvDrHoP
 Kt+a0ZUvATimBzLFE94LR2BjQNHGS6+jah6rVtRg/f+MtEjXA8/X/cmyLMk8Xfcbzs4iqFiLHuz
 S5HsuE6YJulNl1xRqZWrfllU3yhFqJuU2VOG/vzfJ9RQcQn14rXl+I71ESOqfTR58yz8rtt3zgV
 HRTxtmtAZl9yT0+BfrrgQrjr6krKvmMTl+RtNQVgm1e6b/UtttlM5yK1Rt8TMFyphIIe5mBdG8s
 8PC0DAc2qfvtK/poE8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300075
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 4:43 PM, Konrad Dybcio wrote:
> On 11/18/26 12:00 AM, Akhil P Oommen wrote:
>> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
>>
>> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
>> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
>>
>> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
>> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
>> clocked and powered from GPUCC.
> 
> [...]
> 
> 
>> +&gpu_0 {
>> +	operating-points-v2 = <&gpu_opp_table_0>;
>> +
>> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "gfx-mem";
>> +
>> +	gpu_opp_table_0: opp-table {
>> +		compatible = "operating-points-v2-adreno",
>> +			     "operating-points-v2";
>> +
>> +		opp-468000000 {
>> +			opp-hz = /bits/ 64 <468000000>;
>> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
>> +			opp-peak-kBps = <781250>;
>> +		};
> 
> No speedbins?

Sorry, I missed this question. Yeah. as of now, there are no SKUs.

-Akhil

> 
> Konrad

