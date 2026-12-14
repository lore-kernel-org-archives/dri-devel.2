Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB8A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+EGLfwk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHLbxlz6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B386A10F65C;
	Mon, 14 Dec 2026 13:41:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A182710F64D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:40:56 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHJDO1079066
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=; b=C+EGLfwkaY1eu+CU
 nFn8S0ayNtuAJ26+zWrf/nMZIso01n8yyVi58papGzBgPmTSOl8p9TefdKmg9nmx
 o6913hsYbRTq5b3v64iWuYR7mtCUlys4e5ivhV1B5EwLNQf+tNVzVOXtnhMY7coP
 NBGuBDaUo6PpEUXC0zKp7KCUXDdHJetz3TP9rULtYl67KoCe2An6W3gAY2NeIggc
 4B3FuuOX+DIOTtwVp3sMudPGYv9guWumYKPnzYP3PgcxOyEV8wAPT7/my5jEumTs
 kDDJzDSWvjqLFNWJ6zAIGzOB2ccHaOkQP3qfpZ/0PYYbhFXp3pi2sg6Evn2lNLRo
 zy1pSg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grh1m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:40:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-9906ce36960so50548241.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797255655; x=1797860455;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
 b=WHLbxlz60k3lzLMgH8e7ouFcJA73IM/V6BoF5UhPka5pN9FTMdagxU+t+km8P8aPk4
 Ze3oLRKn7cxTEiIWNsldMvKAE1fQmhKq7pAx2zObS6ymE88mgrENTu1Gog3CMXWDYL14
 9PZUgpZAQu9+JX49wK1anv8QKm6VIXPNvhKFSJa2mf12cqlU8TOef/YWd28uW74+JOlX
 6hqmtwd4G+X8qSKIPFvL5kp0pmo6VCFce8FXkdlpxz6y+bGZkJGg/lUEv6Fy/OTvOejA
 z801UZ9D9drUVZIJgDkUZTvuWPewi2dVclW1oG1M837/oXcxq5OiqOIWUACTenRRgcaC
 p1eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255655; x=1797860455;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1tyeR0JJNa8TK/A0+MuNZgDbaa4TU4RjavFnr8iMNEw=;
 b=RYZCvOf/lKMyGgvFYITsBOod4lNvla2yXXEfjnspVtVPLD5zw+lOAuNSCIRL+jyINE
 Le6kqyFD+fW5pK8zXQGfn/jwfLfnytpksgka2Wg5mrv8Ic/i6Kjo9BGcpOouZgFgoQy2
 CCTsg4KBAD0/Uvyn2/Zg0e5yjCedrXkS53lA8Vrqe5664HqZBBCi99Akl4Z9xaUozxgO
 43OSNxYmq52jD4J/wMsfvC3PDijAusetzl+PHEd0LYYyW/geuqivsMOmlDwPl7sOKSoK
 NMvWOSBUIVmLgihyFT/GIMdUVEoHm8cfM0/hHv23w3knCBFZ6eTLUUSkGS+jTDNxXGPd
 k6Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErEEyWRe0r5F9fJiGZzUTlvAdswOAK2koDtm/fTss/WX8c+jRZC8Oo6vOQpVLoTK58dlM41OsFQw5xI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmyA4v1GEtR/40f49hIrvyuWCimt9FnkgUJK1pLE0G3zLlTOhH
 j+mje/5uicymzyfWSD3V6d9dY4cJ/i1zmKLANImQ+OJY79NLbrXdRtaI2f7wqV1bAuFNIqMcgnW
 iFrcG2LYHYOW10tbU8+htVHKlUklxP9PBSgp3BzY5BWe7zt13Ofr4vyuqZBs0cwAyO1isl3M=
