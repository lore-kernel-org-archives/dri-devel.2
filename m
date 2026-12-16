Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D418606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1/JF6LG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQLiSefG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08F681128BD;
	Wed, 16 Dec 2026 13:15:11 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A33F71128AD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:00 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbL8Q2331257
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=; b=o1/JF6LGW+pYWWa8
 i35597uBWmiXzZvirFaO08YVilHINGDGp+6zuJrO95xzOYku5xpLYtVHrSTqMi5A
 Mv1CaE0S8+Ha9TwSS4DnocPtYVklAsmQERVesLHwCVNdeKRaEjnT63CANeaqyz9O
 KeWaSYPEqTVTSTqjU/S6DF4xKhr6kMT5DCFbkvJHeM2CPGsjJBLon4/nJHatOlC8
 qKjGoby0TQ8/gVxU6DEgnpKCOwyhEyM/TpMxpzoX658jE4brsuQFY9vmYYpP0XYi
 U4cXL+vA/alTe+7GRIYk+C7GbC2zVsDTk6DnhF+6MuNfI2uiapJ3aVvuwWJ01o8c
 ODrxvw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53wyr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:00 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9a1402854c5so16790241.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426899; x=1798031699;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
 b=gQLiSefGyNfWSdhqLd2lpnp52DRzts+shN47SVL2niLKc4jOauXy5RBex5RVYArjS8
 H8FDgwtr1P2DoTpVePTWe+z/RfZg1I6YRjb5IoYkxmt8/k3x2ZlHKfflPr70kwczU3S8
 gOcqSimd+mMm0nRvlweWc/9d3GBru16gNQ+QmSwrUnEiaqNq1CR2bbzKHOr5N5+tfzgv
 EGrcNWMViCB5kzETBhFZNez49i6+uebkO6uy1OnbccZ5D/vFZN44sbTKS8Mp1hhu4WHF
 5gqQx4dawAjdORWMxM2PNoUN1UTcQui+sqnacBtp7l3977JbiHGh479B9z9YoulY9SE5
 D2tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426899; x=1798031699;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
 b=IzCKk3Di+Sn08eipok4nQEwG1f8tLNRy8jlSMFVT8may7jA93q5Kh1FfR4clhbFbE0
 Tfiy4ralkGPTQgtKUG6XZZ0T9r2i1wq7bB/PiXG0DZ73VYD/QwGAH1P7nWsJPgGG0+vx
 X7nnFpOTDo8BtKMdihuvuXOsitCEq9BrkdGpD2UCfc4OOm8+SORlJm27rUdMd2nBNOAl
 jPQRGz0BfmHsO+J+MMvJN3YebdOqqk8B70uOI2ZUEHHnuswmCOcSwBachqaJpXYsNFRN
 DPu0g3rLxxJ/eUb5/m2ilO55yiorGNu3Dm9mmtlg3CjIdCcDljfnemj5/SMJe3NzznDE
 nLPA==
X-Forwarded-Encrypted: i=1;
 AL+hErEzw0H8M1oZj2HwFPw1lYAcIuvOWiL4A3u1bvpileXQFbENzlh0Je/PZrvna/VdozHWLWMtPGwFj8w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGv5CZfB49L1FdaQ2o3HIaY9fvNrdB32bfk/BFRxPnAxvJ/RFDG
 Y5bn9c+rwhjlpI47+CU7fCmBhzAvI8J5z77XF0dtMbIX8bNZ0olNsbrIQA4r9silLb+1X/MrIRs
 rIVrFY6l3NqeZswxbaoL4BzgsMtllUkhvwTiOkmi5rEvYiCEHD1z2wEHDtSFS3i7vAYeok5Q=
X-Gm-Gg: AZFdTZcOIOaclXuvMSfi4HUj3MalwJ6PMivHmPGNNL2cswp0pntkSjLZlAwmWtMy/5i
 vpy5gyimFiaFPQHERVwKNoDtThd0E5E/udmocajOae9kVNUaXONZvN4zFBprsEU2FL7PSCH/AZ/
 v/+cZsGSBaxuBosinv04gDLaRUb+mh92X1hX0PQk4C18h6XpklIN1+h3eZXFMbUc+J+oeot6CEp
 cMPgpqbGAOx2zIQrGbAXti+N3toIJvWDg/qCcHMPjBLM674AuNqFi2i33wa3hrq23xY1OTAXqrJ
 vejXR/KaALluW45rA19WHOJqDKMAZPvGYEBFcShSLL9E3BhuP3GqC6ByxyfxR/ZKbKIHkhPHJdj
 r7WYBY7cVcRROv/hwhhGtJC6dz7x3OzvKH7kRJkNSIxUeGvBdNlhWRINuhm15n5Ha6cFvgrtOaZ
 9lRnMh8A==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f1ab6ce068mr1552590e0c.5.1797426899173; 
 Wed, 16 Dec 2026 05:14:59 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id
 71dfb90a1353d-5f1ab6ce068mr1552561e0c.5.1797426898680; 
 Wed, 16 Dec 2026 05:14:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cae31csm79560966b.12.2026.12.16.05.14.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:14:57 -0800 (PST)
Message-ID: <40f123e7-3138-4841-9796-fb22ab7c728a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:14:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and
 pre-emphasis for all active lanes
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dLj1n0IZsX470xlorAs2leC5-10wgLC1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX8L7H9KJOIwEx
 GZGUdwNRYcFfgPDoDgLZk68PJRzMi67bczteEs1u+GWuOyD2Kf3g4pJUANYcfbQDRw3p8TbQ2bw
 NJYrIjMlhf0mw2H381zpez6o/pjT2e8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228ed4 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=AF7cJIjlEkqePo4KPkoA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX3Gr+okCsdsox
 qIF+g4aHnlTDFgMFkS7/uNvd/tppOT9LTg38RizwGlTKO5n5ORX23Xx6CALLSjVW1UeKHcMb9w/
 GasvaH3cCfCJWyt+ZI6tyuEki6WJH+bVro2nBXAzPc1+BJ48kssmn/uF4AyV5WlGx7QTUWfzZWz
 Irdfcpsc8+q3jxFP4Mh3ZtSkLbzAFECJ3K4HTDBnOcKJ0FV22lnv+ZkiGVXpcPqVSjfEex10vqL
 vDqGVMi27vzTOmCZnMd9ijnm/pnRspxhsNoonuIXpx+UM9cQB8u3GkidI0dp8pABng/kCEMzUxw
 GC5ZrNcPXs4k1xM2aNh1Ri+17f4M/o2Z+UDp182JEeV7SgKt7haypo7GeOhoBwP/lpsZJzdHlhF
 EwWD1IHWThmDR3zZESYp5/CXZtLE4JtalIjKxeviuhVB192iwNzh6n6YzViUnCFuiVd+4xEu5fT
 pxsCq2ShEfo12yn0tjg==
X-Proofpoint-ORIG-GUID: dLj1n0IZsX470xlorAs2leC5-10wgLC1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052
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

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
> phy_configure_opts_dp and relied on phy_opts->dp.lanes and
> phy_opts->dp.link_rate remaining unchanged since
> msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
> parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).
> 
> Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
> link parameters and program voltage swing and pre-emphasis across all
> active lanes to match the generic PHY DP configuration contract.
> 
> Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
