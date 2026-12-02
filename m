Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86844606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsxHg5i1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpN+WbGM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E41D711200D;
	Wed,  2 Dec 2026 09:34:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9C9211200D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:34:38 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26pRKG4111165
 for <dri-devel@lists.freedesktop.org>; Wed, 2 Dec 2026 09:34:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=; b=EsxHg5i1I+0g+sGK
 zw2pybHlVTBdNKJRySIN0tTaa/b8JcGnP/ZsQU6/ZtQpcMq0VJ1EnJrK5CrTp2aV
 x5915GAdJQfG+/sS3tqpD6UWcLfl53ShBZCNUGiJKD4Vyu263U1eghLG2rTcvb1q
 DeadOUzOv2ECqlGKEyRYGzsK6oeA3eaHJ4nrY02oSy11t/Kejok28sIZawQq0fJX
 MHCdedWbI6z998bP2imPW9eUNntMe46VtwmYDRKo57wLq7Eyv55fiw+lImOCUrUC
 scczvt/64Y12jzP9gGe/N8v5j/JL0md/BlDT/AQMhtb9pmU19CcOGNDB8/zC2T4W
 vcTJsw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkk7m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 09:34:38 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cdb91e288d7so10205152a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 01:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796204077; x=1796808877;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=;
 b=FpN+WbGMzmXaGyJ4JdwMTqPl1eg44/zNqazY0QkIfrkKlM/s4S8jM6q03bnJGgyZyb
 DD5AOBGRelDCgZE6CEKD8xVxIOhhUxuWa7J2UOiVHs9zzNYrm5IcURc8+9GCMOYmRCkQ
 e5KAS2fAIw+AkCxF5qK3F77O5dkVtIb8dSoL6zmMMj0ayiBDQtzpuUQQ7HjnDEvO9I3r
 1ky8YsuI4OJyD5g51M8aJUXSZYgwMg+NeyB80uJ8Kzu4ewvk70S8Zta9TeZ/G0kRS35O
 vu5YJvQlT8IqgPtba+gKvSiIXW/uNOjVvKN6ClhC7fu1HGkLlzkwGkuFJ2C4QNQg2ZpB
 mngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204077; x=1796808877;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=;
 b=VByDINrOgTIbnrLB5q72uR3J3XB1PNM6DqUtXKlxAbGD1jcoGC1c8mTS+6pFW4Wsw+
 YfeAuNc8q0fKmorXuHBySTz1OKooZNzElQIQnf/i0MrJX9sDca4YIKDoGYT/4tyNw8lp
 6L9ayrUK1rdmeINVMsD2AxV2QOnE12jlP54YiZTBn9buM+QpIwnK92tSW+eUax0BtjDv
 jXA6Rsd8rkOzgPcAzMRn8cprM5iAA5ndz7TngRsQrSuUDnPS1Hf7wNT/weD/8SD4XumT
 W3Uaj4kBlrgbUrgHzvCMdOAtYbKhNN47SuiOjan9ooQ+Laa3ls/5KurC303wCFMEjXX8
 PYCw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtx5xIXbstGJq2k+tA36g5jn+NtgmOxPC3Nskc6tbJBmbu3x7C40TkfX1LITicr+IZtKRCeAmo+oc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/AOVfswomNJwpQHEhdnn8vDxzRVytoFhm4LHX/mZ66IVYkYqUP
 67W4MKP8F3Qzxo0BMFrRkK48gr5j8HV8wZasNRdCDL/CfY4FlgWDYZfxQ5H+UMDbRuhHApdQMiS
 khjdOoMthuC9TlGZpbrbQh2rXA1Wsx0YrVHZYs0Vl5tSlAa/7PfyNm7ZqETvuGAMTnr9aiCY=
