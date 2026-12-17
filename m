Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F5E606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d55vkE0q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E9110EAEF;
	Thu, 17 Dec 2026 10:33:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97D5A10EAEF
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:33:05 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHAHBdw238302
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
 zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
 BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
 oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
 lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
 ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
 9ehWrg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr1rf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f1f1f2ecfso18641385a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
 b=d55vkE0qfRhnz50CuXlnINbzQKuBWhf3P8SWxsdzdC+e9v7QLWpspr7H7xM85HKAWS
 Iq5zDQRY/NymapPx4OLQ+WgJfYBrY6l4qPw5LSLKad7WC1PTX9TaynWHL3lNtv4HZShG
 GGDfy20pWiTdrRK5ViwCoHAG6GfHv4lQO1Ab6rRJ2Bu6EOO8BirNwJkNWTu5ZZwTvh6k
 FSuF0LX87EMN9bJsYAC1O6rPwoymZwtOUJkGxV2bYgQg3tQSYiENcqIjsJwpPqp55sAC
 owSt/gHWalD3u4ydk2pGnsaxXBWnJ+B/dYmpKYt/k/NAYSVQD06ElVmR8q6cJ7pod0Gp
 6F0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503584; x=1798108384;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
 b=FESNSRWOHiiQgBvWRPfFAtKc9lGH4m7CLTlJk38bnDFl07OmidSBWBXVxbwOsN3ere
 Esh2x6D/R5e9/ugI49k4nVYQ43CRfbp2i1zBW1a71TzM6KG/r7tBX3wAP3FTKidKqVwx
 A/J6fFliQyF0xUi/ZgHz7aOnU45u3N2i5hbdIDWKN9aNKl/9z6xf6X5686GHAqjPMNsS
 paW8FT5D701T7dV3pHWBEIIaMOqLWJ0/pY5T0q52HtOZulxTjn8XLtoMqrSAaaN8Bcao
 XwbRwHlSb0rNq93r5fHfWSG14M7MUugsGyyw+H7RUfoFdDSQhRHtGyrTtA4sqnWS64CC
 X7fg==
X-Forwarded-Encrypted: i=1;
 AL+hErEMD5vRWXh39CRPaFwhKBnjOXrRdZZVpEoCU6QvaPJPuzDaSUXe4RKtLjQCR9j2KKNezUhSO3/yhzg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNpTnlhwLdIJKZC1+gCo6jPWCp0MQ49CVfRHor1/XmNpfVHhNj
 M+3vI+R/346YgQJeFOIMRArBQCceYMW82NUAeCFkOTxIXtAGK/FGXeuZ8rGRI+ws5KSJiMkcXxM
 oK8bxyYQ+MjHTkIGVv/0tjNZI+CfPGn7fLuNPXgakQW+eB3El5wJBwr9gjRo0th7g6QhYKAQ=
X-Gm-Gg: AZFdTZdfdIkh+OfuLpmcD2Gwpa2ABN0WvcxTNW74BME5IaJ1nFoHzp44myrUzxLpat0
 z931X9vtAY46v+VBBX45kkv5Gr0pVfmaFiQTxT6tIEKPT6yWZWfQeuYY6YM2Si1sbjf3pY5O/iK
 9FWvKbkuhDNqw80A8pcLggLSq7QXy1pq3jY8mUqDglwScOVDA7y3jDytKSrGhmeCnw198wcXi1A
 dxAK+J+/j6KMix0wT2fPINp5xrEvQ/Ts9nM+fcks1YoT3T4H/9WCxrjsd6LsA55IoVo+UEEPSmX
 FP+w/GsA/yYObXMcbIsVnBdL3wbH3zmhSqs6XH+m+Ybdxr/h4AfmS2prDCSXHWznk1EcG5AjW6a
 bx3WRxcdRkOVTIDm/uUsxFLi+75SULsijIKL5nWFDWqzBAnGhZzDbR7lzEgS++yq7+2kboZTHgW
 euRS69Ug==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id
 af79cd13be357-94f139420b8mr200714285a.6.1797503583770; 
 Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id
 af79cd13be357-94f139420b8mr200709685a.6.1797503583276; 
 Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXwyJoHHtg+DT0
 grKUTyg+KJElLfwpFZu5XMvHLFz/11GUayBs0CDaELIbncszI8nakL/mnhCAi4qUwFNJLAlY8j5
 cx1FKdfbAF9ei/gxHirkYJsq3OhveNA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX8SCrG0kr/KZN
 dhkaG5MvDTz0hwkuIClNyJz4psyo7MGpCiAWbys7yCpLZM0a/fZoYjcYhNJ0GXtmuFoPYQgF3Bd
 MLaGZWZxk5Cu/02Oez601+5mFz25oqfkaYRW2Qbfg9qwKfRNV3/rYRSV0MSmc7SwVKI9r0PB5z2
 LrcIW7WuHcmoJlwLaBtriwKNzgsU6Iw5q6q/R+Z2k0EgXVXUyh7rTdvXZePbVWZIlf3Qjn9euL8
 Rx5m76I6n6S/gNA2Ka9GF4YC54wT0S5OdBZS7nx2Ddrd757m7kzfiZ4miLLiIQcL0+WKPxGswHq
 mdOKz5JLBIVOiHmr982PDwAQiXQhoEt/7VJEn6I48STolAUfUOWH6fKxLNAmcogWuWSm6lWKMub
 ANy22vaHW6hen/So96fCBSeqoEfiua9B1UNKItdCWa2lSD0+2F20pAfqNu7QeDk6+eDs2O4UnHW
 t5N9EyRUByLhbM91arg==
X-Proofpoint-GUID: nV7lKcNdsQvAOWIYNGYmXWb4cUNyvF2O
X-Proofpoint-ORIG-GUID: nV7lKcNdsQvAOWIYNGYmXWb4cUNyvF2O
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041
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

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad
