Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljm572gF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lkv2Pp8V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2EA210E4CD;
	Tue, 15 Dec 2026 12:13:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11E1510FD88
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:13:16 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7U3wk2434000
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=; b=ljm572gFXSaDlstK
 xWBdMJ6cDglLJYfygusO5u4xmIlHVev2404gwX4m/O1BRs1neHGhbD8oWNiWUCcx
 PrPgKxaPULx4ImlPgMHXWferpyPxYVsrsinmAcw+lKG7gZthhGBjlemvMVeBpYnd
 Ix8W2LNrVeyC79ia6WJg4MFf67Lp2Cnz+qZ4fi551P5u8d1a3y1dJ+IxFhybiN/Z
 hFmZlAwxi39I/h5ry4Yr9pFbhH9E762JVNfKaf1kXBQteCtSR9EmQSghRNxpu/JG
 4dvoBdAAAXDJ9rsvF372/yR9fo4udaKESiZHiwypi3S+nHdBqCBifMsA4pbyYu/F
 3sjnlw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e19by-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:13:15 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-550b1b21674so941201cf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797336794; x=1797941594;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
 b=Lkv2Pp8VBDc31d25t5t3qxAInmY/+X7b16PNDEEfU4y6S1SA4hidGQr0J8mqSGH9lZ
 30MJiijUdEwxFV4sXTT5MHL/rp1FHHu2yj1uaBug005DYYwcK6c/5GMW+7H7k86vG2xb
 OxfNNV9mOBT0gERzEeaRjgSYi/cACOih/iE+bIwq3Y1xMAnuuz/8BsVGqvKnNpeRAkp1
 P77qi/vsTHwLx2kMiPpEde0p6pq1wjzm5qLLUnJnqy+7YHciNakstdjx99G6aa6+vk+i
 y9zTx9Ny4rvKf/c5QkdEmXyyVCq2OiXXjOKHhzBU9bZhAeixtwvHaK7z0LCABaA7N0yh
 cvuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336794; x=1797941594;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6wY9+EVjGIqu+Or1pRa1K+MGtz/L3TyD0deTHDhB46A=;
 b=bS9IbdYTSSWgP2vegB9Na7YHvInh9yGSigVcqmlSa7iJH7F0zt7whKR+0vK3JYU0hx
 PZqXrEJ8V9rpmMLuhQPhjycwjNBk6sZfx3m3YSWOnInXgJ+Ra/YHHRxYu2XT6365vRKR
 tiwJok5clpJy2xaG2hLHvborGeT0VcZW5gw85w+xHSOD8FrS4vGilRLoTJIvKpqTGSJS
 4+LYY2ZoPHhF7ngtQFWSIxoUmncbaeRDLzE3vf2VyqLgl1VOmta2lqHs3jptK8ek3Ap7
 xvHFwwoE14FMkVwjZX7h1sA+NsF26M8DVHrHMVu4lMa3oe89aAXredMk43zU7K8yd7Iu
 mPCw==
X-Forwarded-Encrypted: i=1;
 AL+hErErCEOB+MhJa75ZIf85mdjDB6wyO5ivUjpboHEAvfEWF9cLahyTB88sqkF4Jbcfc/9f0hIYZ0zukBA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHqk7RUYPprC1NUMBoBuZhttxGAfoHZdP9nlorZk9CK6xD5+rWh
 s6sLyDoVt4meKqWVNusV3qE98dnByObin7XgKq3vNNrjU24G5EQkRDGOZkFsUMksa3EBnrt3OrJ
 WfoLnWGinMMl0i9Bu87OFnaaqumnUxg01LLHtRxwDIyH5eDV01NlmLAw877R6zqjouznevrg=
X-Gm-Gg: AZFdTZcucpQMc2Jysn5lcIHuLq5d8P2rByO5wE7UBqvDmpR3FbZd/aOWAblGEuo1XhA
 AhFolC5Bm3CgS71JyFpsKesxjoGP7U8yperPWfkqFfNzneT/v6cGvgyncteQUpXe57+MEmdoX8z
 SOLuegivX18kevf5n9FMRseeULJnurLp7Bi/vpuOzg/toJdz/OeVw5aM2S6iMQaLz5mYzFPZhUw
 WMr1+VA8of3965kNRi48ez+QnOV7i8j4cxDCoOBwe9F4rwP6vqbEMHRzeVwhC+761hK7/1sObhz
 cqB1ckeAigEMFJQ54fFlH6a2ho/eUK47sDTrriznx3+2gWG8sMA0keaa7X4D6ZimzdaThCEISIi
 Il+8nA2QqbZEUjmEg8mKm4tNNeLU80p0d+bwNpEUt2j8BlV54ydVj4HcdtcF8F17NiIls/XE=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id
 d75a77b69052e-560369c1fddmr10684971cf.1.1797336794010; 
 Tue, 15 Dec 2026 04:13:14 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id
 d75a77b69052e-560369c1fddmr10684361cf.1.1797336793458; 
 Tue, 15 Dec 2026 04:13:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578929aesm52053566b.57.2026.12.15.04.13.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:13:12 -0800 (PST)
Message-ID: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXy4Wa3wcvGXQU
 tcSXb+VBElwa43sxwCE707QRBxGisr/Ev8J7eOUdkQCFv2I1FDZaikMVmMZwLn2qoARt2OvPLji
 ybkgcPb7RjrCqagpiBhwH7Ov6uvx4/w=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212edb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MppRpmRckssD09cs1YMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: W7g1u4Lr6zX5OBly8BeRPgll8vumiEDz
X-Proofpoint-GUID: W7g1u4Lr6zX5OBly8BeRPgll8vumiEDz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX4SCvUxYNv2hB
 HU2xdW+VTyJn2z0ICkFdttjXA+hgm0dtBAPNPkFB9+KxK/AlB6Z1JEsGl/D7nsbr6WFaRf5s6Wf
 JIPyDB5ppnyCXkr19q30aRBFw4p6YxoJri0JIWTzrnbmGt4Ess5/gbZzmFQB5JgZ8h7zQeu2KxP
 6ZyXJ8BQVXljgTYiPFJm1TIqnwLpvmKyPj+v1+aH/Xt6M7bTaHHsrYQkjOFhJanG6RxpXRC1+5F
 aQza7SpxoOdFuEKVOfT2IQaENvNSREcvIjJ7eA/Apr6aU2eG8HtxXwJZUQyAivmyCqRn+DFV0Rp
 Sq65xnB2y0zxOQgV0SzvkK+M6CbaytPgkbHsmdL7vVjWGJHaZChyzi6i6hRGZVkDdbJkUiBUMXw
 HUwn5I5Ma9jffxrcNJQyR4voweaU8cmnTQw0zfE1+yNqEKBSdvRptFeS7FdKwrzxnCwHrJmBsDQ
 8rw6l+t+cRQQhIYDoHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048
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

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> keep gpu->vm alive, so its SMMU context bank is never released and the
> next bind of the GPU fails:
> 
>   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> 
> Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> adreno_load_gpu() and would orphan the previous BO after a failed
> hw_init.

Can we cleanup as we fail instead of a "if (maybe someone allocated
at some point)"?

> Also shut down the preemption watchdog timer, which would
> otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> a recovery that would use the BOs freed right after.
> 
> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about a possible race

Konrad
