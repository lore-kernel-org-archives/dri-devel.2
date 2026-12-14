Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BBE606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mSu2Tyex;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGhAAwpb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A424510F703;
	Mon, 14 Dec 2026 14:57:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5102510F6D2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:56:52 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDk3711530365
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=; b=mSu2TyexJ8SY1uo7
 X/JKbJ2MJuklLfNzA4gzv8xEShtUlUJx6KXP/iqZTtoexi+dyyshRjh0b2fStSRs
 gKptdNrY5ZuNPHm+Ord7sgoDeTNPYQ+bf6BPrHKz6LPrsqeZFmq7/+lVQJI60f9t
 bvtRiyOxPaGLAU/qVkIDhJ+Az8FHCPJTtWUIZnoNICfyHU6c4cXZWXVaJLx0b93f
 sN7DGdVkv3RwwaUCEWxdTgWYP6EvPFzc9ziA8zyok0GvG2s7EwxIR6zBsDdpxbR8
 P3+nEilnnq27qp27eKGD2ISNTfW8+/gTc0O+mT3ggFCuBVyfOZKOrVtJMQoHtuEg
 HEfNcA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8tkn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:56:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b089a78f6so51484285a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797260211; x=1797865011;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=;
 b=WGhAAwpbS70QFRO/sfQtwJjg5iF7y3aixnl/mN261yJL43gBAa+/lVznMkcVjR4GjH
 otQy7V4LryGnkABlWgG/QxntVV5vA5rLeBb1UkwzxXmJlM9X4BKwVjEuPnDi0yfUwfzM
 /HR40kFKrZVIPWTpaTxSFeRZHmXHivOOqKp00fUZ0guXvEwatrlVF/0sSXLFrf4250AR
 anD6+KyF8ZmY+Qlo0e/tc3X31H1qooKGLbI2J3xVDwWAxhLOsgerlNnAqyZtiEBTRwDe
 49d05zb9XXTjSNvPQd0Mitp6OpUCChqT/p9v1u15HwU+04hIr9Py0eK8XeIngJB8sOIi
 AzlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260211; x=1797865011;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zBw2RgSM2AulYRyuOE8gyvFDmPMvEIPe+22CSFszCKM=;
 b=UfEtcSsvGyB73KFuN/Jf4nvucYWn5NNxo8VrH1i6pat/OmKLV17Bcrff/bDW/M662e
 RNfmRFNwyZyG1J+rM/KMXVoZB/ipdNcZq0hDoHTrI0lMd/5NprOwzC58R27VVri4C50l
 XOHKoyxc6qTw4FWa0TqOYSoONong3Jt3tRk9h1NUldS0yKFDYElDHIKf+dPdchpTc+qz
 SFuPpVrsj9nvY6SLoJLaWncYV7kfKl+O0ORluLVdvgerrSrZCOOKpdsIJGlIreVFM9ke
 zwS30U6LOXee5GR1Fnq+eZ7w5aVFW562vXetgyZlp2t/OH/ythOUqyajqiIDB/mAd/MP
 qwwA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2/Jbc6FTELUWIEO17upVYyvziW0LGAcCl4TCwpU2gaHkDafdXxZRyrVxjW3O66zyGIE01VRhANeM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Dt0UxlMUk5lH18Q7USjfmkIHT8mlE3gWxQyhMb2yscw7uJRWd
 fRm55Te7mq4Ry/C/2bSSuVxbjDYwvD50IxsGB2D4igVIgAp/awWJCvSHcUEYKlVe9XlRPRYRKS6
 f3V15XMknahqa5CCFFkYQjf9koLwJv0BFuWuX1SWNdiUVpLlb+1aYz4ZJwB1gn01JayFGvaQ=
X-Gm-Gg: AZFdTZcNdeV1GMzhpdpItcUk4o9l8C0c4puc1gnTU/JKMf7LKYgQSK0w61pi5huHPWC
 p9GEGFB5dDDC5SVu4z806wRmvIf2SXgDXx78wa1gh7eTpOUU8VpbB29sOYQXmxRp1A55tqh9M2i
 GTZCWyQx8GVPSI+BYWW1nwJeFHHmYtZWUBquDU8XZfJrfSSbD6G62bZU/CczRMUYATR+P4GP7uj
 O+CxuJcGOIYav17QxS7S1NLCUSnENYYf4s2UL4e4is+RFrJPzed7tbYuPJLU4YI9N3ruKZ8HSp7
 ni/aQZ2OXwhMkk2HQgi73Y1LmovjijcDNV+YEtjhNjtypaiRCPNr8vNOpOYP7AojDhuyzOZT8fU
 cEVtMnBMPOXDlpRF/RdLxdkquCBvz7swVmwsMUO01/DZDXk5UBCfBpCYVW40QgN9kzn6dzWI=
X-Received: by 2002:a05:620a:a7cb:20b0:94c:a84c:63d9 with SMTP id
 af79cd13be357-94ca84c6496mr69780185a.6.1797260210837; 
 Mon, 14 Dec 2026 06:56:50 -0800 (PST)
X-Received: by 2002:a05:620a:a7cb:20b0:94c:a84c:63d9 with SMTP id
 af79cd13be357-94ca84c6496mr69773385a.6.1797260210229; 
 Mon, 14 Dec 2026 06:56:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c407a2dbf0sm2220975a12.0.2026.12.14.06.56.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 06:56:49 -0800 (PST)
Message-ID: <ecd8d2c4-22f7-4fd0-99f2-5c23828de508@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:56:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/msm/adreno: a8xx: Extend GPU speedbin table of
 Mahua
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+tzdEecBSQTQ
 NIZZxx3U4UxUOwj9w7bTU8WB/PMrIoIQywaADssapvDcy8I8/1JBPUOcuaZZMVySbfPDg6rH7FM
 JTvgb1kAaAaGawzdzdH4dC7XCTDy16h530cHZbQJaIRygzxXYA+eTSCZ7jptj00BpkbGJxEDqAY
 uOD4+1x9ChXE4XtnUnPw6C46I+74rblMnxDvOSJQ9ivTwJI/e7icMXkA2iHHVYnHx35ANvdEQg/
 hizVtAMBJkxii3plWi7Uw2dlKagFkWJqaiHTJFQj6jaGIhwz8NdJO39GtgqXpD1lnBEOXD/YjMM
 EDlyZn2NhfWglCAYmL8QKIxaCGWlugNImnkoglKmPiHpYrS8/XFvXnPtiQcyV/7vPOkZLVlp5XU
 fasIC2sQGJRSZrzh1280TH3A9cJpg3lS8DmBech+V1T1KqNeucMlY6NDo0PePLqk6/ogEX0yQqe
 mG1a8FweY+p1d3fi6xA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX1TdrRrRvZ+JJ
 pAK40JhwvW5EfAxl95zsymoLIdK/Nnb6F1P7cYUt0qFA01T1A8TLW2+WYK7YdVG1MuOQfuKajtU
 /6MRwN+kDIqo17d5JGGFn3FAinkntx8=
X-Proofpoint-ORIG-GUID: V5m7KdaRXDCl8Gm39fmwteXfta1jL-gI
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2003b3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QDjCMyA0A8yHJihhU1wA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: V5m7KdaRXDCl8Gm39fmwteXfta1jL-gI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059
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

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Add missing speed bin entries (indices 4-8) to the a8xx GPU catalog
> to cover the complete set of supported SKU variants of Mahua/X2-85 GPU.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
