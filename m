Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD2C606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+/SI9cF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKTgyqGd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2831010E0B7;
	Fri, 11 Dec 2026 11:09:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0DAE10E7AD
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:59 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pXjH2019627
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=; b=L+/SI9cF/o6KdwXp
 NR1npBCr8uMmCPEriBY1UcWDWwXX3RIz4AQhmwDAq28hn7hgpOf1n5vmW3zsNMrV
 yTWZLePaeNIbVkzqwWXrkrDoYAfCak42/l5KS1CdCjsjqPRdI5Klzu0T/1HLqi47
 W2xGwz1KosGnKPCjv1RQAB2pQQmN4w88dKClu4W/a0wLyFUFm6JMRERIApHMrwCm
 oytT1NyfvYtcskVLOhWfDNmpYB1s7/v9KSjQ1ckJ+i9SlXkJ8u6eYJ2wcsgZbp7W
 RwD2/cxoUY4K39c7hcC96af/5Enm3mVH7gPrnN2TxE9HlhatLFxm8aimxFIGweXz
 3eZ/UQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u24v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:59 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55dc507006bso2275221cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796987338; x=1797592138;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
 b=IKTgyqGdTqtjmRb4t2mQNj/Q7amwoQQY8D6GoKsmkLQl5NSBh01Fe+XL/kj+tmuu+z
 Il3SdTa4nSnNdSidhwh1z/Shl348hBA2KwWuL8biaUB6NGaOjd5d0WKu1uvvKVPOSrcG
 f56uIF+l8DgywGZ+9oj6yukWddErcx8SVFKYW2aJ2PT34QjpIr59T1KpQ2fLxFUl3wRg
 z1h/2WayVB7xtmBwumojYp9OoG3Gty76vW5lV//Uhgi6Axqya/vE2aYnFzn6J/SYsyWT
 f96XnubY/v/kJKGdx6ixE65Jj+L0WYcqtdgxJydHfRPuAoXj3luYg4zHMgrhbqwWEQHX
 gTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987338; x=1797592138;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
 b=pDA/VDMggWVPU9OMBO2oCSzUiyIQn2c8mLK41RvqmazPfS8DeNJZovCoq2QY+alDbG
 CST6eHW9I8k2V+DchMtPhxa6GJAqOwHa+TNUPJuUV7CSGXI8/KdSQYAdON6UMhaphsY9
 KjQR6dKv9M2Z+ZDbw4ajOSHTyWJtU+1MqHvJXIxnKmPXfhCk3reMkKnSVqcEoof3af0V
 ZulDV0z1n8Uk3KEoHmxo5KfVPgmZqBQ+uIvaotXuntrlpNaX7genYovjgBwvNke/8Tru
 AndDFUMu+HrA1wRaGIcSwlNipEYqqp7gpU4ucgTHrSlb/bQYNj94D4nHaZr+j3AoncxI
 v0wQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdbRp6LyAEZfMjJnRqrUZ2DZrqlHQ0AdVuDya9eErrUDflBwcFRHxsMNxmpfQwUQ/n+EZMBd8W668=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/3/Nw6dxEJBs6W4heV3rk/KoEdWmgTJWzQJ4zfxyQfobUngtJm
 X+aG8MuphG708Ur2n1UrDIrEdsyvSea1I/l3lTN7j2/jiU9/nHio+k1tKBdqXzu6VfTqqSIHwDg
 1iXjs4HsKZcv5PEhJ4j8l1Vg/Ew71BMPS8l6zMtuDV5WNexLpSnBQUXUY8KSh7ChQkVelLfA=
