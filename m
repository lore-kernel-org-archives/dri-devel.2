Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D203606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esi7vIE/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5B0z3rb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E87B11285B;
	Thu,  3 Dec 2026 12:17:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD02B10E441
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:17:41 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AG7Vr3965848
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 12:17:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JMnk8S/GOA/sH8rTeufuUa4/4HQmc8kzrxGq53OMduU=; b=esi7vIE/fV9eobL4
 1y8MOic9pK1g7nn5wtF8uZ6mS9xVgP9lAWmp92JUEOqQgt1cGqRdWdq38FoQ66Hk
 eKpnURORTr/oJ0l9+x4NVFipN8E82ocEdDe3rFV2h14hGlGcW4T/25oV4fYj2Lww
 0AZxZfc7rAcTWyKZFm4Rl+YTOwzHHY5FjT03hKBIxdAeONic4Jo46IeO6ZXiFjYK
 LWf+RuM2S7FqP1GEjHYbqMp9yJ0xfCDxSMbEmzcsYsPji/toNB26ggDJg7pLRNh7
 10qFSQsqNg1FedpqY8D/7fSm1xSC6vIuD5eJSgWehBh0CBnfO4jHQ88o+YdUTp03
 pthD9g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hfet-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 12:17:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9495c71055bso1721093185a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 04:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796300260; x=1796905060;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JMnk8S/GOA/sH8rTeufuUa4/4HQmc8kzrxGq53OMduU=;
 b=g5B0z3rb2wGa6CwL67kapP0AqHKJu7hU0ih7oWY5MnHQHyca36LpeKwaw6gmBb/hiw
 c2Xp/mjOWZbL5QMn+0U5MUmO/eKfxEVyuYTwr1X1vNDESb1PMvJ9W3kPFuCUsR2YAp+n
 kQQK8QZY+G37Gr2s/qWnG3fN/gZpK1Om0pSQgxPPXQ1Wm5Mtg5dfk5oan608DMD8bcuS
 pebM/CCg7Kd2NI9LPNJm/Y5jEOOC8GDoiNQ+1y1quSV1YtQ/Pw1Dvr4I63ri2KWzhzUa
 vcV8xyE8K719EjiIEGoPUY7u3PVIHZ/rerdH4IKaQj4XiM2ffLfpCEvjmLEu28tXdp5O
 Q4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796300260; x=1796905060;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JMnk8S/GOA/sH8rTeufuUa4/4HQmc8kzrxGq53OMduU=;
 b=KRJHnzF+yNvwzFa7I8IiLsIX2NecZIV72jqmySgAo3e0wJFL/fTHGKGgO7F5/xe6WL
 cslKwWEEoLQ8si26/Q8M1gDvgRacAUrDet2WvTqa3U1vNq0RKQkTWRbBCNgO7X1uNvhM
 jNgoCazfEBqPd/imnc8XEh1yVtB2kE8E3fH/1LTrrPJZMBJRZtFauBnvfVzRURliqHIp
 G0YnSm4LS6PiqyZXyKmxP2WzHqHNPjmE05CYYdN+90K+DwKUjIFaWC62otJnbXAeW/iT
 +0/7qoyEgQn1a052sIy/P7c76KFZYqo9vDXcCSeSX07uNJf6+r5xDpoYZPdkxxamcXzk
 PUTg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmLLif8eaBa1jrPQOlrdRTUTt7Ga4dNg9q+COsePWIbv+J7Ve+mDtnwIoAvGIBXWTPICzsiDRm+UY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/u+i184iufUDoGHHlM1q41vwR4NI9HNmEwb7e+o7UiSRfZnbFh
 uevr/MerD1vaSy9QUAyL+7yqwxoF7T96mKGeZyLGyEsv4t/l7ZRtixYmD/QO+Lu5GmmKIIFgFRl
 9fuWnkyCn9o6zndyv6lYPPqXEEkMf53IUOmJF96F3rMNmSzLnW5ggsnYoWqOwXyWW3zQkL3c=