X-Gm-Gg: AZFdTZd+tcmwZWMJfaIVCxAcJ7Blb3C2b7yaUFNVQHjGdei1l1y7O9amYzbS7n5lONf
 YxaVDpxAN9IV/Zyn5Rhh/V8aZgNnaDvrLNq/IPbywJ6x2a5O1xgcicnWXOD8fE6PZpkYfqgobvS
 EEA5Mf4Y24/dt4ZCxL5pN2CrOLNHk/FyWkhG5TQ7ohMwjT3q+OCVwGOEyVMFa7qJ/m56W+G6TRV
 u2/7fD3oCvnaY1DTsl/QzCmtF0GRMrrQrCmad6v7gAjPp2fiFbDUQxaIolY4dut+Cyb8vOb4cUk
 +A6AEi6qJ4RUuBHyIiDIMY3FOZ4iGsyZ//+XvUlwo331bm8kucel4QYPErxWQb9+PHrAxjfnZfP
 bdshl8Dtbj+NiNEPERGZDUbIJjNJes0gUlVOpsdZa2rgCiT9UCxlLOQFPk04L5SY5mKiTbHIUHb
 g45JhY/A==
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id
 98e67ed59e1d1-3b41c85306cmr41925559a91.1.1796204077201; 
 Wed, 02 Dec 2026 01:34:37 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id
 98e67ed59e1d1-3b41c85306cmr41925527a91.1.1796204076615; 
 Wed, 02 Dec 2026 01:34:36 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b703530sm27926396a91.1.2026.12.02.01.34.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:34:36 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:04:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP bindings
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
Content-Language: en-US
In-Reply-To: <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXzbiIUJhrKO38
 A62RZilkALQuUf8oe5FI9XOFvBYLSpjTFdEZrroMnzjz1Y1XtPKmFB49BgpgNHMliVXzZGq2tGJ
 wU0e9Mo37SnLdIOpia815ywBANI5f7uoG212wkE7pDDmgUSotTO4yAl5HHWgcgfSht5thMDg89h
 OkLf4GT+0s0Cwv5Nvbr8l2PFTn9s6LvjfJZCCCXaVrV0oML1G22fjNS+nZlzLbISBx5Ch5BnViY
 /+pvXLaOqvhDzWoMMifgWHNok0PvE90wXqi3T4rtweYvLIW0F6Rylh/raB7NiR7s0fVDLoXi8Cm
 AsnIsF9qnehkoHNbzfgIvuWgZFZQQ+0r0fZ2jKj1c7+DhpA6+0RZTKicq5cHwuRNZ0oxIaGRH+R
 I9us2AiYUgHe1X7SnJkdcjU5cxWVXDbuPHiJ6KLvCd/tcbEOlJtJnf1CebAOtZxZewPd3LX9vod
 v29LGv2jFxBiDGGHbHQ==
X-Proofpoint-ORIG-GUID: rgiwl_0Nj7F48_wYk_Yg7z2yCSh9ZdDG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX/Fxrh4d6/D16
 J9lu/TocNePA/pKr2LKERJ6pGfjIsW4XOMOtYSHdBMIMcCvEc5yMwZ+OPpi4kgcji81RI6g6jXy
 g/BpX6hzlpGKCCKcoiKS/U+gs3XVHMA=
