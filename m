Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C33606A69A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye4UrA3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P2j066D6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5A1010E2AB;
	Thu, 17 Dec 2026 08:26:53 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78E2D10E2AB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:26:42 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7bwVm2395354
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=; b=Ye4UrA3SxiGiAlfT
 vECJbij6JeMTtqTv7WO8TNfWducmR/jnQ5fCFbs0itANRQ80DK9N1rxiqCfVHIoU
 8YvLA0L0ApRxTroebRYz+tUfGRKXQ8iNiOs1YZY4U0G3IR1jLujp5s93ZV3SD5rt
 Y9yeRYbgZP8e7R2QR9aOhPMDrs9S04o4Cc4fHuH+AZIJmEghHIAczVlkEtJcF2h4
 Aee37hSAMaWuM5xg+fv8vd+DOKObvFxKbK3rmgwvW9fhsysPgs9XmbN9QGC7ATKX
 K2iMxFjRNOZAhatAuf5fo5v9kRzDs71dy3E04rhxUFPiKV2Sbwx2MQ1h8gN2Cg8s
 2y8zBA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkb5t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:26:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f0a5868265so5488615ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797496001; x=1798100801;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
 b=P2j066D6NyojeSdsLsqrcPtXWkUMdrxeOJf2EYfVZ0DSQ9vxPklXSi9V3hRRqnRuG6
 9mDnBJUpu+Vx4RM87o+HMz/GvrCpwiImKvVq4iYfnaRqOHYktsn59mIfTn/7i1LZ7sI5
 T5PSrcIUEjH/TsterxJCb7hwBc5hl7f9bGuJtrCniUdpOhcBmcYPmJfktUy5tWYyzo5U
 SQVpC/Hu5jGFFIypijmsdF4INBXlouL/4XBUNlS6PEwej39AC5ddTziJ92hDwf47hVUI
 bVjGhJaAYB8j0/NSqJ64+cMapon1JZOW1AGcOTQFABHK29cxu9D5QRmieQ0VYnHFHAGl
 Vbrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496001; x=1798100801;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xsn/eblPd6oPdfRXe1RD6Wbebuot320yhy3+MjwM538=;
 b=wF09SQdQFahC3QjCkkAA969K7KwRVRoX3Ymq1R6V2z+3EfXr3e/6u+00Lr0wU70d/E
 ANfBezglxyq1XAGEw7JQlks1TfOaJabbsdHUJc0tb69yWsdkaIudAjL5yJopZqWsk/fD
 merJfLrfF7YjhkisukZUXlP8TiUuea3uOEwlZDUKDOuy3qEaDBWHjpyj1OkVROuZi0CY
 JyvH/m7XXfDGY6/CppijLQZgY0/YikF5IZRBiZ59VK7nptOrVEew5kELNyylSRP7TLUe
 0ESXnT8xmUN6lzIRgKqIxnEV3e6gIBFLVoBSJYqBhxmsmfdf5+ZvfLt9c1aDlsBhbqMi
 CJXg==
X-Gm-Message-State: AB4q+uF8GKyWIDJ7As8B+8fwMzgiuljVTlqK7OzNs0GOFo/i/vVFIcpr
 MmisjZ1Whqzg10JG0gryxbjTvLfXy13IOaJVt8kdsNZZt8zUERunDjT+t/EK7+PuzMksNIoBWk5
 26bRpSx/Px6d4+ZLEs9wZkr3RqT27C7eaYdOrJVQxxzzVtuo+qrL6eHUB+obw9MH2Z+96yZ4=
X-Gm-Gg: AZFdTZeFSzi4/4IejURX3bimat1jCpohgbQ68zo6tcWKYxh53b6l+gI2Bsk6ezvmDU3
 vuiBLMoo3n29tyUgHFpsAlj5hapDBDDof+67sGmqBvuM3UIhwnU8p+4mDCYrGypn/KOHaeuZkih
 ly7YLI+B6ZuPaUT0InWhqBI7kh+xS5KSZxzwCA6Cmwn/jh2Eo4rG87Ly8m+NSRxz0n6OGDdj7Qr
 YRMTFY6eXRUKgO81d2Fo4I2gxch+3+V8YQr+eu96g7ENf+UOP0URPCmMztOwKZvBQF5M3rRvMfk
 AYmAl+C+VUdDs1qLmf/wVX3RwJeOa0+VHpHmhkjU30w4UfzPj4L6yp7PVCjbKKjkLFHfas5TljH
 Su+sStBxXi8hZRUthQy+fF/ab1XueVMNDBPWKK7Dutf+tsSob6C73epH0oxFtduu3VCijwXdUVV
 cPsPMbTfH7xMj9M6TVjfG4uwadjcfKThq7mSB8hPDwZLmCmNlPZ1BImQ==
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id
 d9443c01a7336-2f548ca462fmr10483665ad.59.1797496001215; 
 Thu, 17 Dec 2026 00:26:41 -0800 (PST)
X-Received: by 2002:a17:903:2289:b0:2ed:218:6043 with SMTP id
 d9443c01a7336-2f548ca462fmr10483445ad.59.1797496000697; 
 Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6?
 ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e389csm70267365ad.6.2026.12.17.00.26.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:26:40 -0800 (PST)
