Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C266B606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dn9j8268;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/hLpsmZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29B2810F160;
	Mon, 30 Nov 2026 15:05:54 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 910E210F158
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:05:43 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8QuH3501117
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=; b=Dn9j82682asBGXMh
 PTSRqNBJcEkvi+Fxa+3vxPKUDrFpiJGjMEA6TgZSidIFUXpxE0NpdRQ2RPaAECH/
 6g7K2W9pJNZY/hhCGE/SuLpU6JS8PfItxkAlR2rFx/sbnrpgyadGUIFJEaVZurDD
 TXtC+fTL3Wcue/LylY1Hejt1fPfAHBdrv5mlQBRWaqOH+PIH9l2YUqBLd8iiFE5d
 Zj8ZliyYHqa12qTxaNXig07pT89bBUgkH88BUyz5nUttmax2aHaay3IJCHm8LrL2
 SNg2Woj20DaToDlnFTUdIZ6l8u8a+zvAw77rhJYsikwd1yyoHftE+PS8a39K/Hd5
 m72qhw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpja40-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:05:42 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id
 586e51a60fabf-4414fb77b6aso494738fac.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796051142; x=1796655942;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
 b=C/hLpsmZvrC9FvdBdVeCS7e9KhN4cGIEp9JO543Td0o3NKXchPv7HYxzVXX9ApslwJ
 MUPuEZt/Gf3TcfKliufw+4tfPSUBbpNxDo5GuD3gWgzD/ikSw/BrdrikeQ9MLNUqHhgN
 7i2ueq8Vlj9ia1DmkB5sUdQ4eTP+qjOo0T/JM4VlvPIPMrxqJrRS4ZPmFJ81aZ2RsT+4
 XycCdpyPbUxnqZYGanvZGv5OzGhA667cas2R0vrrdaCx6zRpJ1Pm3WYHfcprQT6T4ZuB
 N64t69Lg4gRvHcVDllmPyQh5UplS4CA9BZFTTLejVnaCJ0yqgMo06MjUlwwYtbhraEV6
 QDbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051142; x=1796655942;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dkqwFFCoBtSwckDjDpQi01g/0Rr9+IJYckUwWavyLrk=;
 b=0Df2nZ9mERVNXFj6T5wGhJKgFeVGFN/SxZyK4lLwbBRgyHEx6LehTarjexDqZpimpB
 lqSFI9CsX1xrlC331VXwYwVu9GCXorBPdKYE+M+/MjXg3supQL3ge3xNLAjxl91k34eR
 pybfnCQIe9XOfUri/6Hr45wwtuU0ljiwlYsiYtX3axoucSP2DDPgY4dNFskv4/sUDnNz
 R94gERxpiQq2Q40HscsLACkx9ODh9NFqu+4XZtLYhxnTJ9kYIjXuB7SdIQICAemQaVdX
 B/dX3xu3LFfrBN27Z1DcAjngRU4cIGFAPqCqf6+U3aVBNfMlIfTaZfR2H3HsIfR2ID3u
 +0BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF/S0w1u4JvCMgVwUELsTAQ12wZMQECZVVFKM2ueT1CnCEi1JXXQ/TC5NggWAQwszjKMv7eHleHmQU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/sLvNn5ZMiK1X7zydFzISHyV9qsaDfD75tCFotBC/JgjV4AnBS
 9c4W6A+NJTO4Zqnw7+QH03WGOnzQBPf6b5/bvmZAWUQwuJn9tFgLS3WE6ATwqPA5AdSGomBxA7m
 kKUpUNrMdTpv2cBz3tTybYrV2eQbRXY3LwePJ+OMixaGNFP773XJCaa/Q9LTKluYorcUgQxQ=
