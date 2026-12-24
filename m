Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 14:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MYPNRbu1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5D0010E108;
	Thu, 24 Dec 2026 14:07:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7862710E108
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:06:51 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD4JGl2483300
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:06:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=gBIcyP72NX0TO9gfeyq4znkw
 2lxdVNf3PvCO7zQ8efM=; b=I4Fx2a5jz7toch5/XWgXRh7Ds+u9V3kUJYXo0l0c
 G473LTgPez1i5mN4AxLcMU0QgL8XbcBpFtUMYFvWCOZeh5eJI3JbrKINDI/A5u3o
 sIwYyTpJrop5KdFqymEAsNPvnLF3Gz3ZQpJkxlIK1nEmXxiWL7gMcAs0f9DD98bs
 LnLQqI50WG4KyIGFqYZH7iDI/aA4riGt1nwIAkDAHtV7KzkFfSbl5Hc7eUoA6qV8
 6mF3sW2tg/l64imzJNNZs4iF3rRh2XNz9wRqF4pDobmDcMlbWg/HroBaYyn5ndly
 HpI3I+Pf4QEm6/hg9ZMRusfXEBiJat+XGY8FUzbRQR7+6g==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdaac7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 14:06:50 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99077a0be0bso160011241.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798121207; x=1798726007;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
 b=MYPNRbu1+BtpbFsG0lGMr4MAO+30hQVYUijFXFxZdzh8cQk7BqCCvIJln5Q4OniLMz
 JZbQ7XrqkflFxAI4jx3FEy1s9JWBVDQOUG68Xp0fVKuYt/KOgBrL11uBoSkHtu1FbckA
 SOrJe48zXqRw6LIpIk/fAN8+kpUykcgW1hgCwTLZVPC5yt9K+wBX5UP0oaFRnzW0e59z
 NDguRwNvnI3aiwVc0V8W+zX9XGvKIVQ/yZ3UKhavbqRQHwUaPJ7aLRcc9x6uHIhcHVFW
 vKQAGRlwmf5tX+GcYQ3xwsOB0h48UBdu6Q2BNCn9NXn24lgTP1puc+IKUYP0bmZ4IKmq
 b73g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798121207; x=1798726007;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
 b=hRveftKkRbp+KkJ2GvxjOnLbqolBXCWaoNXqZXljLSPmFbqPTBy1LV6Vi4+gGPVB5u
 LBmziKf0Fo/0Yo1AzBqJ3FaZ9Le+y0vr0956ZUelcBR5hAnQIQ+fjaVChnXSHxLU1bYD
 oEUl+7kJiQx7MC410a2n95UYg42Z3OmNUidZ6EW9LZD/UzJsIaojRk1PoROe8o3bhJEq
 +Pyj+OyB7/6otAQaaDp0fnx57bJRJYyzZeEshKz5BtlsgHAS4ct760mQQghT7d9Y0Mmh
 PcBWF6alVLuSxCn/VRANYsSfDZhb1zuLNk1lxr0lk19alnQO0XBc0ciZKsxiR4lmotbX
 FqMA==
X-Forwarded-Encrypted: i=1;
 AL+hErExLiwrwm50LqxcM8zzqUXzLywP7DQaGm1yOJIp+o9CcNBt0Cazp0kSleOc+2NwNkLZjb0p5LG3/3w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFcNDzOF24Yq7flMWyTvyD4ZQMybn6sv4R6uAjKpsuqjp88RIAq
 YEu5JWhR1Ro6t10eU7OzoCfi2+jEKhnPwHFUvRtzXK7TxtJHfW0VyW2xxkKCfH7ZBUD9jmvMIHn
 SykSQna6fpMiPlhfqUfItzFHZ/w4c3FY9pJLIiqoQT6WXDfqbo5ZeTiY7Tp2WHcbwEDAc1Q8=
X-Gm-Gg: AZFdTZcFroSlUAalfW47t0rcVIlGGTGTemxYmMo4yCcV3d7WIaWLciYQJM5UQbt4nYS
 BXFq/hW9HRW+/0Vxi/1T66mZDheolwF8GX8WdI1ko2qeuMH8c9I26sEn1t6IATLRgqEe13RUuN6
 42T1gYRUJlGODgx1xJx6OcMtB5wB5VbHszfdaMRpbRMH+0XOjIyA4vhHe1tqwF3kyBXf+l6qpKu
 +SLxdYIFyTSPmi7Z0z0LofLIMbSka2vzn5APRlCsxVcUN3eXsYpSCcp1i+GsN5z1ROA//exTsI+
 nyzHo0Gwl4M2OgpLukupZjoMcg64C5DIiSYyV2KnOaCg2VuVoAbabLs9LVoek5/rIEYB52dJLjm
 NckhkaxPJAldpbF8hAvnShmN93GFlaYW9ygt3nGww06RZHG806tDVoeBGcF99H+d2b6hDYwi4bT
 ft
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id
 ada2fe7eead31-7ddc0063e4emr3045742137.34.1798121206778; 
 Thu, 24 Dec 2026 06:06:46 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id
 ada2fe7eead31-7ddc0063e4emr3045682137.34.1798121206115; 
 Thu, 24 Dec 2026 06:06:46 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm357421235e9.12.2026.12.24.06.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 06:06:45 -0800 (PST)
Date: Thu, 24 Dec 2026 16:06:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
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
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Message-ID: <jkfpgse4vdjt6d7h7fd4r6spfube4o5jctxwcl5ogqovp4njnl@gp6xw7qj53mn>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: tTQLeLui9_UpansABDNQ3XUi3djVGq5t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXxnoGItzkNmvM
 Z9B/HwNGjK+8vffJmBlxE5guH7agd5OtrbQGQT2judZqhuwTM0+IKykG65lm05yh63GZZ9we/t+
 I9FNVaFABf8rB94ZhTBrpIyfJBU76Dw9030WCL/DHnyiUVSx36olSqy4Nm4pkcEcaJmNAVeuBJb
 uxJgeZ6osb20U1io74JBz6tm0P6jopFhS2b5W7bp/R94hYYmRQ8+udkbia+CWBYMCj4JCE7bFW1
 Cdu5+mt+/LNtyWARzCGI/3e3aD8Z2nbbTY7Xkux9JDLBsdF9x9aVNpuDo4BklFN7S2Pk0VnzsoP
 tVOurH4ITgADjoWER390U9GTzEtpzh9mkaLe/r3SUVBkUGckYnUW6ObkqMo34xvzrD9pyYzizzK
 DxXhrBPLe+VaEQdysIeTZgaDflkir6sVnTgbK7kKB6L7irrOgetJMUyqb0f3MkQDQlnOwmTQbkj
 Q/kICgdCkTw8C1gKvFg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d26fa cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=UqJ42D1saUgdTbx3S3sA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX2VbpNOb1Xxms
 dIcFyEj0Yl9ZC9r/k9XtFSGbW8q3ryRMtWnWO0jNBix3+wbGppLeM+Qz3opH8+dChOt5c0xkNPO
 o7wAFEYqgLshi5WI1p23IBBFdJwliug=
X-Proofpoint-GUID: tTQLeLui9_UpansABDNQ3XUi3djVGq5t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-21 15:03:33, Krzysztof Kozlowski wrote:
> Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
> PHY (new Synopsys-based block).
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 97 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..7e3687fb6a14 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[...]

> @@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
>  				 <0>,
>  				 <0>, /* dp3 */
>  				 <0>,
> -				 <0>; /* HDMI phy */
> +				 <&mdss_hdmi_phy>; /* HDMI phy */

You can drop the comment here. It is rather useless.

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
