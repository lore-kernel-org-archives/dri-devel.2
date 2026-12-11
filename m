Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B9B606A6A4
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h9q7F3m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFLyBsC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3312A10E972;
	Fri, 11 Dec 2026 12:36:08 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12CA010E965
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:35:57 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pZAF2019775
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=; b=h9q7F3m4+pfc6kxw
 I6tRjxias5DBy6Dunb4Rf1br8Wsyt+Yb0g630J1wqQPDxupF6Kk7gbrx3OKm8xKP
 RiQVXbZ93HzMkY1NWEYsDnisvp8t6pWa+10MQzaACASkD7NPT778hD9Wk2I4GpBb
 blQfS/fJA41CONtAuErhp0Q3pnlrI2iKI28/MnYa/5PjyX6fyt9RGI/OG0sEw/IC
 4PBGbKkpFUk60tCoCy7doswOhWadECya+wA0WFCo+LEFZZsGT/vbFgqF1Vd+Hmtj
 9k4en++R0PUDQ12+9PWcw975rf9fpU0TpnMpsQCjijWIoEn9msN5tsqcniRVihLj
 e0W/2w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1ua8x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:35:56 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5f02539bed9so26268e0c.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 04:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796992555; x=1797597355;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
 b=jFLyBsC90awC8EWZwLbCHmDlvrhW3UalmihVrILmnHDrMbvyCPcEmRpWQCBx0VRevS
 SnjcuuL/+qvAfsPQ1pCC8Lbp+oruT8U5ZEHWG5F94HykiuF6Ku0ii/DIdC3cRrpwaYJo
 dAKmbL4HixTODu9xIlxZvCdMNJc8CCGMoWt1zeVe6W+mJP1T65xO+QTCxwJm+1aP9hIG
 JvmzFnc9ZGus/ZfP83vXf1Xn81fh7Srxcv/RBAD/33a1PR2GKtQYOEVAjos+Nwo91hnd
 9WCKod1AAwrmIMJPoNN+2QF8qSob6E6UPcsaJJg+lPCRy9sIpcJa5wcpvo1jVplP8YnQ
 hMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992555; x=1797597355;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tCmdU21iw8EfoDAB5HcF2nraQA4Flvl5L8rJDpqIdNI=;
 b=y/IpbkfF5N5ufiVr+iMZlruyLajsFUlV2rqwJwR4J2S2x4EHKm584b+oqinsolufBL
 uTM/3oW5v8wg3a0LK1u5TtM6jcGi7QQRb8vJq+WbcBY3S45+TZzT34dW9qGiXQ4ntijt
 iQ7MiOx/jublSQy/4K6KmPQxm0gRh7YFQ9cxxAmJ6hUntRE7eAEnaDMoRpg+spIz1k6S
 27enMPOqLX8GZ+cY0iSfoezo5iKARPJ3qodAsvmDEjC6j+wzRSLarOYj+ptFzE15bK4x
 4WMkAjd5l/JCeyqQ75gpQbMD3GKiKMR7f9Ve4mbqXvOPtEz47VZEgXdpTLNfaIWcaKSr
 HxGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESY559FRxtRqjmr3jcxoMpRKP8rvlPmZk6G6SIA2jkhHl2bav9/51KeJddn4kKHB3EyiW1muKSxos=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRpJDlcYEAxyK3tQtSatrLbLSEk7DK4mogZT9piA80DEcB5dcR
 NMlANLRKYW2HkqNxDEZ+AO8iKQ6rUxoxb5tWhBUk8mL16EK/sPhlhhHUO5Yb8wA9DQOgBCv2ZFR
 idpg4DqUKzK7kxWabE6FQ4Osgvk7IKhBYDQYmGsIz/M0cSqU3rOIFhGu8pp9DyLtmbVF7VMo=
