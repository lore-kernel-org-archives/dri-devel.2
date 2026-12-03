Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76003606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2/xBlwl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Glay4e+i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD7ED10E62C;
	Thu,  3 Dec 2026 11:07:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E77F610E62C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:07:47 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AFxV63603316
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 11:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=; b=Q2/xBlwlCyLo3ORH
 KbYDEEi9cz5jkhRCm6QyCwzcd7SxC6FkDknllukIyxUxiF+tkPursd0yk2hAvBoj
 XFYQhg8MJf9cPl6YfbBz+60UgLHuM4oo4iXYy6HtDIHWglTU5M0FCAGTDGnze6wd
 z6r/fOk0mxD72YAKUjt15/dtvwW/sF54yXC7elF8evmkEv7YYsckXN9aFB+psf7N
 Yz4wRfGQ5pkgtxrS2u8W5JgGG6gYxNTtZKIoQqfaik3aD/0zRwXhGByc0Bed0KIs
 Bzwya3xs1v2NZBSgOUqsGFA9iLKYUuZhPcMeYTiHpksbk0Ih4T29THM1OitKEat/
 PTBPvg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98vp6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:07:47 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so13724625a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796296067; x=1796900867;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=;
 b=Glay4e+iJQ85Xrd0jSpl444KMEkM7PAe/863NSPjWVRzzJ0NE1a+1YruBjJTu+NLUb
 l69d6nhYYSJ0VgvyIjUiTRZmKscQM+NUHvpt745Y6Pm2ajg0UGA+DcjvD6wxAB7XUO62
 isGWUtEiDIlJ9q5qFiG0WKndmVme0id3b18tEvK12djENE1UnuJKULm7wm4b/zdoV2CM
 LilucWVGzktz3dlIZbzmnYLVJEUTatzDZGkA+TwGJx63irrrLvw5/lqDRp1kiLiwurFE
 L4HOeUdKBfc4cYX3fdrgholo14HcMnHv/An/3KvSMq4ba9IgFMlAOlEe+USh7tGwazGv
 pfMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296067; x=1796900867;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=;
 b=RWKqk6CUbPCdSSAfkqzQpXYC9apMXrhDdTVnItBi7VMrFVJUKlxRlrwwBcjRWtll8Q
 lq8sNbb4jzLlmkmxK/fQcZ6N/eWHVEFYwVDObJ2B+1ahipcm2Guexhwrupt3OrPUy6eu
 qbxIh1b+fqKGmu7YTdepMtPR2qLWRIM/MYL3T4RB94ni9fh2YJe9qgxWCrX37CVqGWsH
 chrgwZdJRfnDTYyLBYJwyoRsTzAvHZDPJ5i6O0vouw2Jda7NEetdkY7Jp90HdPiDtGgQ
 CV9wwm8cwpr2SqLA/qRygeIlkvSUMlAnYnwVcXD8sSJNk+CBE4p5XqD6/6Yf5QwAIXv/
 wHVg==
X-Forwarded-Encrypted: i=1;
 AL+hErHxpLVOupIB3cUq5PjemNGR6xzgKPOogZeAckbvBa2zLMZVzF7ikDgWruX1fYI6l2Y859AbOrFYc4U=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ZhbkSB1USDwaupCdXFSchI2c2KXB5QP/73CrQFUG7sjZcWzJ8
 mIK0n4pPMxAPDlrupWPD/rUCIoGz9Sm5C02WXCEnBPZ+imibZpFCpQmpyYe2MU/w9MvZgfc83nv
 KpReHz91l4Dm5xe36/J13hUXi1lagZ9lwrp9ONdKEk0QOsG5BFrJFo/oEocARray3ygeqPu0=