X-Gm-Gg: AZFdTZdOVn/8r+BOg8gqlIAvv/MjrDlZSljU85hsMK1UN7YXNWwSvDcO0vIXAcJZru/
 WhiHZDccVMm7b5jt3m2IYT4GOBuLFovcT0KiSrvjGpkokgH9iOJHm9h4hRDzWHDAc266K2Ygunh
 MEj3neVBHLMzOkNszSrG1pUQGVsmPbZBSzDb91fs2rhLMbrhe7QAF2H9eR8CprEn+7Vq31JafZ9
 zKeT2CH+O+3H06mcdl1SyOKL54XN9ium91CKIoP3udH3NcOkeeBityZN8WCaGzd0Ez9aniP1CZR
 7beH8iwsbjClH//3pSnM0ym42kHRS1LbVHwAly8E9mySBgzvH957s2soVy8K8W03WxlD1v4Gx0s
 hPsZJ+RURtdTz63NOHwE76qP1cc72TXkS0fiuC65V57keJHt11Nus5hztarsJ036UBcbmz/8gZL
 tUqHsHh4/9BJu3pJIDOn77+C5Vqgz0E7sO3Tw970g+wdEMlYu5uAhqHlOCqrtt
X-Received: by 2002:a05:620a:4386:b0:949:66af:f551 with SMTP id
 af79cd13be357-949bab68087mr7772667085a.67.1796300259983; 
 Thu, 03 Dec 2026 04:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:4386:b0:949:66af:f551 with SMTP id
 af79cd13be357-949bab68087mr7772662185a.67.1796300259385; 
 Thu, 03 Dec 2026 04:17:39 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcf33576sm10408864e87.6.2026.12.03.04.17.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Date: Thu, 3 Dec 2026 14:17:33 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP bindings
Message-ID: <g72zgjedgdcwzgsnel2lc6m5n2bljh67nkco6qlxe22iz3kipm@vnyh4iezqmb2>
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
 <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
 <c631b3f6-77fd-4249-8f8b-ad96adda5ae8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c631b3f6-77fd-4249-8f8b-ad96adda5ae8@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115de5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=d1YvvzSg2pnMbWqPqfEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX0purmNwcA2lW
 PMFDTs5emSPYe7lPZ7tBr5U1nUg11DoVaFIv3ie7uplNX6IuDRqx8TKUho9jNmatM1WCcQUXV/J
 hb/55jy4vltgnlrKegt8IqyPezG6A/MI3uL6XnQDZjyATt6I3kfeNTkSkACzBUmENg91MX2jkOi
 Y/MOAo/1gyPv0mV7690XfKm1G+pCj8oQhrZiODlrXMOPzoPFYsG5pSMaWsJXSI6YkCbwWQkmztZ
 TqqceIAIkqfTFf78qZk6arp6JZlsRHpnl7l6bqYW8pnW1hPM9EU3p+hl1wgqEU90J/Ojza0q9+p
 +GWDFB6BIFFeh5yGzfRg4Aruv1bRK2LvDm8ka5nKILWsIMNCB/W01u1R8BU7x+9hM2VL9Dmix8b
 ZXeKGTdKJQg4J39TbOxS2rkSQkeTJPqpDCMARKv2+j4i3QeX/q2kC5zDRvSsg0cIYPJurDHl4l9
 CFex5Q3fuXB3/QweCrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX27hFl4cle+D/
 JdEC3q9egz4+Q/lRThys/HNeIHZjC4Bj1jNZhMA0K0X9Wt7+mBe7yez+HDVg03EeLj7fOxrS023
 HMH6yaSWp6FGYC4s6WVWV6sZxenK0Xk=