X-Gm-Gg: AZFdTZeDQGOrKT0mVqkxMiUpUcKS4o4WJfjr1o1AUuQaSlH33/n1qp4MhUwWUiWVJ2c
 EhpnIELCNVkF7ggKNNF39q12STVARYffDToLvXvIOu9IMdalxQHouXNMAiZ43hZPyA7MiByRed8
 EvPj7rBi0AwW/aOxjcfK/KUJiJ0kNdT0LWr+bgxS8h7LZoDIcZPcr+DTrGwXl/JAhhk7fiRhBt7
 R82uDbZtOvsOSGszaVZ/SaoIMJb8r+Bb1zs3+DrKmzkYyySAAzqkgMm+DHVBhCPMdYm1XTkqjiV
 yHrJ9Dkd4FFALI2iG8fzdiHr4WDkGE7yHM8JTl1kFV8c/XQZXNso6mWC05P/ZP+O6tJVI9vPbmo
 QFK+HYnUZ6SauQYwA1x7A7E36oSJqYbe5Oi5iDL87skuEQDk03ykRUrhD/T7mTj3lw1NPcWk=
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id
 d75a77b69052e-55e98fbe4b8mr42659931cf.1.1796987337991; 
 Fri, 11 Dec 2026 03:08:57 -0800 (PST)
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id
 d75a77b69052e-55e98fbe4b8mr42659171cf.1.1796987337267; 
 Fri, 11 Dec 2026 03:08:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0950644sm67261966b.17.2026.12.11.03.08.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 03:08:56 -0800 (PST)
Message-ID: <112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:08:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
 <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX/A1NqznYN4wN
 YE3aw/eu5BzpB7Q5fwqOHbRPXz6cga1ILMrlorMr50dKtAFgv0G+NMNpJjXfg28K8qXTUrS4FMv
 8jT69t4joDtXiGnLYaIgF/U/7xrMlSaLbpKdvEWt3B/LNGrLELrym3pjnKxCJlhCAF4VqBwKrZc
 Np2tdeiK6dqGXBex75A/9F2PVe1A3iUc/JYOhm1O1v5EH0ZbAyM/dylT0wNmRdxP+4AAZ/Dp5UY
 yZSuNzEqF53odicSNNUtF2+nWULg3gaUeIz7rFfG2kB7DGHyGMO+oLff60aZln+DvmyCT3EkZ5s
 tscMAaVroMGTLSYD27C/c4iWrGz9aKVnT4G36EH5oC8hOTlwOnfyESKCxsoapYSUwT/IDQWdbN0
 ABh/7/TXn8SA129GAPMmUJQtKJt9jxus2KAGyvqFzpBj4mzenTQHr8NW6BPKAVN8ExsbgCyFuoc
 lL31yVre0nj3udsnbPQ==
X-Proofpoint-GUID: QsjvqCFygbkNyjQrxwl_W048Bx5qFe-R
X-Proofpoint-ORIG-GUID: QsjvqCFygbkNyjQrxwl_W048Bx5qFe-R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX0ws1PLIb3wLT
 yEBjvG3v6GNk39GpcLk9VIqVz54IDWzzu3iaqUeCLH1lkF2/aQ1jp+pplNW94Bp0v9j5BKvTg7K
 N8PVAouzMdqTj8gwFVNtoJxJX8+WccQ=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd9cb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zjW-h6Ts3950Uqb437kA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044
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

On 12/11/26 12:05 PM, Konrad Dybcio wrote:
> On 12/11/26 11:53 AM, Nabige Aala wrote:
>> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
>> MDSS revisions used by Nord.
>>
>> This adds:
>> - INTF_9 and INTF_10 to enum dpu_intf
>> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
>> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
>>
>> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
>> which matches how MDP_INTFn_INTR(intf) derives the index.
>>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
>> ---
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>>  3 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> index 5b7cd5241f45..c9c297ca080c 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
> 
> But DPU7.0/SM8350 only goes up to INTF5..
> 
> DPU8-12 go up to INTF8
> 
> Only MDSS13 gets INTF9/10

Correction, 12.1 (Nord) does too and so does 12.2 (Glymur)

12.4 (Eliza) gets up to INTF11

But then 13.0 (Kaanapali) gets up to INTF10 only, again.. perhaps
we can't have a if (ver > X) for this

Konrad