X-Gm-Gg: AZFdTZfGanOodmJy6BRKcCp/Hlo4IYuUuPncCX4Y87+Cy3hFMTjbR57xkJtgPEBn3Jn
 pTPx4K2Bt6BZSxSnR3gggp02ioI4okrM+sEKMmG2P3NzL017wbCmJaq2Ye+PBBaqRxVUyna0AvR
 +M8/mvI1JTVPrPcuo6HUID/C0+CGjNPXMLTifE140gqf6rVq6FothRHx3K5C43lsbCZ6nmtzig/
 tIAzvEjCshJDQ03zO9WyG8eaxgfT50IfI49OnYyxwTaFACi0FW//STTcYDk5pCIxEsEK577ygpD
 QFGsyQHaOEMNQFHaTYlN9tMatW+FLDWgbAvBp/u1YBp20VhCVfI10cr48bn2bcjgcFqXSFG5ImS
 PLn5+9D8IqMDffOX7SIx3hFs5gWPapNFG98ubOFtm9DUTdz+S1u/bMZCEqLEfGzU1e0/guML0uR
 GxjdIPMw==
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id
 98e67ed59e1d1-3b41c7e119bmr44161772a91.1.1796296066481; 
 Thu, 03 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id
 98e67ed59e1d1-3b41c7e119bmr44161713a91.1.1796296065835; 
 Thu, 03 Dec 2026 03:07:45 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d32fe5sm3998121a91.7.2026.12.03.03.07.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:07:45 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <c631b3f6-77fd-4249-8f8b-ad96adda5ae8@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:37:35 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP bindings
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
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
 <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114d83 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=IFJ9y-M9WCi1uIdVt7wA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: yhkgwSiAEjtAsUBF0vbbVrzYU1KQGw_U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX77wvcfNlCTHd
 ty4oEisFxzmbWWbqJHkH36D/BmzL/leLEPUrx0nFKEqeUmq6eU1FFbU2qLV2NtzVc/Hr4n/ENRJ
 UCIerYEhrt0wBCTn6LMgvT5dfDi7kY1VSGvqGysWKn3T620CD3aAaQHenD4HkXEp6FyH1s6NOdw
 g/N04cNZT3p7EQdsNdZ5T3lFJWOXJpse6ucQ0rfjG4/WkUwziOLgj7btlhd6WxbiYbcA72RImSW
 7X3URcqCnOIPSdLmw900RPdS/UjHsTCRqfxenpyIE9C592O3DwN3lodJ2nGCl67zqh3y2ZSEs+R
 0hXsrHOGzkh7YqMr+o/ytsCLz/eanfDcBCoVDObiP7rmlgI8wqnJIjBEeE7gf21kvHPNq1mHs6r
 Op+JYLRGcegXcB6653JfvvJC6INxzqT+I6r9DcN8XmaCHM/JJ6zIOoefBf1AajOkrdltvhZdP2w
 wAZzX+rE2JDaA+Kl1Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfXy4vxfzrQLyAM
 /nh9ZbxfRyru+iZN0eOTKzsn87WRcNh40c3oKIEzhR5kuobEYxaXqN8QgmNPunTpiuzm/4UIq1z
 jP/ZLBWOOGNL+z+jQNfRp/edr8LlINo=
X-Proofpoint-GUID: yhkgwSiAEjtAsUBF0vbbVrzYU1KQGw_U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030044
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