X-Proofpoint-ORIG-GUID: 3drAi22WnosAd0qzphvZzJk9vo7GAKw8
X-Proofpoint-GUID: 3drAi22WnosAd0qzphvZzJk9vo7GAKw8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:37:35PM +0530, Jayant Shekhar wrote:
> 
> On 02-12-2026 15:04, Jayant Shekhar wrote:
> > 
> > On 22-10-2026 18:25, Dmitry Baryshkov wrote:
> > > On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
> > > > On 21-10-2026 14:15, Jayant Shekhar wrote:
> > > > > On 15-10-2026 17:47, Dmitry Baryshkov wrote:
> > > > > > On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
> > > > > > > DCP platforms place the display pipeline under firmware control,
> > > > > > > so Linux
> > > > > > > cannot discover display resources through direct register
> > > > > > > access. The DRM
> > > > > > > driver therefore needs device-tree descriptions of the firmware
> > > > > > > transport,
> > > > > > > display topology, IOMMU contexts, and panel connections.
> > > > > > > 
> > > > > > > Add bindings for the Qualcomm DCP VirtIO display function,
> > > > > > > including the
> > > > > > > INTF graph and DSI host outputs. Document the framebuffer IOMMU
> > > > > > > context,
> > > > > > > IPCC power-notify mailbox and interrupts, firmware display
> > > > > > > topology, and
> > > > > > > firmware-visible IOVA window supplied by the parent VirtIO-MMIO
> > > > > > > transport.
> > > > > > > 
> > > > > > > Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > > Assisted-by: LLM
> > > > > > > ---
> > > > > > >    .../bindings/display/msm/qcom,dcp-dsi.yaml         | 75
> > > > > > > +++++++++++++
> > > > > > >    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
> > > > > > > +++++++++++++++++++
> > > > > > >    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
> > > > > > > +++++++++++++++++++++
> > > > > > >    3 files changed, 307 insertions(+)
> > > > > > > 
> > > > > > > diff --git
> > > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > > new file mode 100644
> > > > > > > index 000000000000..f7178c66c09e
> > > > > > > --- /dev/null
> > > > > > > +++
> > > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > > @@ -0,0 +1,75 @@
> > > > > > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > > > > > +%YAML 1.2
> > > > > > > +---
> > > > > > > +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
> > > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > > +
> > > > > > > +title: Qualcomm DCP DSI host
> > > > > > > +
> > > > > > > +maintainers:
> > > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > > +
> > > > > > > +description: |
> > > > > > > +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
> > > > > > > +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
> > > > > > > +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
> > > > > > > +  platform. The DSI host and its connection to a
> > > > > > > panel are described
> > > > > > > +  using the standard DSI controller and OF graph properties.
> > > > > > > +
> > > > > > > +allOf:
> > > > > > > +  - $ref: /schemas/display/dsi-controller.yaml#
> > > > > > > +
> > > > > > > +properties:
> > > > > > > +  reg:
> > > > > > > +    maxItems: 1
> > > > > > > +    description: Index of this DSI host among its siblings.
> > > > > > > +
> > > > > > > +  status: true
> > > > > > > +
> > > > > > > +  ports:
> > > > > > > +    $ref: /schemas/graph.yaml#/properties/ports
> > > > > > > +    description: |
> > > > > > > +      port@0: Input from the DCP virtio device's
> > > > > > > DPU INTF output port.
> > > > > > > +      port@1: Output to the attached panel.
> > > > > > > +    properties:
> > > > > > > +      port@0:
> > > > > > > +        $ref: /schemas/graph.yaml#/properties/port
> > > > > > > +      port@1:
> > > > > > > +        $ref: /schemas/graph.yaml#/$defs/port-base
> > > > > > > +        unevaluatedProperties: false
> > > > > > > +        properties:
> > > > > > > +          endpoint:
> > > > > > > +            $ref: /schemas/media/video-interfaces.yaml#
> > > > > > > +            unevaluatedProperties: false
> > > > > > Why do we need OF graph here? Would it be enough to link one of the
> > > > > > ports of the root node with the panel's input?
> > > > > > 
> > > > > > > +
> > > > > > > +required:
> > > > > > > +  - reg
> > > > > > > +  - ports
> > > > > > > +
> > > > > > > +unevaluatedProperties: false
> > > > > > > +
> > > > > > > +examples:
> > > > > > > +  - |
> > > > > > > +    dcp-subsystem {
> > > > > > > +        #address-cells = <1>;
> > > > > > > +        #size-cells = <0>;
> > > > > > > +
> > > > > > > +        dsi@0 {
> > > > > > > +            reg = <0>;
> > > > > > > +            #address-cells = <1>;
> > > > > > > +            #size-cells = <0>;
> > > > > > > +
> > > > > > > +            ports {
> > > > > > > +                #address-cells = <1>;
> > > > > > > +                #size-cells = <0>;
> > > > > > > +
> > > > > > > +                port@0 {
> > > > > > > +                    reg = <0>;
> > > > > > > +                    dcp_dsi0_in: endpoint {
> > > > > > > +                        remote-endpoint = <&dcp_intf1_out>;
> > > > > > > +                    };
> > > > > > > +                };
> > > > > > > +
> > > > > > > +            };
> > > > > > > +        };
> > > > > > > +    };
> > > > > > > diff --git
> > > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > > new file mode 100644
> > > > > > > index 000000000000..018694310dfb
> > > > > > > --- /dev/null
> > > > > > > +++
> > > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > > @@ -0,0 +1,113 @@
> > > > > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > > > > +%YAML 1.2
> > > > > > > +---
> > > > > > > +$id:
> > > > > > > http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
> > > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > > +
> > > > > > > +title: Qualcomm DCP VirtIO host
> > > > > > > +
> > > > > > > +maintainers:
> > > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > > +
> > > > > > > +description: |
> > > > > > > +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
> > > > > > > transport and
> > > > > > > +  the host-side IPCC channel used to wake the DCP firmware.
> > > > > > > +
> > > > > > > +properties:
> > > > > > > +  compatible:
> > > > > > > +    contains:
> > > > > > > +      const: qcom,dcp-virtio
> > > > > > > +
> > > > > > > +  reg:
> > > > > > > +    maxItems: 1
> > > > > > > +
> > > > > > > +  iommus:
> > > > > > > +    maxItems: 1
> > > > > > > +
> > > > > > > +  iommu-ranges:
> > > > > > > +    $ref: /schemas/types.yaml#/definitions/uint32-array
> > > > > > > +
> > > > > > > +  interrupts-extended:
> > > > > > > +    minItems: 2
> > > > > > > +
> > > > > > > +  interrupt-names:
> > > > > > > +    items:
> > > > > > > +      - const: virtio
> > > > > > > +      - const: dcp_power_notify_irq
> > > > > > > +
> > > > > > > +  dma-coherent: true
> > > > > > > +
> > > > > > > +  mboxes:
> > > > > > > +    maxItems: 1
> > > > > > > +
> > > > > > > +  mbox-names:
> > > > > > > +    const: dcp-power-tx
> > > > > > > +
> > > > > > > +  dcp-subsystem:
> > > > > > > +    $ref: qcom,dcp.yaml#
> > > > > > > +
> > > > > > > +required:
> > > > > > > +  - compatible
> > > > > > > +  - reg
> > > > > > > +  - interrupts-extended
> > > > > > > +  - interrupt-names
> > > > > > > +  - iommus
> > > > > > > +  - dcp-subsystem
> > > > > > > +
> > > > > > > +additionalProperties: false
> > > > > > > +
> > > > > > > +examples:
> > > > > > > +  - |
> > > > > > > +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> > > > > > > +    #include <dt-bindings/mailbox/qcom-ipcc.h>
> > > > > > > +
> > > > > > > +    virtio@9be8000 {
> > > > > > > +        compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > > > Is it really compatible with virtio,mmio? Can it be
> > > > > > handled completely
> > > > > > by virtio,mmio?
> > > > > 
> > > > > There are two possible approaches:
> > > > > 
> > > > > Option 1 — Use the standard VirtIO-MMIO parent (preferred)
> > > > > 
> > > > > Keep the parent as:
> > > > > 
> > > > > compatible = "virtio,mmio";
> > > > > reg = <...>;
> > > > > interrupts = <...>;
> > > > > iommus = <...>;
> > > > > iommu-ranges = <...>;
> > > > > dma-coherent;
> > > > > 
> > > > > The generic virtio/mmio.yaml binding would be extended only
> > > > > to document
> > > > > the generic iommu-ranges property.
> > > > > 
> > > > > The DCP-specific resources would be placed on the
> > > > > virtio,deviceXX child:
> > > > > 
> > > > > dcp-subsystem {
> > > > >      compatible = "virtio,deviceXX";
> > > > >      iommus = <...>;
> > > > >      interrupts-extended = <&ipcc ...>;
> > > > >      mboxes = <&ipcc ...>;
> > > > >      mbox-names = "dcp-power-tx";
> > > > > };
> > > > > 
> > > > > The parent uses the standard VirtIO-MMIO interrupts
> > > > > property. The child
> > > > > has one DCP-specific interrupt, so interrupt-names is unnecessary and
> > > > > the driver uses interrupt index 0.
> > > > > 
> > > > > Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
> > > > > 
> > > > > Keep a Qualcomm-specific compatible such as:
> > > > > 
> > > > > compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > > 
> > > > > and extend the parent binding to describe iommu-ranges, the additional
> > > > > IPCC interrupt, mailbox, and related DCP resources.
> > > > > 
> > > > > However, this approach duplicates the generic VirtIO-MMIO
> > > > > binding and is
> > > > > only justified if the transport requires Qualcomm-specific handling.
> > > > > Since the DCP transport is handled completely by the standard
> > > > > VirtIO-MMIO driver.
> > > > > 
> > > > > Which one do you prefer?
> > > > > 
> > > > > I will be addressing other comments in v2.
> > > > > 
> > > > > 
> > > > > Thanks
> > > > > 
> > > > > Jayant
> > > > > 
> > > > > 
> > > > I think Option 1 is not suitable because the IPCC power-notify
> > > > sequence is
> > > > required before the first VirtIO-MMIO register access. The standard
> > > > VirtIO-MMIO driver would otherwise probe the DT node directly
> > > > and access the
> > > > registers before Qualcomm-specific initialization is complete.
> > > > 
> > > >    Would the following Qualcomm-specific transport approach be
> > > > acceptable?
> > > > 
> > > >    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It
> > > > initializes
> > > > IPCC and sends the required power notification before creating a
> > > > synthetic
> > > > virtio-mmio platform device.
> > > >    - The unchanged generic VirtIO-MMIO driver probes the
> > > > synthetic child,
> > > > accesses the MMIO registers, creates the VirtIO queues, and
> > > > registers the
> > > > VirtIO device.
> > > >    - The DCP VirtIO driver binds to the resulting VirtIO device
> > > > through its
> > > > VirtIO device/vendor ID table and initializes HFI, firmware
> > > > capabilities,
> > > > and DRM/KMS.
> > > >    - The virtio,deviceXX DT child is discovered by the VirtIO core and
> > > > describes the DCP-specific IOMMU context, DSI hosts, display graph, and
> > > > panels.
> > > Anyway, for the next iteration of the patches please be sure to CC
> > > VirtIO maintainers and virtio-related mailing lists.
> > > 
> > > >    The flow is:
> > > > 
> > > >    qcom,dcp-virtio
> > > >        → IPCC power-up
> > > >        → synthetic virtio-mmio device
> > > >        → generic VirtIO-MMIO driver
> > > >        → virtio,deviceXX DT child
> > > >        → DCP HFI/DRM driver
> > > > 
> > > >    Since the Qualcomm wrapper creates and owns the synthetic
> > > > VirtIO-MMIO
> > > > device, the parent node uses only:
> > > > 
> > > >    compatible = "qcom,dcp-virtio";
> > > > 
> > > >    It should not also advertise "virtio,mmio", because the
> > > > generic driver
> > > > must not probe the parent directly before IPCC initialization.
> > 
> > 
> > Dmitry, what do you think about this. This way, we won't need a custom
> > transport.
> > 
> > Do you see any issue?
> > 
> > 
> > dcp: dcp-power {
> > 
> >         compatible = "qcom,dcp-power";
> > 
> >         #power-domain-cells = <0>;
> > 
> >         #address-cells = <2>;
> > 
> >         #size-cells = <2>;
> > 
> >         ranges;
> > 
> >         mboxes = <&ipcc 13 5>;
> > 
> >         mbox-names = "dcp-power-tx";
> > 
> >         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
> > 
> >         interrupt-names = "dcp-power-rx";
> > 
> >         dcp_virtio: virtio@9be8000 {

And I forgot to mention that this device can't be a child of the
dcp-power. It's a part of the soc@0 {} node.

> > 
> >             compatible = "virtio,mmio";
> > 
> >             reg = <0x0 0x09be8000 0x0 0x1000>;
> > 
> >             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> > 
> >             power-domains = <&dcp>;
> > 
> >             iommus = <&apps_smmu 0x15a3 0x0>;
> > 
> >             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
> > 
> >             dma-coherent;
> > 
> 
> 
> Hi Dmitry,
> 
> Thinking in a directionto move away from custom transport.
> 
> The DT describes the host as compatible = "virtio,mmio". The upstream
> virtio_mmio driver handles MMIO registers, feature negotiation, virtqueues,
> and the GIC interrupt.
> 
> The DCP DRM driver is the VirtIO function driver. It discovers the
> virtio,device34 function node and uses standard VirtIO APIs to set up its
> HFI queues.
> 
> The qcom,dcp-power parent provides the Qualcomm-specific glue: its
> power-domain callback sends the IPCC wake notification before the child’s
> MMIO probe, and its IPCC callback notifies the HFI response queue.

It's a hard lesson, but the glue device should not be split from the
"core" device. We have tried doing that enough times to learn that
lesson. See the recent move of the DWC3 USB controllers.

> 
>  So DCP-specific IPCC handling remains, but the MMIO VirtIO transport itself
> is standard. The registration-order hunk makes the function driver available
> before the power provider creates the virtio-mmio child, allowing it to bind
> as soon as the standard host registers the VirtIO device.

Well... Followign the note about DT device locations, you now have two
separate devices, dcp-power and virtio-mmio, which are bound only by the
power-domain interface (if allowed by VirtIO maintainers at all). Now
what happens if the dcp-power driver gets unbound? Or if the module gets
removed?

> 
> VM will have IPCC access. All VMs have independent IPCC access through its
> own dedicated APPS NS client interfaces since IPCC HW has virtualization
> friendly support. So in our case IPCC can be considered as part of guest
> interface as well.
> 
> 
> Call flow like below:
> 
> SUSPEND - child first, parent last
> 
>   virtio-mmio child
>     virtio_mmio_freeze()
>       → virtio_device_freeze()
>         → dcp_virtio_freeze()
>           → stop HFI
> 
>   dcp-power parent

It can't be a parent.

>     dcp_power_suspend()
>       → enable IPCC IRQ wake
>       → send suspend notification and wait for acknowledgement
>       → set system_suspended on success
> 
>   genpd suspend
>     → mark the domain off
> 
> 
>   RESUME  - genpd phase, then parent, then child
> 
>   genpd resume (no-IRQ phase)
>     → call dcp_power_domain_on() if the domain is off
>       → see system_suspended and return without sending IPCC
> 
>   dcp-power parent
>     dcp_power_resume()
>       → send resume notification and wait for acknowledgement
>       → clear system_suspended
>       → disable IPCC IRQ wake
> 
>   virtio-mmio child
>     virtio_mmio_restore()
>       → restore VirtIO-MMIO state
>       → virtio_device_restore()
>         → dcp_virtio_restore()
>           → recreate HFI queues and restore HFI queue state
> 
> What is your opinion?
> 
> 
> Thanks, Jayant
> 
> 

-- 
With best wishes
Dmitry