X-Proofpoint-GUID: rgiwl_0Nj7F48_wYk_Yg7z2yCSh9ZdDG
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fe62e cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nuahrcV-02s8C_Qr8rIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 22-10-2026 18:25, Dmitry Baryshkov wrote:
> On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
>> On 21-10-2026 14:15, Jayant Shekhar wrote:
>>> On 15-10-2026 17:47, Dmitry Baryshkov wrote:
>>>> On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
>>>>> DCP platforms place the display pipeline under firmware control,
>>>>> so Linux
>>>>> cannot discover display resources through direct register
>>>>> access. The DRM
>>>>> driver therefore needs device-tree descriptions of the firmware
>>>>> transport,
>>>>> display topology, IOMMU contexts, and panel connections.
>>>>>
>>>>> Add bindings for the Qualcomm DCP VirtIO display function,
>>>>> including the
>>>>> INTF graph and DSI host outputs. Document the framebuffer IOMMU
>>>>> context,
>>>>> IPCC power-notify mailbox and interrupts, firmware display
>>>>> topology, and
>>>>> firmware-visible IOVA window supplied by the parent VirtIO-MMIO
>>>>> transport.
>>>>>
>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> Assisted-by: LLM
>>>>> ---
>>>>>    .../bindings/display/msm/qcom,dcp-dsi.yaml         |  75
>>>>> +++++++++++++
>>>>>    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
>>>>> +++++++++++++++++++
>>>>>    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
>>>>> +++++++++++++++++++++
>>>>>    3 files changed, 307 insertions(+)
>>>>>
>>>>> diff --git
>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> new file mode 100644
>>>>> index 000000000000..f7178c66c09e
>>>>> --- /dev/null
>>>>> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> @@ -0,0 +1,75 @@
>>>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>>>> +%YAML 1.2
>>>>> +---
>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>> +
>>>>> +title: Qualcomm DCP DSI host
>>>>> +
>>>>> +maintainers:
>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> +
>>>>> +description: |
>>>>> +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
>>>>> +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
>>>>> +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
>>>>> +  platform. The DSI host and its connection to a panel are described
>>>>> +  using the standard DSI controller and OF graph properties.
>>>>> +
>>>>> +allOf:
>>>>> +  - $ref: /schemas/display/dsi-controller.yaml#
>>>>> +
>>>>> +properties:
>>>>> +  reg:
>>>>> +    maxItems: 1
>>>>> +    description: Index of this DSI host among its siblings.
>>>>> +
>>>>> +  status: true
>>>>> +
>>>>> +  ports:
>>>>> +    $ref: /schemas/graph.yaml#/properties/ports
>>>>> +    description: |
>>>>> +      port@0: Input from the DCP virtio device's DPU INTF output port.
>>>>> +      port@1: Output to the attached panel.
>>>>> +    properties:
>>>>> +      port@0:
>>>>> +        $ref: /schemas/graph.yaml#/properties/port
>>>>> +      port@1:
>>>>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>>>>> +        unevaluatedProperties: false
>>>>> +        properties:
>>>>> +          endpoint:
>>>>> +            $ref: /schemas/media/video-interfaces.yaml#
>>>>> +            unevaluatedProperties: false
>>>> Why do we need OF graph here? Would it be enough to link one of the
>>>> ports of the root node with the panel's input?
>>>>
>>>>> +
>>>>> +required:
>>>>> +  - reg
>>>>> +  - ports
>>>>> +
>>>>> +unevaluatedProperties: false
>>>>> +
>>>>> +examples:
>>>>> +  - |
>>>>> +    dcp-subsystem {
>>>>> +        #address-cells = <1>;
>>>>> +        #size-cells = <0>;
>>>>> +
>>>>> +        dsi@0 {
>>>>> +            reg = <0>;
>>>>> +            #address-cells = <1>;
>>>>> +            #size-cells = <0>;
>>>>> +
>>>>> +            ports {
>>>>> +                #address-cells = <1>;
>>>>> +                #size-cells = <0>;
>>>>> +
>>>>> +                port@0 {
>>>>> +                    reg = <0>;
>>>>> +                    dcp_dsi0_in: endpoint {
>>>>> +                        remote-endpoint = <&dcp_intf1_out>;
>>>>> +                    };
>>>>> +                };
>>>>> +
>>>>> +            };
>>>>> +        };
>>>>> +    };
>>>>> diff --git
>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> new file mode 100644
>>>>> index 000000000000..018694310dfb
>>>>> --- /dev/null
>>>>> +++
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> @@ -0,0 +1,113 @@
>>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>>> +%YAML 1.2
>>>>> +---
>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>> +
>>>>> +title: Qualcomm DCP VirtIO host
>>>>> +
>>>>> +maintainers:
>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> +
>>>>> +description: |
>>>>> +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
>>>>> transport and
>>>>> +  the host-side IPCC channel used to wake the DCP firmware.
>>>>> +
>>>>> +properties:
>>>>> +  compatible:
>>>>> +    contains:
>>>>> +      const: qcom,dcp-virtio
>>>>> +
>>>>> +  reg:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  iommus:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  iommu-ranges:
>>>>> +    $ref: /schemas/types.yaml#/definitions/uint32-array
>>>>> +
>>>>> +  interrupts-extended:
>>>>> +    minItems: 2
>>>>> +
>>>>> +  interrupt-names:
>>>>> +    items:
>>>>> +      - const: virtio
>>>>> +      - const: dcp_power_notify_irq
>>>>> +
>>>>> +  dma-coherent: true
>>>>> +
>>>>> +  mboxes:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  mbox-names:
>>>>> +    const: dcp-power-tx
>>>>> +
>>>>> +  dcp-subsystem:
>>>>> +    $ref: qcom,dcp.yaml#
>>>>> +
>>>>> +required:
>>>>> +  - compatible
>>>>> +  - reg
>>>>> +  - interrupts-extended
>>>>> +  - interrupt-names
>>>>> +  - iommus
>>>>> +  - dcp-subsystem
>>>>> +
>>>>> +additionalProperties: false
>>>>> +
>>>>> +examples:
>>>>> +  - |
>>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>>> +    #include <dt-bindings/mailbox/qcom-ipcc.h>
>>>>> +
>>>>> +    virtio@9be8000 {
>>>>> +        compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>> Is it really compatible with virtio,mmio? Can it be handled completely
>>>> by virtio,mmio?
>>>
>>> There are two possible approaches:
>>>
>>> Option 1 — Use the standard VirtIO-MMIO parent (preferred)
>>>
>>> Keep the parent as:
>>>
>>> compatible = "virtio,mmio";
>>> reg = <...>;
>>> interrupts = <...>;
>>> iommus = <...>;
>>> iommu-ranges = <...>;
>>> dma-coherent;
>>>
>>> The generic virtio/mmio.yaml binding would be extended only to document
>>> the generic iommu-ranges property.
>>>
>>> The DCP-specific resources would be placed on the virtio,deviceXX child:
>>>
>>> dcp-subsystem {
>>>      compatible = "virtio,deviceXX";
>>>      iommus = <...>;
>>>      interrupts-extended = <&ipcc ...>;
>>>      mboxes = <&ipcc ...>;
>>>      mbox-names = "dcp-power-tx";
>>> };
>>>
>>> The parent uses the standard VirtIO-MMIO interrupts property. The child
>>> has one DCP-specific interrupt, so interrupt-names is unnecessary and
>>> the driver uses interrupt index 0.
>>>
>>> Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
>>>
>>> Keep a Qualcomm-specific compatible such as:
>>>
>>> compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>
>>> and extend the parent binding to describe iommu-ranges, the additional
>>> IPCC interrupt, mailbox, and related DCP resources.
>>>
>>> However, this approach duplicates the generic VirtIO-MMIO binding and is
>>> only justified if the transport requires Qualcomm-specific handling.
>>> Since the DCP transport is handled completely by the standard
>>> VirtIO-MMIO driver.
>>>
>>> Which one do you prefer?
>>>
>>> I will be addressing other comments in v2.
>>>
>>>
>>> Thanks
>>>
>>> Jayant
>>>
>>>
>> I think Option 1 is not suitable because the IPCC power-notify sequence is
>> required before the first VirtIO-MMIO register access. The standard
>> VirtIO-MMIO driver would otherwise probe the DT node directly and access the
>> registers before Qualcomm-specific initialization is complete.
>>
>>    Would the following Qualcomm-specific transport approach be acceptable?
>>
>>    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It initializes
>> IPCC and sends the required power notification before creating a synthetic
>> virtio-mmio platform device.
>>    - The unchanged generic VirtIO-MMIO driver probes the synthetic child,
>> accesses the MMIO registers, creates the VirtIO queues, and registers the
>> VirtIO device.
>>    - The DCP VirtIO driver binds to the resulting VirtIO device through its
>> VirtIO device/vendor ID table and initializes HFI, firmware capabilities,
>> and DRM/KMS.
>>    - The virtio,deviceXX DT child is discovered by the VirtIO core and
>> describes the DCP-specific IOMMU context, DSI hosts, display graph, and
>> panels.
> Anyway, for the next iteration of the patches please be sure to CC
> VirtIO maintainers and virtio-related mailing lists.
>
>>    The flow is:
>>
>>    qcom,dcp-virtio
>>        → IPCC power-up
>>        → synthetic virtio-mmio device
>>        → generic VirtIO-MMIO driver
>>        → virtio,deviceXX DT child
>>        → DCP HFI/DRM driver
>>
>>    Since the Qualcomm wrapper creates and owns the synthetic VirtIO-MMIO
>> device, the parent node uses only:
>>
>>    compatible = "qcom,dcp-virtio";
>>
>>    It should not also advertise "virtio,mmio", because the generic driver
>> must not probe the parent directly before IPCC initialization.


Dmitry, what do you think about this. This way, we won't need a custom 
transport.

Do you see any issue?


dcp: dcp-power {

         compatible = "qcom,dcp-power";

         #power-domain-cells = <0>;

         #address-cells = <2>;

         #size-cells = <2>;

         ranges;

         mboxes = <&ipcc 13 5>;

         mbox-names = "dcp-power-tx";

         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;

         interrupt-names = "dcp-power-rx";

         dcp_virtio: virtio@9be8000 {

             compatible = "virtio,mmio";

             reg = <0x0 0x09be8000 0x0 0x1000>;

             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;

             power-domains = <&dcp>;

             iommus = <&apps_smmu 0x15a3 0x0>;

             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;

             dma-coherent;

             display-subsystem {

                 compatible = "virtio,device34";

                 iommus = <&apps_smmu 0x400 0x2>;

                 #address-cells = <1>;

                 #size-cells = <0>;

                 ports {

                     #address-cells = <1>;

                     #size-cells = <0>;

                     port@1 {

                         reg = <1>;

                         dcp_intf1_out: endpoint {

                         };

                     };

                 };

                 interface@1 {

                     reg = <1>;

                     #address-cells = <1>;

                     #size-cells = <0>;

                     dcp_dsi0: dsi@0 {

                         reg = <0>;

                         #address-cells = <1>;

                         #size-cells = <0>;

                     };

                 };

             };

         };

     };