Message-ID: <6935beb0-6004-4e41-9946-8896a21db61b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253366@kernel.org>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-253366@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kibg_COpaObTA7DpmSfG956zOfvw2NnX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX/onZR60e+BHx
 FYxdG8lVuumZEvKDklVsNnSdVsRTIESyMbK4KIlzFj635n65klbJdQfsQQpALXOsHz93QAKiIf7
 gu5XoOnOO2O/lZ8fMwc2Y2ZgUaqwmFs=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b239cc1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=wUVXLBlNjAIUu31doAsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX4iYPKgXPhQ2S
 XAzam29jaPWBalTAYysp91V2bqif7iXh+QwiImjYJjfZyTA0C9cKqOUVVa/8TI9tNsX/9Y880Nh
 mKeVnTbUmr1SLKlXFWdAUvW3anqpH4XYzkpsG9AraM+gpLaVc/yxDW5S449uBeSqL9OruW0Gzhg
 4WiCfLd9UGaEM+Bzcsk1c6J0HdknfnpthXnb1rHhBTlWWcqDeILSdIrIcvOJOePMDJteAhr0Ixb
 SPOoumIb5JLVsUUuIIz+uFZcN6efR8UsRKDIhzqCEEfw83z8r0i5JkuqiF9avpyzv1wF3pKD5G+
 BjpgkEsYPKCXpLtExgVguzPgrF9uNFn04zJqYNIcKvT/9SUYB+ferTGmn2bg9rXLZWUhChooNkR
 9ojA/9QjBPY+g8Pq+SeT7S/gHRCOa0NprrVuvqAN+jN3djXVMBMkX6PwVwaCsklzxj8xds/noy0
 pE/Sm4Ro/Rz0U5GSpcg==
X-Proofpoint-ORIG-GUID: kibg_COpaObTA7DpmSfG956zOfvw2NnX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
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

On 07/12/2026 06:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: eliza: mdss_hdmi_opp_table caps HDMI modes
>   at 300 MHz
> - [Low] arm64: dts: qcom: eliza: misnamed dpu_intf4_out label for
>   INTF_11 HDMI
> --
> 
> commit 2018c36248afd5c5402a7884f9c72af46e52ccb1
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
> 
> This commit adds the HDMI controller and HDMI PHY device nodes to
> eliza.dtsi, connects the DPU output endpoint to the HDMI input, and
> wires the HDMI PHY clock to dispcc.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c02..289212c01c017 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
>>  							remote-endpoint = <&mdss_dp0_in>;
>>  						};
>>  					};
>> -					/* TODO: HDMI */
>> +
>> +					port@3 {
>> +						reg = <3>;
>> +
>> +						dpu_intf4_out: endpoint {
>> +							remote-endpoint = <&mdss_hdmi_in>;
>> +						};
>> +					};
> 
> [Severity: Low]
> Should this label be dpu_intf11_out instead of dpu_intf4_out?
> 
> In drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h, eliza_intf[]

ack

> has no INTF_4 and maps INTF_HDMI to INTF_11, while the sibling mdss_mdp
> output endpoints (dpu_intf1_out, dpu_intf2_out, dpu_intf0_out) follow
> the hardware INTF_<N> numbering.
> 
> This does not affect runtime binding, since the driver matches by
> phandle and INTF_HDMI, but it misidentifies the hardware interface
> block.
> 
> [ ... ]
> 
>> +				mdss_hdmi_opp_table: opp-table {
>> +					compatible = "operating-points-v2";
>> +
>> +					opp-150000000 {
>> +						opp-hz = /bits/ 64 <150000000>;
>> +						required-opps = <&rpmhpd_opp_low_svs_d1>;
>> +					};
>> +
>> +					opp-300000000 {
>> +						opp-hz = /bits/ 64 <300000000>;
>> +						required-opps = <&rpmhpd_opp_svs>;
>> +					};
>> +				};
> 
> [Severity: Medium]
> Does capping mdss_hdmi_opp_table at 300 MHz block all HDMI modes above
> 300 MHz, including 4K@60Hz at 594 MHz?

No, OPP does not block higher frequencies, but indeed we need NOM OPP
level for 600 MHz.

> 
> msm_hdmi_dev_probe() binds this OPP table to the extp clock
> (DISP_CC_MDSS_HDMI_PCLK_CLK).  msm_hdmi_bridge_tmds_char_rate_valid()
> validates the full TMDS rate up to 600 MHz with
> dev_pm_opp_find_freq_ceil() and returns MODE_CLOCK_RANGE on -ERANGE.
> 
> msm_hdmi_clk_prepare() also passes the full pixclock to
> dev_pm_opp_set_rate() while dividing phy_iface by 2.  In
> drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c, HDMI_PLL_MAX_FREQ is 600 MHz
> and mpll_lut[] goes up to 594 MHz, making those modes unreachable.
> 
> Since 150 MHz and 300 MHz match the divided phy_iface rates
> (pixclock / 2), should this table list the full extp rates up to
> 600 MHz instead?
> 


Best regards,
Krzysztof
