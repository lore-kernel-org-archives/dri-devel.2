Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11820606A336
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsMZtQ70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BvbKb30t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69A1D10E17D;
	Fri, 11 Dec 2026 09:50:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41FA010E17D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:49:52 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8qE9o3115273
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=; b=nsMZtQ70E5tJhSAi
 DfvMoM74W+jn47HeW96YVbpkvhZwZFgQW2NlWi2B7G0KQnXvo7+d1n7WR/Q+oyr4
 xQdnuMwAr49ptIlp13z1T4satMdiZ9VP1lMcTE8SEhsOXVgvSQJq/18J1rB+5lcZ
 o309ApVDtMfOBHU2zsaAgpKYSV12l1+CiUaYRyAPTqTksOAezFZWAFPJLXKW2kXu
 phgyHq4ciOsl/RigJoJ1kh1bjPOCGkjw8aaFUBB3e8zKHwbPIczxIcQYQVUTZEEN
 k/G0j0nlWqoipnKSmyDDGtSQ412k2TURttQrTtD8bj2RZUENEH3Dqj2NacED0O10
 +o4M9Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjfhm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:49:51 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e410e4b8adso612771b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796982590; x=1797587390;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
 b=BvbKb30tEsnaWjDATeKJNQXhU7BRQboBCBYvKX3oSa8AbKhtyNeWJC+7TgNCKO8Dp5
 3q3ACNGH7oBh5lHZyzwCTgpp1OfxsrIK2j/1Fe7IVVOh+ducOiUlpaxRs4AtKAwNFbsd
 N1FTYo2L73xKTcCgUP6JaUCIXT6Q/gAWzRgCYyYLn3J6PFQaHHBTKHus0okAyzUfPO1H
 I/1t8gFyeb0VUluSDVBKqiOjt8Xnx1AknMNU19m7Re5/nZULV3hef2q7LPOdi85kH4E3
 fk0VTXtP39mX8x9h6N16spao0uiuSW3F5LvGvjSZH1fLv+VwUhO9iWJVgi03HVtoUQOF
 upow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796982590; x=1797587390;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fGYBDsUpY0xgYU6Q/8yiCm5WZiB+V3w9p4y83LcMxeo=;
 b=Kf/rAx40z0cwODyxajSl2ZlmlDZ9gv2zUOIjjMdvBQHW8yrEBk1zgqCrjXi8OajcOj
 dv9kwGPtWoZwwyhD254zdZD8+Kfbd7kziHFDtim7P3Mwu9O67nvjwJn+Oflr71tMl7A8
 DEeRXBNFR+TimxOn0g2vn2XMUB01cySQiBGONl+ALI0oFqkSpxZsewqMrb/yDCvHpDih
 R5lVLT2gZ6APEMve6a9fiyN0nOLizkezIoQcCqplSrkUZU4O2mjhk1QZRZwwqDJH5W50
 rr9w7dhs+PRGh/SF99SSia7enH9acvPPmcp0BCVUFE5+EozdzFD+pErqgIwsCyaQiQTH
 2i7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGTkJTUxQvrUEGZ64s3K1P9HzxUbts4RzhfwhN4swGh81I+ejuxJuY7fJYVmLSH3SpqI47zIXC8fLc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHg7VFTlT3TGGZDtUXewbeHs5H5d4EdaahYjfsCEB8bICWmiPP
 rK10pMFlO8IrwEhrLV+wy8aNyRZ3VkZ+7NXyW0qX80Ae0CiQffZsZzw6sT6DFWCLHtFD+DcVMzg
 WfopFQW31IRltMn3B7PWQBV+nvFI4u1v4VCJLrU9hKSXFHKdne5sm3p1FDpwbUWPCg3vtYZA=
