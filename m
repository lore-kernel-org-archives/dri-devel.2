Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2CA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJ0F8ULD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYK54pUt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A52AC11320C;
	Fri, 11 Dec 2026 10:36:12 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5724A1132E1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:36:01 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pVUP3513026
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=; b=oJ0F8ULDG0CkU17e
 E/GBF0yC/CBljMMw23aYc5OgXlssVpMIxOBRa/5wLAsPwYeweXXy6O1S7UtzhWyn
 YyJkkwQylHaNYJVR0YqrbhQcaLIIsv8cAIK0QlnAB+yeuxO71GCKifZS9JAzoJaZ
 InsgvN4qmxTI9HI0g9uqpb8H8jZBLzNYf16qoBZoBlcqZlLvaQsYXXC62oee8Hk1
 qZyJ3I0PRoSa9nuoBIfOgWD6Rrz4Yt+onMOUS3U7zW/EW74w+fSvpklw40Kk/BEL
 S4bIFDTYO2HZvGDU9Eax4Bm7y0vFWkGyKEp+5pYxv3IyeBV9Z7ZzeOzQXh/rxGcO
 eAuADg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaw2f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:36:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d3ad11f50so1706571cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796985359; x=1797590159;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
 b=iYK54pUtB4OGHKJm4e7iKOHoO6Xa/A6z1KBdH7BzbmJOOkNo+YWE6jjnoPO4uii03l
 aIaUCW6VbZffO18MErRGViV2/ZvqnPaTzhP10C0v6aYAcDuin5LovBufqKcalZPhuA4x
 zmt5KODnCUaA9J4/CF1ZMRtUeb5/EkL8ypRLEfmtoxVVRaFQamuBe3U4qeYvJMPYsq4E
 GYjLk/+qAtbQ5sA11a9GKV8UQU4STIEM+KTcdYl5ni80AL/SmiMJJCBC2AKmmEU9CGO3
 7/uJ3JL8eDf9R7OMJj3VmW2EnnONX/0r4kMKnzEP7AK7j/X5DptywOp7ZC5jL2X8+hYk
 s3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985359; x=1797590159;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
 b=R8SXCA2SZ6KL/5MSlStRjIYGZBJApNoFMokDh3tMDI1o7qLMAYoVTGUGA0AdYHVfKx
 4wSQptteSRPMxSYQI8D1dq7yTO3PmR0ANqgJ9Xps5aL7vWyF10xy9+YtoqAcFjQk3JnJ
 C2r4peAk06cxL/2AKykzACUseITwUK+tQ5m6kVEzga242+8GPi2o1eh05t8p8tBo3gJl
 Wq2Gj9PLj2nAz9erMbP7u5r9SLouZH+IZpHgkehlibMN8nWCVn7vDy4eXKuq98PciWe/
 8KDddZ0iEhgkNtIKRNsYTkZfVOZSzvyWMm3MU0DrnvP14YxlM6zfwQTow91FNT5uUzcr
 d7qQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG51t9K2wlD5zPeJwumsDLgMPrvhP03tvQDpzxC4I3XUcBCRq8pBscbP2B8u2TTr+92TzTwMLb9sJw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z82LExbcUBWgfnve0FmGp0RG5cHlHRmEWXkC+94kdaJylu41cDb
 xleGZiu43hTmkYBynI/wSLlAeMUlhoq8sC2nEMJ+CBWUxmhYAGIF1BZkpVTx3xQCUH2z2U8uiMC
 AgpVXwozuH5Q65zag+T+ApP63TpLPNDsBvHaIAzKOl57crsx4mjljwtIuRlj72yq6/ArjAYc=
