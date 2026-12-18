Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E7C606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAidjUmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5AoV4++
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46CF410E6A5;
	Fri, 18 Dec 2026 12:52:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EBA110E69B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:52:19 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICbGCt303335
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=; b=oAidjUmYGyEOp+eA
 gDHxNNDHExBcRo6VX3K8M7BBSZkPHZZxVNhSWP5NTlXZ/FohfCe3rT3QgXbu6JGw
 ewD0kUaxtRrpGetRDdjdfs/mjFW/QY373cKTRVZY4sZBcV4ZK6XNxqnWlM7TorUc
 WqNaf8+wSrWROErDH7IGUZ91tBlXBz9/02Z8TTeGEobwEvzANs9CNltahtaqFKrK
 h3yEZr77oi+fJ8U1Ye/VUHRo6Mja3/LJo/cRdSsG0fYL5DCIoECyufPxH6wvMsZr
 mleaBaolHIzRk1e7I9Nbevm8lGjyC+ROZoVb2BCJH+w/D011CZNxgyo2Uzf4YsBE
 XC9cKQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e01p4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:52:18 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd652c0385bso1415738a12.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797598338; x=1798203138;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
 b=B5AoV4++NIGUUXaLNr84lkxEX7iaBkGBU1cAwiU/dhXm0ksmQcVea4FAj6Fx0/GHqH
 HemTcV/dYJXLLM5pdw4lGNQUBxvesHlxbxqok1ph89vDpm9hrHvZFTlhHNkoowtz0Adc
 yiOqFNG+mzANgJ5oQHfCbEL1oZZCyJ+okWQ+JsZAG+JPaweVa9phn/gCTBZEpJ3fsRXx
 1Uu515M1J+wfBhfbUtCoL89ewnnolKwTpO4FETCJq8ao0XB7RMn7PjBFUKNxWQ2sP0PL
 +eVCiYqItvBE5nZuNVRcwAwhKr7XpEsvGr3AxKAvQ2bOwDjvbsPa889Vk2WA0sYj9lWc
 4Qrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598338; x=1798203138;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vRh4gqs/JxaMoP5Xg81skbwqCqbA+c1gT7MRDwbN960=;
 b=CqvtfKZxXjp+qN7lzgx4hdgdDcm4jOpc0mkYl1Z/0kWK6++SVV4IuLU4irYXP6d4dk
 2H2fwbIitrXrWJks5rms6muXSoPIk8wzIDDQ/llX9Rs2WnM75ow8abQ7Zz7CuCbGm7Kk
 GEt/w+MvZooUCrSWQzn+rxALHMfj4sGylmNRQ/nFCtrygh/5TBgmQMvYVPNXXN2ui0lU
 Hhzt29/nhHRfzlxmwnY1Pq4h89TUIZPK9bqUrIpJa/F+ICIV8TO0g/TamyTU2VeWEhi7
 SYicrEcyky5OrDTnVmv17/oQXNq9L9M/v4UjBTr+Uib+zkwlytam1qa09jwxQZOBEfoO
 2e/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF3F7FFMnoHf7wIWvgDzqGTqNqQmlHG2XCevnkQA6r5elTB25F1PUKoAvQx06HiuEzVoIKUDMDJ6sA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHyizZ3GF3gBhuBuAHRSAhf/xfziF4anm0w2z4GW1roWhWmtXku
 XKLwFJp8L1dAhMzI7sI9pTJCu4hHvrcnbceuuCzyo8mJwVVQevMGCSLtdrbWBrs5uFQy4iKdoRH
 R1Tn/yTWjeqdXOiB2ndF97LuyzajO7oAuRx3etbMu2Dx2LTfqCIpRtgI6/x33PD1+tW5nUuE=
X-Gm-Gg: AZFdTZe2VWq3PKwSXdJg1MjpKfTiz+5400duGDkt9Y41++KEnjfMWDir8aXByBuxSuT
 4ksb4ScOe1kbz8qOiULpZbh8Zo8FfLn9trGjV/6zRP4N1KR9Pi/Y7k63dcuGKWkWV4AQ0i1hZco
 yW2KlPMNrrE4oh62e7rgyj8D8rF0MgAPQ5D6GWiXT/kYzfwVa7dsXJFfoLHs2FwJh/6W7rrh7g7
 wqNkQ0ZitDUpHSiKSNfZRgt1WkzU42iQgJsxy00hFAfdij8mx6ZInLT0skfm6szkmKekp/3qmsy
 4AHyHGN3Jg2eDrpL10MYGndd4h2Rax8S8NgMnh3DY6jctZBoyBc3EelgPHdRQCyhKSIecGc9jiR
 NcMzpLMwA9hWjEZacK7vyZC9WzjqKNhZoB+teNev079BXFJldMTQhyX+H3TdS94WHeDPKjQhRug
 g1GWi7ddAADaxX
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id
 d9443c01a7336-2f548b6c1ebmr50073055ad.12.1797598338093; 
 Fri, 18 Dec 2026 04:52:18 -0800 (PST)
X-Received: by 2002:a17:903:36d0:b0:2e9:5971:122 with SMTP id
 d9443c01a7336-2f548b6c1ebmr50072795ad.12.1797598337554; 
 Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f552f15d2bsm37985895ad.42.2026.12.18.04.52.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 04:52:17 -0800 (PST)
Message-ID: <fee94ef8-99d1-432a-871f-f61c388e412e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:22:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
 <sashiko-outbox-277668@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277668@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b252c82 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xelnLfajIjBKtwFMPtAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: cLiR5dLq6zJqhSCUIyBhJgFpYlOAHy6U
X-Proofpoint-ORIG-GUID: cLiR5dLq6zJqhSCUIyBhJgFpYlOAHy6U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXwCvoZ7UCuy9S
 h87P/AvT7bVHNwphcpe+qSDjTCA6sb5GaDavOCYWi5XrXnwe26nqDxUrCTiukDqqHO3FCI9bjQY
 HH77pUhmeqEO2gRMFEn0oIAGZ/ku+SzTsyyKd/THUKQckh2FdgJGF2sulsiiO66mq/Vcor92FeK
 9e3Pu03BAbal9PvUerDrgCK/Vol9yl7q/LdRyfo4ZFormtCwvdWAk/I3TKo7HSqCa7kXowCfcgm
 3OBmnzou/VxuwhJ4nTD7NnRMeHISlTHlcqz0tBSdfOFncDsMuke0d8Gwuutoz9qVHEySND7sSkY
 D9qN3WUP1j/LqAh3klHaJ37JOJBJ3b24ElcGRoShRsb5VRgA3ApYvv2d/Hmo2D5uJXX2WCUabgu
 gfv6LyX5Sra6DzadhQjm2HKcQ+c7BXtqY+LGbuAS7wlKT7vyRFiOCsoGniRdAIADcj0GikdRDa5
 ovuY50RPaux1Y0hqpSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX3mwhfw/i4mwc
 6XjiYpTfnbrqJ/p4cWatc0rdYBT0T/Bd0Z638P1gpcdKu347ObnONrxYp4bU9PvBPokz5bZInDl
 CykauGlE8MiTxH8cg301UOmWldD8i9k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 6:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
>    instead of INTR
> --
>
> commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
> SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..17dc873e959d9
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	},
>> +};
> [Severity: Medium]
> As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
> intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?
>
> All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
> adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
> intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
> underruns and risking spurious underrun callbacks.

Ack, I will update this in the next patch.

Thanks,

Nabige Aala

>
> [1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qualcomm.com
>