X-Gm-Gg: AZFdTZcoVFxHr7kHTj83fTPVaZjUcjIkmDkAf+SdlfeMQ0cBkzojLS2jyBehLAOmlK8
 pujgk1C0vB9d9UixYN3gU6RRtKogLwCMdElJOSeucQ9Bk+g1yooX2GwIYpwpsUiQ/enfPAUp5aT
 Lts4u7cVu+ZtFmxQsyi7NeT/4AtTRG1DNmowOcqD0DDw4CSFU5RAk/XuRLUNRWqTJVrbeicFGkX
 bjkqIoGlFPen21DyhDLZUe9UU1d+igVSwOiTgHBLQMwz/W+M5NhDfuJkPxBzaBtgN8dxeQo0rzP
 NfkcyQl2vNaK8/20aSRfeQQvrORqvG8YEoTuO1XCV3ITfaCk8EGCSfRJqugE+eoPHIA47ImtaQH
 qiLyBe4TlU2WH/iQU9w09xSwgbvbvwxvZpmgxU8AeRQN+mwvWYCJ71+omCppdk1VqWK+HuHoB/s
 /NlA==
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id
 d2e1a72fcca58-8e7c69fd337mr2443174b3a.11.1796982589963; 
 Fri, 11 Dec 2026 01:49:49 -0800 (PST)
X-Received: by 2002:aa7:9063:0:b0:8e1:3062:d2b1 with SMTP id
 d2e1a72fcca58-8e7c69fd337mr2443135b3a.11.1796982589253; 
 Fri, 11 Dec 2026 01:49:49 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7eb6adec6sm1407513b3a.0.2026.12.11.01.49.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 01:49:48 -0800 (PST)
Message-ID: <4ef3edbb-8838-4c56-ab99-f2b283e5a949@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:19:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
 <sashiko-outbox-247631@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-247631@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfXyzDbFGzTV2A2
 ikW1J1GTk72Uv/xGcuKkt7XgESFwOdIbhOmz3w+yzyGPUw7hMOPRPKukvD05JsicBYVRnwsv3j6
 fJ+zc+LBivrom1y1q/v5/vvNJ6Y3tj8Wz70deUcCFtKq+1DSYQgcDEDGNFUeRGNKU5xBeu9Ig0+
 hFexIq1lPgRehxk7SJ0FYVnfZ4miN78cz97uSH3V3yFX1YHcviV9Pd0xOAgWkxA/AR5xzslqrtv
 u1EBkBRO6iRt9b1q4IAEtd3I21/477vtvXuyGHmCgSthwFNeksMyAj1oPEKj/UK5SGJJCoYy3GD
 OWb4OB/7VJQNfUfp/G4S6NlLj2PX/QbHeJHbqjaMXijrYN0NHU4ANSObfvEb3WvZBXxmWNBMKTu
 W4cQZ2fk8mI4CWm4mYURlP2IwEfCKb5swN/wPDaDmfQ1MJiNuctdaVQ+oez44/HQXL3HpKXSupx
 HeEiJUjrFrbdakw9kgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX8PGIJfZG52Cw
 po63lSVfU4x0vYSolcr/8BqIhRDv9FRbFeKCkBVhJUP9YWAEFE490Wdt0z5t0Atyj0FjMcz7LLu
 1qsogNk87LsZw5CB931m4f+ccT62UfM=
X-Proofpoint-ORIG-GUID: L5CPYoLXnQNfiq5YM0RpIlIjYZu7jw6_
X-Proofpoint-GUID: L5CPYoLXnQNfiq5YM0RpIlIjYZu7jw6_
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bc73f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Syj-0YD8d6oUiSw4gtQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038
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