X-Gm-Gg: AZFdTZek10/lUdRA9qJdkAMrogBaRQ/xuPx3LEqaf328bqDV3XbpKnhLc7RzpmmfgE+
 hqYZHAjlMjCTAIyD1FVVMc9d8K/WsKJtRyF5sbp7ft3fGH0P4j02BFHQLQXNGT03YIjazSufx/R
 NYVVhOxmr/3OrnZusAh+P4Gy3HgC93qbZwUtRwXtweCYfQutpYEQa4sy6X6C9YUDz+eatEzyZef
 odS2HxLEAQRFDzLkZWV9g7EKSbaBFrxEx1RazHKKrw06BzxKWwrcu1v2IXHMO5szBwuvNeezSnp
 fTxkP/rXNss9FXXJZJdk/l/qADAj14fZuPB9LmTBLnLcQjJPv2JWWsnV3nnTxrbDOak4EWZ9FC7
 SwRNVbOkhSTuLLLwUBcQ5M3wbA5kgDOgeHMFmWr1v/XzHHPVRHFRXK2ET+8wgt4SOgwn3clU=
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id
 d75a77b69052e-55e9900e9ccmr41662551cf.2.1796985359609; 
 Fri, 11 Dec 2026 02:35:59 -0800 (PST)
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id
 d75a77b69052e-55e9900e9ccmr41662101cf.2.1796985359120; 
 Fri, 11 Dec 2026 02:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0ab17ffsm65474366b.60.2026.12.11.02.35.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:35:58 -0800 (PST)
Message-ID: <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] drm/msm/mdss: reset all block resets described in
 DT
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gCK0JSYbex-J4csK5jNAeXRgrR0Xaf3_
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd210 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ktYMdJksJXWZzcRxaeoA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: gCK0JSYbex-J4csK5jNAeXRgrR0Xaf3_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX7Y8M246cwWNu
 PmgZir+AfTEYWw6qQMwsNb+yGzhU801E4h2fmQHsWIbtmAvfyRn1taall8P/o5PPYt9oX/NC/Oh
 g/WLKIcnvT5vkd+deOsTFNSxUORuY3MJTbM6XpwICx69AEqSNe6Zqhk4Wz+G7MzDPvxQqS752y2
 Zope8L9fiWI07JAnD7VDlSoddD609u5FOfHZylAxMZFtnd6vlTR7PrBSDnMmiiJkAulGzEufYB+
 W+Js7qtXzd7Z8PrSIee5qe8JiESQXcXA+dOZrDR5QQMT7LdiZTFMof1ChaSMqT5AOogC3eogXS0
 HBRMh+9yrxvwnHpE5yUAtHs1FsFxlKU2r72uXG3w4BVXQ7N052MsJsscN+P+SgOhTfYcBwNi1cm
 RcwNY4eAw07ePJmtEoKzMOEwTSqdh0HcOqFWwD8NEAdEb0HSPSuV2zVRM1vufDTPapOSWKJRZ/l
 RZXiYKAWne/n9d2u2mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX6G7NZPTMCbzg
 XbkGV67xJpLILhQ6TQCt9gIO2j77ZZD0vjiV2QS5fDzHm8ZNeRdZwROLMv1+zYMP0WS2ekP8Txl
 xVGjJwykEwIAY1LVX3qJLcFsQCKo0SM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042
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
> msm_mdss_reset() acquires only the first reset listed in the MDSS
> device node.  Platforms can describe more than one MDSS block reset: on
> SM8750 the second one, DISP_CC_MDSS_CORE_INT2_BCR, belongs to the second
> MDSS core domain that dispcc describes with its own GDSC
> (mdss_int2_gdsc) and its own clock family (disp_cc_mdss_mdp1_clk,
> disp_cc_mdss_ahb1_clk, ...), and it is left out of reset when the
> bootloader hands over with the display block still running.
> 
> Switch to the reset control array API so that every reset listed in the
> device node is asserted and released as one group.  Devices without a
> reset in DT are unaffected, and for devices describing a single reset
> the assert/deassert sequence is unchanged.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
> index 9087c4b290dba..84b8b4bc9b119 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -310,7 +310,8 @@ static int msm_mdss_reset(struct device *dev)
>  {
>  	struct reset_control *reset;
>  
> -	reset = reset_control_get_optional_exclusive(dev, NULL);
> +	reset = devm_reset_control_array_get(dev,
> +					     RESET_CONTROL_OPTIONAL_EXCLUSIVE);

Feel free to unbreak this line

Konrad
