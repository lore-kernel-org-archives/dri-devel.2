Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EE8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IckwuZon;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hULQ4AIJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E0A910ED5A;
	Tue, 15 Dec 2026 17:12:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D80C810E916
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:12:38 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwUqA604331
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=; b=IckwuZonT84EUMwS
 Noz7tzFaorb7R7ZRqEt0+QK9AJbnKeFPyPMwLGp3voSLHeyjJw2v8hRH5ijo5T5w
 x8L1II+q8vZzbOMwMst3RQ+uRuTEClASKD25v7UzY9dPDG4Mv0uoyorAIGaBrJHv
 9urTsXLrayWSlcRTUfqmPuCmXcZEF7CC4txZzujeR0wJnZBq+vTb9t+ZRZWjK0dr
 oQOBoDWsj78OUCKi+QlP5WiER2VhKvkpBuvWIEIrSKh3uxJMHs2KWrUbDo7jnAaO
 NKDb2HJrO9wkB19av/bNvCeecyKbpcY4D0mYgeRYifp4+FCVK5TNVtSZfRw+Rspl
 xSTHQQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53gau-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:12:37 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e0a705db8dso869258b3a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797354754; x=1797959554;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=;
 b=hULQ4AIJch5Tq1hPWhw54UC44S0MuppoEkF2EbWaUzSF8KlnE9iXi9dmyOu5Aqkbll
 kWCd8joL6BnNVp0LjrsWYPCbJu07xPj+eLgOyMbHoNjj8Nm+fy6PCiz2HrhxhHULXEqI
 Ttc5nQKPjsaRL18XMM+3GzdwpCvatTUjtQmaNnRjrpAUBKoqc5dJ9SrZ/1c8tLCNSeJ0
 mUqF6cFjxtcwHWIxgPOtBvUR5Kip5EvMwrali4KCaSR7gYjFkcT7RtVocGOhfBYsHR6w
 53XZNNzMPowHyaEtNvG0rHInWrrBEDAiWxGdHCgbIhrWyPRSh2qRlaazozfZ6Jujg/cv
 BnKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797354754; x=1797959554;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=;
 b=1hE3Y7PP/Nyov9nW+/vXkDHSdSqqmIxDPZT2yOQtmG7pzjHWOOa6jeE5Pw1ch+p7ll
 vTGDT6YBHoK9AMFPRzXSkPTm4aMXivm2inHg5lsLO7OvSk5RqQD8/tzO5gR3Pxl2nMaD
 sLZBp0tD6/Lanss91Qu5LX7LFhtedD6H9N0b9UxpVQxwY/lhe3qvw9PYQezXDA7Q3YV6
 3s/fFpC505oq+fspzo0coQ5npeV7Tj9kpJ3/gZg9yVwDZ9qcXwD+B6IFZlk796AQ2YMM
 QxNgbkBHtYgVdHNGPyboQDAO3r1L0KbW57QrWI9OJvrtYX/cQSXNLgMM/TDhNQQJT+Jp
 ST9g==
X-Forwarded-Encrypted: i=1;
 AL+hErEQxD0NuIReFYCp6lRHbBLD6Cthn/+d+8XjCgSpKQg9OWiCaP4Vlgi+XtZbxsd3wvG6neLgQaNrFyw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3k07nW1nlLQy5w9sfYducu22BwcZ9l0z0qisX6vKePzHeoJOS
 D214CuudbCox8PPAyd7ZPT46sFLm81Q3DFFDljKzGtnhZ2Tyf+b3jkBjHbfWTE4Cql+hPQqSKl0
 qDdXFI0kpxSiwa6SEw9CNBCtF+5OVSJYDki+sHfhBFFVp7DvjVyJt5sR/D+2cXe87UpRs3h0=