On 02-12-2026 15:04, Jayant Shekhar wrote:
>
> On 22-10-2026 18:25, Dmitry Baryshkov wrote:
>> On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
>>> On 21-10-2026 14:15, Jayant Shekhar wrote:
>>>> On 15-10-2026 17:47, Dmitry Baryshkov wrote:
>>>>> On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
>>>>>> DCP platforms place the display pipeline under firmware control,
>>>>>> so Linux
>>>>>> cannot discover display resources through direct register
>>>>>> access. The DRM
>>>>>> driver therefore needs device-tree descriptions of the firmware
>>>>>> transport,
>>>>>> display topology, IOMMU contexts, and panel connections.
>>>>>>
>>>>>> Add bindings for the Qualcomm DCP VirtIO display function,
>>>>>> including the
>>>>>> INTF graph and DSI host outputs. Document the framebuffer IOMMU
>>>>>> context,
>>>>>> IPCC power-notify mailbox and interrupts, firmware display
>>>>>> topology, and
>>>>>> firmware-visible IOVA window supplied by the parent VirtIO-MMIO
>>>>>> transport.
>>>>>>
>>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> Assisted-by: LLM
>>>>>> ---
>>>>>>    .../bindings/display/msm/qcom,dcp-dsi.yaml         | 75
>>>>>> +++++++++++++
>>>>>>    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
>>>>>> +++++++++++++++++++
>>>>>>    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
>>>>>> +++++++++++++++++++++
>>>>>>    3 files changed, 307 insertions(+)
>>>>>>
>>>>>> diff --git
>>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> new file mode 100644
>>>>>> index 000000000000..f7178c66c09e
>>>>>> --- /dev/null
>>>>>> +++ 
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> @@ -0,0 +1,75 @@
>>>>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>>>>> +%YAML 1.2
>>>>>> +---
>>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
>>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>> +
>>>>>> +title: Qualcomm DCP DSI host
>>>>>> +
>>>>>> +maintainers:
>>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> +
>>>>>> +description: |
>>>>>> +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
>>>>>> +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
>>>>>> +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
>>>>>> +  platform. The DSI host and its connection to a panel are 
>>>>>> described
>>>>>> +  using the standard DSI controller and OF graph properties.
>>>>>> +
>>>>>> +allOf:
>>>>>> +  - $ref: /schemas/display/dsi-controller.yaml#
>>>>>> +
>>>>>> +properties:
>>>>>> +  reg:
>>>>>> +    maxItems: 1
>>>>>> +    description: Index of this DSI host among its siblings.
>>>>>> +
>>>>>> +  status: true
>>>>>> +
>>>>>> +  ports:
>>>>>> +    $ref: /schemas/graph.yaml#/properties/ports
>>>>>> +    description: |
>>>>>> +      port@0: Input from the DCP virtio device's DPU INTF output 
>>>>>> port.
>>>>>> +      port@1: Output to the attached panel.
>>>>>> +    properties:
>>>>>> +      port@0:
>>>>>> +        $ref: /schemas/graph.yaml#/properties/port
>>>>>> +      port@1:
>>>>>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>>>>>> +        unevaluatedProperties: false
>>>>>> +        properties:
>>>>>> +          endpoint:
>>>>>> +            $ref: /schemas/media/video-interfaces.yaml#
>>>>>> +            unevaluatedProperties: false
>>>>> Why do we need OF graph here? Would it be enough to link one of the
>>>>> ports of the root node with the panel's input?
>>>>>
>>>>>> +
>>>>>> +required:
>>>>>> +  - reg
>>>>>> +  - ports
>>>>>> +
>>>>>> +unevaluatedProperties: false
>>>>>> +
>>>>>> +examples:
>>>>>> +  - |
>>>>>> +    dcp-subsystem {
>>>>>> +        #address-cells = <1>;
>>>>>> +        #size-cells = <0>;
>>>>>> +
>>>>>> +        dsi@0 {
>>>>>> +            reg = <0>;
>>>>>> +            #address-cells = <1>;
>>>>>> +            #size-cells = <0>;
>>>>>> +
>>>>>> +            ports {
>>>>>> +                #address-cells = <1>;
>>>>>> +                #size-cells = <0>;
>>>>>> +
>>>>>> +                port@0 {
>>>>>> +                    reg = <0>;
>>>>>> +                    dcp_dsi0_in: endpoint {
>>>>>> +                        remote-endpoint = <&dcp_intf1_out>;
>>>>>> +                    };
>>>>>> +                };
>>>>>> +
>>>>>> +            };
>>>>>> +        };
>>>>>> +    };
>>>>>> diff --git
>>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> new file mode 100644
>>>>>> index 000000000000..018694310dfb
>>>>>> --- /dev/null
>>>>>> +++
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> @@ -0,0 +1,113 @@
>>>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>>>> +%YAML 1.2
>>>>>> +---
>>>>>> +$id: 
>>>>>> http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
>>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>> +
>>>>>> +title: Qualcomm DCP VirtIO host
>>>>>> +
>>>>>> +maintainers:
>>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> +
>>>>>> +description: |
>>>>>> +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
>>>>>> transport and
>>>>>> +  the host-side IPCC channel used to wake the DCP firmware.
>>>>>> +
>>>>>> +properties:
>>>>>> +  compatible:
>>>>>> +    contains:
>>>>>> +      const: qcom,dcp-virtio
>>>>>> +
>>>>>> +  reg:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  iommus:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  iommu-ranges:
>>>>>> +    $ref: /schemas/types.yaml#/definitions/uint32-array
>>>>>> +
>>>>>> +  interrupts-extended:
>>>>>> +    minItems: 2
>>>>>> +
>>>>>> +  interrupt-names:
>>>>>> +    items:
>>>>>> +      - const: virtio
>>>>>> +      - const: dcp_power_notify_irq
>>>>>> +
>>>>>> +  dma-coherent: true
>>>>>> +
>>>>>> +  mboxes:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  mbox-names:
>>>>>> +    const: dcp-power-tx
>>>>>> +
>>>>>> +  dcp-subsystem:
>>>>>> +    $ref: qcom,dcp.yaml#
>>>>>> +
>>>>>> +required:
>>>>>> +  - compatible
>>>>>> +  - reg
>>>>>> +  - interrupts-extended
>>>>>> +  - interrupt-names
>>>>>> +  - iommus
>>>>>> +  - dcp-subsystem
>>>>>> +
>>>>>> +additionalProperties: false
>>>>>> +
>>>>>> +examples:
>>>>>> +  - |
>>>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>>>> +    #include <dt-bindings/mailbox/qcom-ipcc.h>
>>>>>> +
>>>>>> +    virtio@9be8000 {
>>>>>> +        compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>>> Is it really compatible with virtio,mmio? Can it be handled 
>>>>> completely
>>>>> by virtio,mmio?
>>>>
>>>> There are two possible approaches:
>>>>
>>>> Option 1 — Use the standard VirtIO-MMIO parent (preferred)
>>>>
>>>> Keep the parent as:
>>>>
>>>> compatible = "virtio,mmio";
>>>> reg = <...>;
>>>> interrupts = <...>;
>>>> iommus = <...>;
>>>> iommu-ranges = <...>;
>>>> dma-coherent;
>>>>
>>>> The generic virtio/mmio.yaml binding would be extended only to 
>>>> document
>>>> the generic iommu-ranges property.
>>>>
>>>> The DCP-specific resources would be placed on the virtio,deviceXX 
>>>> child:
>>>>
>>>> dcp-subsystem {
>>>>      compatible = "virtio,deviceXX";
>>>>      iommus = <...>;
>>>>      interrupts-extended = <&ipcc ...>;
>>>>      mboxes = <&ipcc ...>;
>>>>      mbox-names = "dcp-power-tx";
>>>> };
>>>>
>>>> The parent uses the standard VirtIO-MMIO interrupts property. The 
>>>> child
>>>> has one DCP-specific interrupt, so interrupt-names is unnecessary and
>>>> the driver uses interrupt index 0.
>>>>
>>>> Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
>>>>
>>>> Keep a Qualcomm-specific compatible such as:
>>>>
>>>> compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>>
>>>> and extend the parent binding to describe iommu-ranges, the additional
>>>> IPCC interrupt, mailbox, and related DCP resources.
>>>>
>>>> However, this approach duplicates the generic VirtIO-MMIO binding 
>>>> and is
>>>> only justified if the transport requires Qualcomm-specific handling.
>>>> Since the DCP transport is handled completely by the standard
>>>> VirtIO-MMIO driver.
>>>>
>>>> Which one do you prefer?
>>>>
>>>> I will be addressing other comments in v2.
>>>>
>>>>
>>>> Thanks
>>>>
>>>> Jayant
>>>>
>>>>
>>> I think Option 1 is not suitable because the IPCC power-notify 
>>> sequence is
>>> required before the first VirtIO-MMIO register access. The standard
>>> VirtIO-MMIO driver would otherwise probe the DT node directly and 
>>> access the
>>> registers before Qualcomm-specific initialization is complete.
>>>
>>>    Would the following Qualcomm-specific transport approach be 
>>> acceptable?
>>>
>>>    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It 
>>> initializes
>>> IPCC and sends the required power notification before creating a 
>>> synthetic
>>> virtio-mmio platform device.
>>>    - The unchanged generic VirtIO-MMIO driver probes the synthetic 
>>> child,
>>> accesses the MMIO registers, creates the VirtIO queues, and 
>>> registers the
>>> VirtIO device.
>>>    - The DCP VirtIO driver binds to the resulting VirtIO device 
>>> through its
>>> VirtIO device/vendor ID table and initializes HFI, firmware 
>>> capabilities,
>>> and DRM/KMS.
>>>    - The virtio,deviceXX DT child is discovered by the VirtIO core and
>>> describes the DCP-specific IOMMU context, DSI hosts, display graph, and
>>> panels.
>> Anyway, for the next iteration of the patches please be sure to CC
>> VirtIO maintainers and virtio-related mailing lists.
>>
>>>    The flow is:
>>>
>>>    qcom,dcp-virtio
>>>        → IPCC power-up
>>>        → synthetic virtio-mmio device
>>>        → generic VirtIO-MMIO driver
>>>        → virtio,deviceXX DT child
>>>        → DCP HFI/DRM driver
>>>
>>>    Since the Qualcomm wrapper creates and owns the synthetic 
>>> VirtIO-MMIO
>>> device, the parent node uses only:
>>>
>>>    compatible = "qcom,dcp-virtio";
>>>
>>>    It should not also advertise "virtio,mmio", because the generic 
>>> driver
>>> must not probe the parent directly before IPCC initialization.
>
>
> Dmitry, what do you think about this. This way, we won't need a custom 
> transport.
>
> Do you see any issue?
>
>
> dcp: dcp-power {
>
>         compatible = "qcom,dcp-power";
>
>         #power-domain-cells = <0>;
>
>         #address-cells = <2>;
>
>         #size-cells = <2>;
>
>         ranges;
>
>         mboxes = <&ipcc 13 5>;
>
>         mbox-names = "dcp-power-tx";
>
>         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
>
>         interrupt-names = "dcp-power-rx";
>
>         dcp_virtio: virtio@9be8000 {
>
>             compatible = "virtio,mmio";
>
>             reg = <0x0 0x09be8000 0x0 0x1000>;
>
>             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
>
>             power-domains = <&dcp>;
>
>             iommus = <&apps_smmu 0x15a3 0x0>;
>
>             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
>
>             dma-coherent;
>
>             display-subsystem {
>
>                 compatible = "virtio,device34";
>
>                 iommus = <&apps_smmu 0x400 0x2>;
>
>                 #address-cells = <1>;
>
>                 #size-cells = <0>;
>
>                 ports {
>
>                     #address-cells = <1>;
>
>                     #size-cells = <0>;
>
>                     port@1 {
>
>                         reg = <1>;
>
>                         dcp_intf1_out: endpoint {
>
>                         };
>
>                     };
>
>                 };
>
>                 interface@1 {
>
>                     reg = <1>;
>
>                     #address-cells = <1>;
>
>                     #size-cells = <0>;
>
>                     dcp_dsi0: dsi@0 {
>
>                         reg = <0>;
>
>                         #address-cells = <1>;
>
>                         #size-cells = <0>;
>
>                     };
>
>                 };
>
>             };
>
>         };
>
>     };


Hi Dmitry,

Thinking in a directionto move away from custom transport.

The DT describes the host as compatible = "virtio,mmio". The upstream 
virtio_mmio driver handles MMIO registers, feature negotiation, 
virtqueues, and the GIC interrupt.

The DCP DRM driver is the VirtIO function driver. It discovers the 
virtio,device34 function node and uses standard VirtIO APIs to set up 
its HFI queues.

The qcom,dcp-power parent provides the Qualcomm-specific glue: its 
power-domain callback sends the IPCC wake notification before the 
child’s MMIO probe, and its IPCC callback notifies the HFI response queue.

  So DCP-specific IPCC handling remains, but the MMIO VirtIO transport 
itself is standard. The registration-order hunk makes the function 
driver available before the power provider creates the virtio-mmio 
child, allowing it to bind as soon as the standard host registers the 
VirtIO device.

VM will have IPCC access. All VMs have independent IPCC access through 
its own dedicated APPS NS client interfaces since IPCC HW has 
virtualization friendly support. So in our case IPCC can be considered 
as part of guest interface as well.


Call flow like below:

SUSPEND - child first, parent last

   virtio-mmio child
     virtio_mmio_freeze()
       → virtio_device_freeze()
         → dcp_virtio_freeze()
           → stop HFI

   dcp-power parent
     dcp_power_suspend()
       → enable IPCC IRQ wake
       → send suspend notification and wait for acknowledgement
       → set system_suspended on success

   genpd suspend
     → mark the domain off


   RESUME  - genpd phase, then parent, then child

   genpd resume (no-IRQ phase)
     → call dcp_power_domain_on() if the domain is off
       → see system_suspended and return without sending IPCC

   dcp-power parent
     dcp_power_resume()
       → send resume notification and wait for acknowledgement
       → clear system_suspended
       → disable IPCC IRQ wake

   virtio-mmio child
     virtio_mmio_restore()
       → restore VirtIO-MMIO state
       → virtio_device_restore()
         → dcp_virtio_restore()
           → recreate HFI queues and restore HFI queue state

What is your opinion?


Thanks, Jayant


