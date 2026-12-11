Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00841606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Co6d66LJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 505771131AB;
	Fri, 11 Dec 2026 10:35:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 626AA1131AB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:35:20 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pRWa3405958
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:35:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=; b=L0iqDWfwtfk1FyUu
 xNdLPtQgqhZyL7AoPpovOjbkWv1XDVAG9HC7nRP9WFLJQ88xk+KbD60zcNuqscoS
 60zyAY1Z7kfkUJig3FBtLqCCDx/cMZc7hCdGLyZ+rDz5zqW2n9ZKSxrwUhK9mabY
 mLuzuNlUrCwo5YHfkoY8uyO38LdqcT0Fs13Y0nmX9W/3Z1iUoVR1r9tu88vkG+YS
 HPXmbgUo+xC1dFPbvMITIEADYPWV+kOXUeTUitjS53Day2zvhxa56eToP2H55bjG
 u0dpKPynkZhJKh6+23NIrJXvvZBe2J4fo77ib38e1+FB2ijKXofB4XmlLLRCPZnu
 TEHb9w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xba4n0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d08a0c21so901566d6.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796985319; x=1797590119;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
 b=Co6d66LJvewtCZigRUKXFlv0PakWic/PZ25S9gUUy7UiXJbuNNfNFIzBYFJS0ayx2Y
 m1adrFaf/++cC8XERA0DKxu1skLQ+Tq7uGddZ6Bx6afqsHtyIu4xpQVGypADLbgAqprR
 ycRolgl/ampxSWNKWjrBiM24dKJ7+nltD3kBqJ5eTiFXFg48OiMtQVqWJx00XtR6ixpZ
 XN0u3iTzKr9ulp5yXFQfO3IeaWzSx6dt9pDWxr8t0fcS8V6/SiPynEx9DQx/FRXMEwy/
 pNMEbZWDb3kiAAm/dwvPjWX03hzVn1qqx71stnKXKVylcV2XrqtpI1Y8YCjrM3QksJQ7
 Sn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985319; x=1797590119;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
 b=qrYoPrndUJ4Evt7bvTTiRD/F2t/j1MTvn+YNuyjwHpdUY9txyvnqfe0OKvNRDWlDGh
 4UMFy1pi3DA5SYLuggEEP8DqnJ/aqJYIKrE2q2PDB0Mi5Y/mI73n9B+M6aHA+rfz1RKN
 WFU7rVqY6KrJhymAqvPzZJjOVEIJV+vHwChqaGgb+PQPSG8P0SEKMkLLIthKT36/Hu/t
 YfyumbKhh0Neu2JGgBwJMYhLNvmnE1eC4otJW3CfYEckbYnTs7j/JMGyikmsLdVvqO+f
 7xCJ+bxThaUZBKLKaOx/DuVxy4IpSpLKoa20DcbfGP8JATlfNKQTj1lOhiqRqFi4D9/C
 1qfg==
X-Forwarded-Encrypted: i=1;
 AL+hErFc4Z7deD3YsrAkSnyRU+atbwgMtbugM+fzKeMg2RPBTpA0qgJfQDzo7QL/us/0Me9uBmCzQq+PWto=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8icobKFvaXqOxs0vWGpvLNz30/H1fMdrhPHd63bjdWiQev1BgR
 QcY2IDZ1/4oJ9jebvuTOvUFmlg+22fQQ/WVgXlA3AVBdl8ckQbuIFo9dCrL+YsNkIQRxZLA2Vwf
 NRtj5SSfTlBq/dqXMNgpyi+dd476L5kMSYtxFSNfLwcx98HLhtcRYx5mIkWYdqw2GJNLQJk0=
X-Gm-Gg: AZFdTZftHWBbiQGHK8MoatOK3/KwO/ePtvweYImSJxrO0Sfb5jLxLUl+GaZUcQs8pUv
 CS8saM7xm3jcca3qUi/5iAYf/mtd7NcusIlkkgvT5fYPM1i3xB6z2CnigIMtGpUsRPH+3V56Re0
 OiJwgPwZhfXzjLHaz0t65PLgaee3Ujv9OIN3MMkEGvXQUOHc5YKnQLNRLb3HGogBpScaEI/cNxf
 C9z3UbNYu9+Hf+JppbxA1MeBlWX7p3Ezxsq6RM+cQXrlk9BoGZvSvjXFL+k657z8FA6FeWxGzm0
 2CUj0iqS/Ahqsc7AsS7GGSzygZPSznOZnAAuhuF8VfOvprwzjGqXhGt66Iq8lVmZoaYxBIiGCP8
 /XF5d1FPsfZp2/UosQsvqsiGYICOVz2lq0mTXtgEUIvQOU0U/yT7OAM0gEMgvElsMILeZWkY=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id
 6a1803df08f44-923e5743715mr41995536d6.5.1796985318669; 
 Fri, 11 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id
 6a1803df08f44-923e5743715mr41994666d6.5.1796985317890; 
 Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0985528sm65548766b.44.2026.12.11.02.35.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: t-07q8BF3j6mRHhxiSmOcHJUWgBEfIJQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX2ypIyPoQHsfR
 kcjreyN8v/o7sDfBqun3zhlT0v8OgZyVaZntHKKPcjDrLer+k6k7S8ArH1GHDVT1NHjycujy+ft
 EG6Ej7IbtAOoKqwwFPOmKCzWW7fu/rAcUhU1iLR5XIg1dW2j6vgqFAXrIdxgwdR7+30aQ4pYnDJ
 Z5+DuAfH/LZaPU4fOcurdIxRJw6ZJgXms8T5Q0i7arlh0htK1K9P5XvGYZALlsP9WjcdPxvFNZf
 CgmwmZwuN1ohEmYuSQnWsp/2gGuk/UaZSz1870oJ9g1T0GQjf8sLOWiKJOOJUM+qwBQPcevKdIX
 RoaEjt5xY+199WjKZEtSnOgWcp8G0tT/PM+uHZgOBAk0Gk3D3pmK0eDINQRAr9BryjxB0lObFJA
 vZvWl3PcvaGDoc4EOdk+tKz3lmzJ6cWDQ0MpioSL588DaoIe8pznLB3XMGiwiIT+pkXgmhuM4Wl
 f+DCZZWGRD0Cu337Glw==
X-Proofpoint-GUID: t-07q8BF3j6mRHhxiSmOcHJUWgBEfIJQ
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bd1e7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pmH0eLSRch3y0TGSWkgA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7hc9JNzcPcQn
 JfuSHBjamF0iSf/WpymJwPZ0CchCLhz0kEfOFpTaLvTvdIJKncE8NZqOlmnE4q7NEp24eDl58W0
 J79ZNW9+P12bLfIG0locwOWPsGe7ZHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.
> On SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, which belongs to the second MDSS core domain
> that dispcc describes with its own GDSC (mdss_int2_gdsc) and its own
> clock family (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).
> 
> Allow the resets property to list one or two resets, keeping the MDSS
> core reset as the first entry so that existing device trees describing
> a single reset remain valid.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
>  2 files changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
>  
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: MDSS core INT2 interrupt controller reset

I'm not sure the INT here means 'interrupt controller'.. Dmitry?

Konrad