X-Gm-Gg: AZFdTZefSCOvwt25lsIm7svcJ4A0RrrwmGLi69p33WQXJxQh18l77N+CRmGsITTekLK
 P9Bf6nb0creZThrjfGuL6B7nIp1ll6y36gJBUsj6YgWuT98SuUIuWoOrh7aDi9XXvl8ts04szDG
 iNmsCLKNjH7iAU2r712mWqk45fatceJiQ25dWAsTaA6GvkjTKb8LKovnditA50cITycyu6inbq7
 fwc8IG5hA0Cfg7nR40A1tlgMSsAuELVeP2CAvJkmTAwkdRz0lZNBrw2p/6fF0DfyUiFsvmoOeq8
 lxclNw+LNXYzE5ynytsEoB5aDoOPxBI2RkUx62hpJeqkUjWfnC4i3fzO2IGLdm/Db5Drvaq6gj1
 zW1tLY0bTLuOelBsyas5M/0+2+feFCh4Bc0T1humSanbXBq2xJLSyv6Pdiuqp3dijuJZI4jk=
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id
 71dfb90a1353d-5f0674991e1mr1869686e0c.1.1796992555331; 
 Fri, 11 Dec 2026 04:35:55 -0800 (PST)
X-Received: by 2002:a05:6123:55b:20b0:5f0:4838:5641 with SMTP id
 71dfb90a1353d-5f0674991e1mr1869620e0c.1.1796992554324; 
 Fri, 11 Dec 2026 04:35:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d099319asm75448466b.36.2026.12.11.04.35.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 04:35:53 -0800 (PST)
Message-ID: <dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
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
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-6-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX4RTluvtx9qaa
 60mq1J/kaDz3C5AyWtHQPq+bgSay40LdBcVPorXxhSCcJbbWHyPa9U6SI/QpFzNUSYs1sDXZAJm
 iIZGkVazdhj0LN9x+yVceqBDqa0j5irTaYetYHf70iqWlHapjp6hr3PiQEedW13EL7qyZgrIpZX
 Oe8H5fDY9HVE/SBKE3ED4oeGYgRtvj4t668a868usxnAPE7iqcTvpfCIt9Y86g7DvQRPa+TNI+d
 io5chlELzoiiiUU8yeh3VfTR3IQz693crI3NxFqOtZvLgKWIaLMARTyr7FGD+fbr4Jo5EtzJx6o
 m3k5bq3iSFgEahyjUbhl0Yq+9IDR2DMqY3AEMYbbvDOR+cbdNFzUxEs01ZvygRX7G9b1GRSRndC
 xFsC1U8fhdhBBSprYSO/k44jQLQErafox9XRXsPSIcRAfWn9+o0bg8vlV+K6UBGtqq6+tdfjtXt
 TxMTLFxxzRM+kVFQSfg==
X-Proofpoint-GUID: E9nAupbZ1Z4LAetzJtIwX2nLe14ojdqb
X-Proofpoint-ORIG-GUID: E9nAupbZ1Z4LAetzJtIwX2nLe14ojdqb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX6FDvn+GiohiI
 M+ebwLRu7b3oUt2TmvT3DRDnhIuPifRpm2S2VQtQ3r4UykEvX2JmrGn2r7wBQfM0XZeGoZ0eUAc
 d6sfgxngtMUo4RW+sqDr57DomuY8oMs=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bee2c cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JevJ3npCLOtk--tvg54A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050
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

On 12/11/26 11:53 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---

[...]

LLM found some mismatches:

> +static const struct dpu_wb_cfg nord_wb[] = {
> +	{
> +		.name = "wb_1", .id = WB_1,
> +		.base = 0x64800, .len = 0x2c8,

The base should be 0x64000

[...]


> +		.name = "intf_9", .id = INTF_9,
> +		.base = 0x3d000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
> +	}, {
> +		.name = "intf_10", .id = INTF_10,
> +		.base = 0x3e000, .len = 0x4bc,
> +		.type = INTF_DP,
> +		.controller_id = MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case = 24,
> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),

The interrupt register for therse 2 should be MDP_SSPP_TOP0_INTR(not 2)
the bit positions match

Konrad
