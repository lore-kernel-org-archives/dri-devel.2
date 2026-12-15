Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761F6606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3W+Xf06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDyVau7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8EE910FE46;
	Tue, 15 Dec 2026 12:22:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1BDF10FE34
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:22:32 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7cunW3917717
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:22:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=; b=U3W+Xf06n+YcR07W
 un2so3JAqFXtmgzUUbrzQIvdhYLdmYMShEDWB81SfrdtI0SCCx6iwhy/ToCdBlpr
 BmYfEJ1BiwfOlz9TSMCZWL7rpa84k8WzGbcuJTajF4od1sTKPB7+20p2UH49CMl1
 xE2S1Ch7oTJswt+iMV6EboIqiu9qtVikWFGc5RFdRN8L43K06n7lpUB5UJBN149h
 TGqdOVsib3cUxneg64RXMFAmIPyAbmqWyqh9QynH20/qlEM0K2YPdKR9Oo1U4Xpf
 pylwW+oDah/SS0iyVQcn8obKzZ8WyL6sHARnITK4tfujlzc2KqyQNeOkq0pPZGfI
 6nuoCg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsb6u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:22:31 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91f2f304414so1082336d6.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797337351; x=1797942151;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
 b=bDyVau7VBw9SbC/bwpFqZJwOOg6rNyz4UQlgidzj9tS+8s0xt5VNnbUkacaZIUMXHq
 VWd5eBHWH3CTuBujEHOFajr07ZSBddw4kWxo4PR+AE/cXSWB/w/QdQurAkfGLeJndCNa
 a2EVodCEh1N04gkRv3VlTDYjT6YXC7Jan+TrWHOZ/aWOLnL2yEC35zXoovfZPJqRTzSw
 42KEAHfbxxzlWu1KwqPOyONC00nu+sP5yRRn+Y5wOlZ16HPB7YhGBB8z69Qtrxz2h6dB
 zQ004sKa5rgaPZvt/dKFwlS1yqzEsidBzg0LLzoyEJ+j1KBJZEUrYelTJK5ZpUtHUnw7
 yh9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797337351; x=1797942151;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fwfh8LvedNNVeJb2F7mRZWvlI+c4Fn1OW6FjI3EwEww=;
 b=DHYFZcvFtQRm06NRUJphjDTPulFaJNGoEmXGwlKLI9hVl1L3oEBJhyu1OZ3y5qPtqu
 Lgw/l0H7k1YogOvk40OBc8HO+BPvwgx6mi1p0rn/2AW/4lANzYmwaB4pmJB/ezBhHC9o
 /ZMy5PQhEhK+RMZR4UYHTV8NRqhO1Bn+X/cmGqB4BEHvVdz/D6tneEq6H0kLXolgSV+B
 egvlbBQxu1DjsEKHRf+Io6L88FaxDuVJsTXLrKXon/W8Mqc5YCTFiT25/Z9+I+ANLjUn
 laeyorzXygoe1Q9ciUR4x0qkqnpgrjO2c/PXIP/ST/g3c+mHJTp0eiaropitMRcD7n1M
 3nEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH6dYoUxa+2ZFxfFq30zQhbnHXEqrLnW03BhprQV4rgvl7ucOkAZelht6nVDuIXInis9/5ALRjC8Sk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHQ5U3pVlZ0zEY+K033OWaNR/hGe0A5Ydpe/HAvzGtP3iDrNDXX
 5TKBtqFM64K67sxW2PQGVOQcFqmfmGkoy6mQ73H/stRGsIf+gtyE2P1UwRqcWlxkuSGmOM5WYfC
 O+b+VGRvjH6hF9ZM6XDutOBcQSYWo/dY/mhUdMCrxgd/SuLtKtA3u6t6htngIpdGVa6zJ7rw=
