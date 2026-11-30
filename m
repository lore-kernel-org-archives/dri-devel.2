Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BBB606A335
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RX/mZjp2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bu4CPeO2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E7A410E262;
	Mon, 30 Nov 2026 08:30:07 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A7310E262
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:29:55 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GOrb2449070
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=; b=RX/mZjp2rNG3e3sT
 fTANgrWoEcNEByLd8D2PcH6yvCJxLLZCyxtdSMjJ6UmceMZxeBMaxhJ3SUV4KvSe
 6IgR7B+Vp9C6BF6G2NNyOlERycv8m5vyOiTuPqnni10auQbUQRW62c9o03WlNl4s
 P4+xDxSikuMARWcAc90svQXxBzlXKUtP1ELjKiYMxfEt/J5ZWFaEImK4jUWr1K/f
 7TRgm9bM3M5rpuZxCwDi7spw4GIecqaAmhcw/SOTUr266uNwy1+5tomABD/z0IcO
 x1UuoHqsMUfT6ptLMmddTDjkBsJNQ2d9O2Zw/kt3o/Y8FwxFYmQ+fhOztByagtAe
 oezeGg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgp6s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:29:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55c4997063aso28113441cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796027394; x=1796632194;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
 b=bu4CPeO2EpWPT3QH+hyibBeZxkmzVkZH4XgZ0IraDHI2OBis/AlutPStStDQwmDUlx
 b3ASVoUEb4LphmrxfdhFJsMoX1xHGkL2dZ+20lawbPfzxpApSnFkrzPPcz1xJZOhwqEO
 lg9dzV+AGk3/ldJb/2jvWA3TWD5p/8uWoGR0TAAT0r6h7wmQfpORPUkEoBOtOiG1nSpg
 2Pf8Lk2IhYAfZ0uD8S4Inrev38v2Um/kxTCdYECU/CcQ4MKvDUF2IU/wj/u6Hc/C+cQl
 1eQ5SHGo6W6OCLQYRr9UygcI06ogE8xe9sYhcGBoaq1VitvNU2rDffWIjjDjc7fgc1mw
 RiJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027394; x=1796632194;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
 b=reOCebTevMKNJ6D2Mudo6JSSZ9ohzaJmPyegmFjm4Rs0sPDUefDLlvWmGPqpgjeclJ
 PTKKe2MqNhzQxXqzSTPBrC173aJ8nI6IhCuXMkTPHVm3GKbf5ZreRoW2Pd8hmG2Enard
 j8cFVRddilr4LuVXu2F1N4ynp4xlWgWruIFQ30DkUOzNH6r4v+c17GDY5HaNBSeemky0
 wZrQRQtcyclZVG3gLHgk9hKDFjtkmMEzCHpUoD5YesBHqy+npq4WO5xrogKu13s3iDrN
 FtSF7yrrrNXlAZdeWs3040SvKbF0KQFKMeD7Qqzvf+6SufIBaz/VvunYclYpv6tRlqBU
 4F1w==
X-Forwarded-Encrypted: i=1;
 AL+hErHT34n6pupJk/tZN22HQuWElbL38S0mBLHone0AG3tu2tlenQCGbepsn7L+hqNskiJ76dJmi6AsbJI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+EeIYg4GSGI2lHt+XF81UVxE0mkj8AcGyqHZsjl6vhAP/DMnHn
 zv7U4K5ujPZVfwo0aFod5oxL3loB6slQzqr5lgeWWokPe8bvp5il+cMWnHP4f0oQqf0cbNIYT6X
 aQJi/zcp/p2jlkdg7zgpHGwLd6gk+qF6B1Nn2oUp1d76VpimolnzeVBMdt6AiUYPdsMu2PaM=
X-Gm-Gg: AZFdTZe848pRH2+hvoCJItaaJpBSiJJVsBjiBGmqd/L3iX9oCmfnE9eTIPbQsN9ip/r
 q49A2vafSadppiL+8sgqeoWxar4y0DJ2P6dTxsstfkxIRmdRmIPoWg66IUXyZN4AVgBHFNqOlPy
 YypNsETvf34QztOfgcwFKWBcCpHtVXJzp8fFtCtTL22ZvOQg3nFm3URCG2RHI94YBoCJ7TG2uTA
 22ngK/QKTWQSS/BZgEgNAuPr7BLqEYq2sQuu8vLhKpJb0lRFnqVU/dK38HPS6iRIXo3KSlgKRiO
 +JLlHwCsz/JAFqDb2iPRhdfCgQtYP/7F63RPWzXqCSm86QyCt+v8TDI088GBI3wAbq763Gwcm2o
 oZ+KcRt1GL+vZYdQRNXApnZ73F503SAvO+azHXOPcVWJ63lTCFe4OsHPtGu+UxiQDv/n6PEc=
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id
 d75a77b69052e-55d76ad4456mr574965201cf.5.1796027393979; 
 Mon, 30 Nov 2026 00:29:53 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id
 d75a77b69052e-55d76ad4456mr574964961cf.5.1796027393602; 
 Mon, 30 Nov 2026 00:29:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afed607sm1122695066b.77.2026.11.30.00.29.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:29:52 -0800 (PST)
Message-ID: <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:29:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions
 against the GPU device
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
 quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
 konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mjQ-HL5-PowYJwXMLdh_TxAUoRBlzEkE
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3402 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=cI1_8yXEIzFkfU_PD-IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX8qc7Z5/mz3AH
 kQ+KFT1/si4ZLqcuQUYXjDTxT0YovpcdGnl1c4XHD3RK2xGl+XSamwQuc7bajjdW7Tm6PisRRTj
 751PjHT/p7+ZnstRA4QD0bsIKHCyKec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXw8vqbsUCXKng
 O5CD0b9qULo355SMJ3Za78ycd4aKZh7WLFlOfuLFFcheZAwt5xH+s1KqIKtyGjUDd6/+B7//NWh
 DfPfo1xvpSCaHqgFBj/Iel0tN/n4PdSNXtbmyZuPKm2Z/Z7ptjGEjZjggoBgqp71Juc8AFdBxk0
 nxp4Rrc1sTQ0UkWBPyLkts8uGKEBfPKMIASh7wl7e3eP2RZiSmcdO9FvWhBWbQYNSPIkAkOe6fd
 mhv2eWLQ8mb5wkcKwMtRdw3/jG5GJEPLRFdHKq+pL6qSVlB8uAw+ZOe5sjs5zEI91LAI9GQ/78h
 otQz1K//7dz+KZlwkjjzcesZkr8MJGvDnUzNWpDYemSR/BgpBut8w5Qx1pNmfEAeCO8dCB/tAgB
 RaiEjmYmLWNlmDJHt5NT3TNtRfyUcwP/Acvf29srCFqI3oYrbN4iSoBXTCVRfONxxVoP90Q/b7n
 He6qOvZ62/8bDnnnJAQ==
X-Proofpoint-GUID: mjQ-HL5-PowYJwXMLdh_TxAUoRBlzEkE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
> the rscc, gmu_pdc and gmu_pdc_seq regions with
> devm_platform_ioremap_resource_byname() on the GMU device. That device
> has no driver, so its devres are never released and the regions cannot
> be requested again on the next bind:
> 
>   3d6a000.gmu: error -EBUSY: can't request region for resource
>   [mem 0x03d50000-0x03d5ffff]
>   msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19

msm-next currently carries a patch to bind a driver to the GMU

Konrad