X-Gm-Gg: AZFdTZdlqlaxniIgpx640kzusgN4cz9rYEX+ZXbkHXK0u3VK0xrMn2f4F2FkwFNwtt0
 K8bbnupVUzFlUYadutcahdCtXda+uYXbsHRrRDZy95qfxYJKDNXtPVDbjpjD1hZP2AicssFZnzx
 JG8Oib7WCYjhFLq2zcGRYCv/cJh2yWNeLRSNd/GdrxhYp9/ytkZG78eRE/SvvASSNiGMMHESFKI
 e3cIkVSypqnyd0K8HESUKHGls/wsKfcoyQ3JfQtWX3zRb7hbUTM4rY3xJf9Su0EcQzppwQwfPu7
 i2Pciz16SR49FKtjdRFsyDjp18b0z2ER1YM+6nU4E7fLm8zYK6oPV71cl2lH6Irv6COXfLeHeDa
 4e8+YsBVgJvyCa+7Osc2Z2Zf/GxME8vzxTqZBkJIHapV/vvWJe35NXlPkGF0PyAgYxVT3j61i
X-Received: by 2002:a05:6a00:3c95:b0:8e0:6a84:66f0 with SMTP id
 d2e1a72fcca58-8ef4f8e39fcmr2300678b3a.41.1797354754169; 
 Tue, 15 Dec 2026 09:12:34 -0800 (PST)
X-Received: by 2002:a05:6a00:3c95:b0:8e0:6a84:66f0 with SMTP id
 d2e1a72fcca58-8ef4f8e39fcmr2300651b3a.41.1797354753633; 
 Tue, 15 Dec 2026 09:12:33 -0800 (PST)
Received: from [192.168.1.8] ([106.222.230.249])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm2662734b3a.14.2026.12.15.09.12.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 09:12:33 -0800 (PST)
Message-ID: <59f06212-0c49-4278-b114-b87c434bf4fd@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 22:42:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on read
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
References: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b217505 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=f++Us0xmM+pDq51OIwjOMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oBnpDz-cHthZ30pH3WsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0FAySXWGGQou
 imWm0zo8FsDEYLZ+3Yzrw3hn1P26fWiPc95NDLuCzqS+7oX2NyQuBfGKtLG7N51NpIR2oXLtfn3
 WibLD2UDsqt1E+2gNkQ2URkNMhrU26xlQ8bqmq2q6g4oYZaeSnLTibLTscnlNsM+jtnZkT02+ml
 T53g80gsPpcMsjBgMbWdYlBHomfwj+17QanHSsLtwMraC+JfxRuJWNIdxWKR4muNsJFZBWKIW6b
 G+EccrCOJIbZPXTVQU1GezozolJxvWxBfSe/gFQQuQCgkjOu7xgFhBhwb6YElHH/c9gseUONaB5
 2SpSpybC+KNQ02juvrFEANzQtlegM/1Am1wdARDbYuUDgVeZLSRmPLj7WV+cnQLSkWhnQXmtm4F
 sjHUFl24V1EVOiGKPfAnrfJhzl2sysgivYAAaljzkebmQRJfrs2fPcfII0lpf8jv5dJzp7vNCzh
 tPqqTqvYN0+vd/FtPbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXy1g8fIuUhybj
 zhKhNnBUrJZIeFRW8vcqkyuVv4XLuXbL3T2LJf20G4MKUI7Yc6U1RchoCIIzcRh7uWeIFwEceB4
 Jt9RS8Trbu9ydMvCkD7beQ8BwPlEx6o=
X-Proofpoint-ORIG-GUID: OALk3netXU-RB4U_Q4trtJzfPygslqlr
X-Proofpoint-GUID: OALk3netXU-RB4U_Q4trtJzfPygslqlr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068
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



On 12/15/2026 10:35 PM, Tyler Baker wrote:
> The Hawi GMU CX snapshot list ends with 0x20415-0x20416, which the
> downstream firmware access-protects. Reading them during a GPU state
> capture takes a synchronous external abort, so both the debugfs gpu
> file and the crash capture in recover_worker oops and the GPU never
> recovers from a hang.
> 
> Neither the KGSL gen8_11_0 list nor the Kaanapali list reads this
> pair, so drop it to match them.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> index c701b74173ba5..b17b3ba2f4ecb 100644
> --- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> +++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> @@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
>  	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
>  	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
>  	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
> -	 0x20380, 0x20385, 0x20415, 0x20416,
> +	 0x20380, 0x20385,
>  	 UINT_MAX, UINT_MAX,
>  };
>  static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));'

https://lore.kernel.org/lkml/20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com/T/#m617da4131906dfcbe61dda5f1d9332a6999c4051

This fix is already posted here.

-Akhil.