X-Gm-Gg: AZFdTZd3tParTbVATpZJYxFkVsqRnsVMCJS9VKe0GkaeeylfaM/ZIPEoCdfu08h0Yve
 XStTQvlZxZb5WxMwd0xLq/pg6iJNd+Pqx1IOpoRSFN5OBrTnkFfnxOspBX1N+RC1+LQcc45wH5O
 VJIwicOA3pUuYwXIPavl1WWJTUFyUHimpqHtO7vHCFHgpDCVmdkQOL/vVg6E/WuY0FIlsEFEcMb
 NcHi5tDdzdozsagJ0kD33HrRpt9EnGgudltk9oYutzOYnZQhv3hIJy+a6teQA7z4p/IyLamkGxE
 jA69NWjiud2ayYEDoWKZ/m9vsgPtAB5co8kvZVqb54+yxqAwX4qYXhZltibCilE6QDJDgvfcvnM
 PdFLZ7PUA9FPpEKsyBSKTt1qcMpVBQcyG3toPXL3WdwSKz1cu98zbz+cZSicnwl9nAqEW1Mo=
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id
 71dfb90a1353d-5f17c83eb2emr3181421e0c.1.1797255655048; 
 Mon, 14 Dec 2026 05:40:55 -0800 (PST)
X-Received: by 2002:a05:6123:5d8:20b0:5f0:4838:5641 with SMTP id
 71dfb90a1353d-5f17c83eb2emr3181387e0c.1.1797255654542; 
 Mon, 14 Dec 2026 05:40:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017f864asm178409466b.65.2026.12.14.05.40.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:40:53 -0800 (PST)
Message-ID: <9d778a65-4e7f-4a75-877c-05147196a117@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:40:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfXxxRwn3EJNTx1
 tSVBrhq+Lg6waNpVFzevG1CWrCFupkvDfwNSS38UjJYeQOsVvoLLanNTrd+o/eUZs1R0I5YZQUg
 GDpms4w++1JdWBMEsDHbmBEAdnRtR5jDeCokOlbfB6xqSnCJdp0HE2+r1SQwMcPtJXiu6iHl/qQ
 NL3iLWhkgmH8aFAg7wjGPpVSVBAFkpPmt/1mhXvuDnwaCsQG2LICc1Q/eK+LUTJ6oyVslQxpmo3
 YfQIaUqEcfxIv6ycqexLel2oAKIrs5Dzqz1Avy9ZgRVPLTsbylnvi+/1ozKqA7Mmb3MhR4UXiF8
 iWGs7kFWuDN1BbQTyNLWaIlyanzR7FASOmoe9ksmD/IQqJS9Ze0/q2vW/KiINQZhEmPbvswH4gl
 qfbi78G52b1M74uOn75jP4zZ98lz1F9oqek8EMz6AwfFJXmofrZrLm4DTfP7f0QqtyICFFEQcmq
 uj6AdGy1BGSG4ORQUEA==
X-Proofpoint-GUID: DJSTlmHap6tG26xXBocqHqW9lUL-5xdB
X-Proofpoint-ORIG-GUID: DJSTlmHap6tG26xXBocqHqW9lUL-5xdB
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1ff1e8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lDNFIr9-XEEE9IdrTwoA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NCBTYWx0ZWRfXzFHaf/LgQLIc
 EsIgwkIoU2uF0bDAd8pzjlSYgPFRIIKkzXY7y9MUv7Lqd6mVeQiotvKqNnPvr6T86HAYubZrB3N
 +qTn98OQ4nMJE+P7BG+KBfacJCM7mz8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140054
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
> additional INTR registers.  The device clocks look different comparing
> to last variant of HDMI from MSM8998.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

[...]


> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,21 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
>  		MDP_INTF_REV_7xxx_INTR_EN(8),
>  		MDP_INTF_REV_7xxx_INTR_STATUS(8)
>  	},
> +	[MDP_INTF9_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
> +		MDP_INTF_REV_7xxx_INTR_EN(9),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(9)
> +	},
> +	[MDP_INTF10_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
> +		MDP_INTF_REV_7xxx_INTR_EN(10),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(10)
> +	},
> +	[MDP_INTF11_INTR] = {
> +		MDP_INTF_REV_7xxx_INTR_CLEAR(11),
> +		MDP_INTF_REV_7xxx_INTR_EN(11),
> +		MDP_INTF_REV_7xxx_INTR_STATUS(11)
> +	},

cf. https://lore.kernel.org/linux-arm-msm/112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com/

Konrad