X-Gm-Gg: AZFdTZfCtz6kRpbibfSTxpLWeE1CyvNQFbxhLMtJTg+uuiK804hVUsx1khhy1qf9a5i
 Ai2vk32PFAMApSDRWNjkafeix6EOJ6IDdVBicHAiNQBxMf5PF0mFwWxHfXpx8C1VkyB2X7MCIQj
 cVbcSkzb5znyE8fRuX2QPiP+Au0ryOo6ITNfkB17wfei5mjejTRNhggF+gQZ6zUxlHRffNv1q5o
 aQlukF9JSrJuXmEpUOciO1nT13/KqC2z0FWjg1xgAJ+O5IpftsLNr1mbpvn9HGA8w6686OYYq0R
 6Yl2UYs/aIuLDEZVgJ/XoA0zgWDE0yN1i9PDqXXfTw+eJZvxedy+ByJILIbQ/daXu9j5w0MtPty
 NCu1PZ+fASQlRp/KijlkVedtG9OOELvbDObXwRtlJ51DsYVxV28AnMzSWTU8TZsO2gh6365k=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id
 d75a77b69052e-55f142af1d3mr158008261cf.2.1797337351126; 
 Tue, 15 Dec 2026 04:22:31 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id
 d75a77b69052e-55f142af1d3mr158007731cf.2.1797337350668; 
 Tue, 15 Dec 2026 04:22:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657367166sm54034666b.9.2026.12.15.04.22.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:22:29 -0800 (PST)
Message-ID: <3c6c3e8b-51be-4db2-98d8-97e3fb08e22f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:22:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a
 previous GPU instance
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
 <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hItpwktHLrTP0jv9hw6cTTGQBJ1iFX2S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXz5gYF8pGdpjK
 j3PrTZxds9/6ZohSZBdyYsSsvOT+SA63cj5kVknmIIF8jXolu3qsX+kumbTeJtLgXbbh4JHxCFX
 McWgstgQjSxxi9zieuF2qX8Lsjqy7cw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213107 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=agzbVUHPyXFhsdjyck8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX9ProUS08tSmy
 rc0VZ2/FppHchV8/tK4cWRbu//iWbWtXKjOyyxfh4NtFf31yAtUGOFN6SKxTkyzTEKTWM1PHm/p
 jx1MWsoZGISKQ0l1j+74UvfVfBDWwyOWM0N2EOAq901retPRX9t/QkAGlgvSPDk+CDq0RLLlIvy
 Bxe9gyt5TPbqgbnEILmHmzpXOJDbebiVwd4kCzxMFq4CmOlSmCfhxkZoc9jaNdaScR03MvifE08
 0V9bT3ABhPT6b/Ye8JJjYIKktsBeXnuYGeEqJrZYAYODQxq5khAELeOn8uSwvUrZ/hh8YcsHTbH
 CFGIRLYF9mtOrlRx4JClLnJQbPFVxOPFR5wdjm4MsNN+6dL/MvUVm8pbLHEzYhy7U7i7xTUwabE
 +kQEO04AWkRB+ngtp2lqXZtO46nlBos8eLkgY8MGJ9hfc6ZOTOCitwEgcQjAAeIPoGSdUaYrxjO
 c/bY9vf9ibWF3IIkiIA==
X-Proofpoint-ORIG-GUID: hItpwktHLrTP0jv9hw6cTTGQBJ1iFX2S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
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
> Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
> PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
> instance put it to sleep. The PDC lives outside the GPU and stays
> asleep across a GPU unbind/bind, while gmu->status of the new instance
> starts out clear. The wake sequence is then skipped, the GMU cannot
> reach RPMh and the first GPU open after a rebind fails:
> 
>   *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
>   response
>   *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
>   *ERROR* gpu hw init failed: -110
> 
> Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
> reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
> a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
> within one instance this only happens on the first GMU boot after a
> rebind, and the wake sequence still only follows a sleep. Move
> the bit selection into a helper shared with a6xx_rpmh_stop().
> 
> Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