On 12/3/2026 4:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/msm/dpu: conflicting TOP0 IRQ bits for intf_6..intf_10 in
>    nord_intf
> - [Medium] drm/msm/dpu: conflicting intr_wb_done IRQ bit for WB_1 in
>    nord_wb
> --
>
> commit 709b4002519e598fd50a422d47d34116fa23e078
> Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>
> drm/msm/dpu: Add support for DPU 12.1 on Nord
>
> This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm
> Nord SoC and registers the qcom,nord-dpu compatible string in dpu_kms.
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
>> new file mode 100644
>> index 0000000000000..333eccb5c603a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> [ ... ]
>
>> +static const struct dpu_wb_cfg nord_wb[] = {
>> +	{
>> +		.name = "wb_1", .id = WB_1,
>> +		.base = 0x64800, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 7,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
>> +	}, {
>> +		.name = "wb_2", .id = WB_2,
>> +		.base = 0x65000, .len = 0x2c8,
>> +		.features = WB_SDM845_MASK,
>> +		.format_list = wb2_formats_rgb_yuv,
>> +		.num_formats = ARRAY_SIZE(wb2_formats_rgb_yuv),
>> +		.xin_id = 6,
>> +		.maxlinewidth = 4096,
>> +		.intr_wb_done = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 4),
>> +	},
>> +};
> [Severity: Medium]
> Should wb_1 use MDP_SSPP_TOP0_INTR bit 1 instead of bit 3 for
> intr_wb_done?
Ack, It will be bit 1 instead of bit 3 as per IPCAT. I will update in 
the next revision.
> In drivers/gpu/drm/msm/registers/display/mdp5.xml (MDP5_IRQ), WB_1_DONE
> is bit 1 and WB_2_DONE is bit 4, while bit 3 is WD_TIMER_1_DONE.
>
> With bit 3 configured here, writeback completion on WB_1 will wait on
> the wrong IRQ status bit and time out once _dpu_kms_setup_displays()
> initializes writeback blocks other than WB_2.
>
> [ ... ]
>
>> +static const struct dpu_intf_cfg nord_intf[] = {
> [ ... ]
>
>> +	}, {
>> +		.name = "intf_6", .id = INTF_6,
>> +		.base = 0x3a000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 22),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 23),
>> +	}, {
>> +		.name = "intf_7", .id = INTF_7,
>> +		.base = 0x3b000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_0,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 0),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 1),
>> +	}, {
>> +		.name = "intf_8", .id = INTF_8,
>> +		.base = 0x3c000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 3),
>> +	}, {
>> +		.name = "intf_9", .id = INTF_9,
>> +		.base = 0x3d000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 4),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
>> +	}, {
>> +		.name = "intf_10", .id = INTF_10,
>> +		.base = 0x3e000, .len = 0x4bc,
>> +		.type = INTF_DP,
>> +		.controller_id = MSM_DP_CONTROLLER_1,
>> +		.prog_fetch_lines_worst_case = 24,
>> +		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 6),
>> +		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 7),
>> +	},
>> +};
> [Severity: Medium]
> Are the intr_underrun and intr_vsync IRQ indices for intf_6 through
> intf_10 correct for Nord hardware?
>
> In sibling multi-DP catalogs like dpu_12_2_glymur.h and dpu_8_4_sa8775p.h
> (which also omits INTF_5), MDP_SSPP_TOP0_INTR bits 22/23 belong to
> INTF_5, while INTF_6, INTF_7, and INTF_8 use bits 16/17, 18/19, and
> 12/13.

Ack, Glymur and SA8775P INTF's bits are correct only. We follow the same 
for Nord also.

I will correct it in the next revision,

Thanks,

Nabige

>
> Here intf_6 is placed in INTF_5's slot and intf_7 through intf_10 use
> MDP_SSPP_TOP0_INTR2 bits 0 through 7, which no other DPU catalog uses
> for interface interrupts.
>
> If these bits do not match the Nord interrupt map, VSYNC and underrun
> IRQs on intf_6 through intf_10 will never fire when secondary interfaces
> are used (such as for DP MST), causing vblank waits and
> dpu_encoder_phys_vid_wait_for_tx_complete() to fail with -ETIMEDOUT.
>