X-Gm-Gg: AZFdTZfa+GJjX4xqJa+L33GdkIAcglsMlSVvZaOJOwZnEhOYOIasFsipwH8bIQfCflq
 uKhJ1kOY/yCl1hw6P7VkXzFbdh1UOhDCee2yKPKHdorOVWIan+IiWF6Uw50lhddTtUhF3kx0K58
 kypQp3e5GtStqTthW36rM95NrKAc1qsYcMyW8jIfAEb9wGEkqB2tlTJFNMV2pSQnFhFzQcAVBqS
 aMxNI54m2LUVtq/2KZU5sEr4Q4+1VcfWmHWKLyvraY2AYPoW1hKlA50TdBwIQyGOpNU1rJpFliB
 JyY3q70J4i5RdqVq1gwR69RLU5DxXq2U4A7/9JBBAGDKzIVMT/f7HgF1G1yA5+OZp44ONqS3leY
 uQ0WR7+h5Ma7fCzUfwjvQ07Tsr20KP13d5VwSPMC8B19raOCtIp/LRFUTt7JLxOSEwi6g8wU=
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57a09212573mr50424543b6e.3.1796051141496; 
 Mon, 30 Nov 2026 07:05:41 -0800 (PST)
X-Received: by 2002:a05:6808:4fcf:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57a09212573mr50424473b6e.3.1796051140988; 
 Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba36e362bdsm14694610a12.5.2026.11.30.07.05.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:05:40 -0800 (PST)
Message-ID: <09801366-ebb3-4f95-9b43-7b710724a030@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:05:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/msm: Use designated initializers for the map_ops
 tables
To: Sasha Levin <sashal@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261130141501.1793800-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141501.1793800-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mIgL8lwDgJ42hdytlcb21zlYynKVZ6Ja
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d90c6 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1pQmoNPzxExxY7rTXPAA:9
 a=QEXdDO2ut3YA:10 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX2bKWvhBbJl0+
 kiGeZ08lu0o+yRHEttExT3+nzzp6jQeUsV2e5njKWI0eHiTmO1ooBeToGBA1OAo/ZjvWLDptx4F
 hdDeqsjeVze5E1XF4s8OXyHuToNUM7A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX8KlmbtMqyLJx
 NsvhqavHKSwkt2JyLnMFLrRHxnr04CYH/iuPHOYGAjK7zx4SZU9OGbdsH7KGbbtvzIpnCSEfcIi
 x4YHJ+QobpYyS2GybaeTY3UcTCoNrgaINx0c2CifygshfqyRkdX3twQ388CK99mq5Z0pXC9cgWt
 WXxwFG3zMtobbTe4bznWebTJWxkpbv7DXpldFShIdgEqlswgjuwRLZltLNoErJNPzq8f3QOIqT4
 hprgZqDqrSprt0b1YW8uen6VhRsrEpDfY4Ep4Z303xbgG276rBBEACxQu/yJTmkvyepSqWu+X4l
 ETvpSxHtWI1wqXBzcemiFFEWj3eZuy5Hb54NavAED8Ru6QGZ+fnSVff3ALR/uhgHBDsX2ht1pU4
 F+S6r4kfk2Dh65Kf4vAOrUwnxivvKvDEZi2PUDTwBqoY9cqGVhGT+sRR2hiJl+NjSh5sm5WLp+d
 pwxRF/1vNBLVfIdVI7g==
X-Proofpoint-GUID: mIgL8lwDgJ42hdytlcb21zlYynKVZ6Ja
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 3:15 PM, Sasha Levin wrote:
> struct map_ops has only function pointers, so CONFIG_RANDSTRUCT
> randomizes its layout and it can't be initialized positionally. Builds
> with RANDSTRUCT fail on both tables:
> 
>   drivers/gpu/drm/msm/msm_iommu.c:228:2: error: a randomized struct can only be initialized with a designated initializer
>   drivers/gpu/drm/msm/msm_iommu.c:762:2: error: a randomized struct can only be initialized with a designated initializer
> 
> allmodconfig selects RANDSTRUCT_FULL when the compiler supports it and
> no Rust toolchain is available, so KernelCI's allmodconfig builds
> fail too.
> 
> Use designated initializers.
> 
> Fixes: aa20cf2a2960 ("drm/msm: Extract out map/unmap helpers")
> Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
