Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D1A606B1C8
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRH+ZljX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDAP7QNZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2241E11284E;
	Thu,  3 Dec 2026 12:12:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7013611284E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:12:29 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGCBB1683734
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 12:12:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=; b=JRH+ZljXZhZubec/
 OEnPslT2fmiP1gx7hAU//qRigB1YP7uRhcSszRR5JBEqtwBKvTMCmZy+B+LmYf53
 /kEFVBzptfsQxpv2t2Lri5cChWIeduwT6AGGUzbpV0PlXac1DkPgMzCTn/h4Z4j/
 3GJOgkScOcUjKwq1FSCoFIY948nIyg6VBitsuVdgQOuwdEAgFj/eorEIGSu0rGDl
 i1XRUc6Fu9QqrrQVaVqzs1vp8v6MZu4NhOFHBWMt/Dus7yirVA+pjQuILHRQ9tq4
 MN5n8SDCx+pzYayco2U1xqlh6uIaKGhcQNhatNHYfPtE8UMZyLx94Fur41a07Lpv
 GSgqmQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durget-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 12:12:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949b0d322fcso788129885a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 04:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796299948; x=1796904748;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=;
 b=DDAP7QNZV+5YMlbrGl80u+9k1G48j6IPp5ji6TUpQ1Tu2kE8vgZ+PAlXqxKnJw37Hi
 bMeHXlexRD31jnhi3Y1BajcEoEO3qfMmhEokqSJL+Mng7xImhE4pnEhjolLRg4G5FAQY
 wrPaZrM+ZcXdJM5aQatS6MjxcXPXCVRPfgsHens7JAt4Q+3yMVIoDiHCZR4YpP4uNGs2
 Ps5OtjLuK5qVlGN15U+Tb75EtlrtZEqrf6b6HCajx1XluiovPULK+zM7V8zrjLvWXEyo
 D+2vaJcWo3AlZ4WyvW8jjoCEpbQnh9p5PGihBroef5oSlkWFdkOCsfYjobr+Qgkt+Br9
 7T8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796299948; x=1796904748;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=;
 b=KY+UlIar+yqMXbyskqNrPNK26d0gGVB2h2SuoiyZFNbikWGMdxVIZWOy9aw9NqjW2X
 dSrkKS0mVbqacG/x7qg0LGfUxEE/gcm8RLr2gPf7eP+jzb/u//Hduzomzbm7ayXfJgGJ
 t6QCE22ceRIdYF0sY/FFIRQeECJjyBJiAIqRpEie7MuvSKmDZinT+juLSvpvAk23z6JE
 b691mteYXE3K8st/qxOl+jkIUUuUPmgo+baLR1PxD0u8LfiPRvtJnftg/pqlR/NQg5W8
 pd0B6JnmJb921vb+oJujOu+0hRBrcaTp2Hyf9rW1klQcY7DG7XyxzeIMfsghfUlM4xRS
 mLxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3Ok/edb70PLzciBVvSmBB2cXrn+6Vz6FcoC/UyOl40GafETpNhVy+8KIoeCtr+lgeJz58fWthba4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ZB/lR8w+Y7Ump7HuL8m9IcRg13hQqZOvm++w5kZYvShJLWtGA
 012NsWdVGc18zs5bARnDzK0iXno/c+RN+/pj+/g9QU4yIUpohr56LBNxBHZ/o44dRDeKI6dqQLR
 836zVJKT+Ir0LxJZc9VQ1ujKEK4lq07yDjyTsk90u2R+AF6KDOjBwhcNaTRTU8FE2Y3rnu1g=
X-Gm-Gg: AZFdTZdYrI77S21XVX7jb9+vclOQIeiv9BuB6zDqi4W7aXejWYzCGGuANaQe33gzTQZ
 enUMqF5JTn/xOAvHIevlsRGiNUUj4IF34g3gMVQ4r/YsB12WffykBj1h8UXpyhxVvo76v9dLIMB
 GyNdyoN4rt8hjRHrYcC3s8s5UaJdjrDGFkhUGFAzDAgRXZxcJMm3Cjre+glkHjH8L5p1fY0+olm
 lH4YMWfncnvfwVdzMJBGBh23Hp9I73TsyzDHAX65o8l5M/KFk+HRdnJBOyLUm4ixWnzl+uHYKRe
 Yqfq+AeS+NFX5FHY59CME/U264a8J0HiMufcLJQ58tHumknzz5NACVhM+PtIUJOc22aLVBwV5Y+
 lMovz9SEuvqJcZ5+XJR8JAmc6BIEcGeCPz5zuEOSwThyjw/y0pIG+IPjdTn/AcSN5xDh6l0Imvo
 S/4dHn/rhNVCA7dag2oljVpPJWWvdD57T8up/ltmjJA1c78TjNg2qdkodBKQcT
X-Received: by 2002:a05:620a:4724:b0:949:5e26:e92d with SMTP id
 af79cd13be357-949ba99cc02mr8158074185a.31.1796299947454; 
 Thu, 03 Dec 2026 04:12:27 -0800 (PST)
X-Received: by 2002:a05:620a:4724:b0:949:5e26:e92d with SMTP id
 af79cd13be357-949ba99cc02mr8158068585a.31.1796299946828; 
 Thu, 03 Dec 2026 04:12:26 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3aff5f8bad8sm3052821fa.17.2026.12.03.04.12.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:12:25 -0800 (PST)
Date: Thu, 3 Dec 2026 14:12:23 +0200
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
Message-ID: <mmzytjcpyolboo6v2dabc5r7vltjfgembrtmqddkljzp3swhew@u25mfq43kl4v>
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
 <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
X-Proofpoint-GUID: 03rNOLvHpw_PHOOTlPUi8XlaRNAmcITe
X-Proofpoint-ORIG-GUID: 03rNOLvHpw_PHOOTlPUi8XlaRNAmcITe
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b115cac cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=RmnNvJUBqN6jCtmBlFoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX64vLEWwmnGP7
 w+0ujX0s8siBiJnMvg2wg8e/bMYu2LcKefo+RqQVE+5FpbbPIXJchinHuTZM7jo2cT5jVK3v+by
 O1IFfMjzgomK09UqAQaRRpPXOpqI9GsON9MO4jGXrOX1YcvcutR+Displ/jW1YQpTwER8kEM6dG
 PhGAzPbXfnlPo1LoDlgJW5XyabCCFneusYJjxi1hiYzDCTxpkhUF+zOOqe3VcMnSHOu6IRg6lAN
 4sUXZNNtBj8nRVjpdq3M7Jga54hbP21enP28TI7yE6hyw+DpGhR83R3tHyWHlDSBcrJDuim/NKO
 YIWmJTUagSSD26+ZpUn86oCWI50WTsI7C0arWLMcYh5SKsujVz8SpOFlMAXyJ1Th58J5LUcoOQy
 +f/FQFpjPTniC3PY8iaR8Qv18aO3lcgH4+DMgwBESfWHUuyQvKr9GhpKzb/LdbAr5yLiFb9MzCV
 /IiM6hTzK2eaFF7DM6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXybQ7UwFKwNz1
 MdMmtm3It8smv5JvHt0eDmTndsHsILdprthVgPwz73Pzkg8OxWfeCqyHcbJCJ1CFzrpzoWFak6u
 NVN3b0cPCNeQOWSfkH9vDzj9z2nX6iA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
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

On Wed, Dec 02, 2026 at 03:04:25PM +0530, Jayant Shekhar wrote:
> 
> On 22-10-2026 18:25, Dmitry Baryshkov wrote:
> > On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
> > > On 21-10-2026 14:15, Jayant Shekhar wrote:
> > > > On 15-10-2026 17:47, Dmitry Baryshkov wrote:
> > > > > On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
> > > > > > DCP platforms place the display pipeline under firmware control,
> > > > > > so Linux
> > > > > > cannot discover display resources through direct register
> > > > > > access. The DRM
> > > > > > driver therefore needs device-tree descriptions of the firmware
> > > > > > transport,
> > > > > > display topology, IOMMU contexts, and panel connections.
> > > > > > 
> > > > > > Add bindings for the Qualcomm DCP VirtIO display function,
> > > > > > including the
> > > > > > INTF graph and DSI host outputs. Document the framebuffer IOMMU
> > > > > > context,
> > > > > > IPCC power-notify mailbox and interrupts, firmware display
> > > > > > topology, and
> > > > > > firmware-visible IOVA window supplied by the parent VirtIO-MMIO
> > > > > > transport.
> > > > > > 
> > > > > > Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > Assisted-by: LLM
> > > > > > ---
> > > > > >    .../bindings/display/msm/qcom,dcp-dsi.yaml         |  75
> > > > > > +++++++++++++
> > > > > >    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
> > > > > > +++++++++++++++++++
> > > > > >    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
> > > > > > +++++++++++++++++++++
> > > > > >    3 files changed, 307 insertions(+)
> > > > > > 
> > > > > > diff --git
> > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > new file mode 100644
> > > > > > index 000000000000..f7178c66c09e
> > > > > > --- /dev/null
> > > > > > +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > @@ -0,0 +1,75 @@
> > > > > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > > > > +%YAML 1.2
> > > > > > +---
> > > > > > +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
> > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > +
> > > > > > +title: Qualcomm DCP DSI host
> > > > > > +
> > > > > > +maintainers:
> > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > +
> > > > > > +description: |
> > > > > > +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
> > > > > > +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
> > > > > > +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
> > > > > > +  platform. The DSI host and its connection to a panel are described
> > > > > > +  using the standard DSI controller and OF graph properties.
> > > > > > +
> > > > > > +allOf:
> > > > > > +  - $ref: /schemas/display/dsi-controller.yaml#
> > > > > > +
> > > > > > +properties:
> > > > > > +  reg:
> > > > > > +    maxItems: 1
> > > > > > +    description: Index of this DSI host among its siblings.
> > > > > > +
> > > > > > +  status: true
> > > > > > +
> > > > > > +  ports:
> > > > > > +    $ref: /schemas/graph.yaml#/properties/ports
> > > > > > +    description: |
> > > > > > +      port@0: Input from the DCP virtio device's DPU INTF output port.
> > > > > > +      port@1: Output to the attached panel.
> > > > > > +    properties:
> > > > > > +      port@0:
> > > > > > +        $ref: /schemas/graph.yaml#/properties/port
> > > > > > +      port@1:
> > > > > > +        $ref: /schemas/graph.yaml#/$defs/port-base
> > > > > > +        unevaluatedProperties: false
> > > > > > +        properties:
> > > > > > +          endpoint:
> > > > > > +            $ref: /schemas/media/video-interfaces.yaml#
> > > > > > +            unevaluatedProperties: false
> > > > > Why do we need OF graph here? Would it be enough to link one of the
> > > > > ports of the root node with the panel's input?
> > > > > 
> > > > > > +
> > > > > > +required:
> > > > > > +  - reg
> > > > > > +  - ports
> > > > > > +
> > > > > > +unevaluatedProperties: false
> > > > > > +
> > > > > > +examples:
> > > > > > +  - |
> > > > > > +    dcp-subsystem {
> > > > > > +        #address-cells = <1>;
> > > > > > +        #size-cells = <0>;
> > > > > > +
> > > > > > +        dsi@0 {
> > > > > > +            reg = <0>;
> > > > > > +            #address-cells = <1>;
> > > > > > +            #size-cells = <0>;
> > > > > > +
> > > > > > +            ports {
> > > > > > +                #address-cells = <1>;
> > > > > > +                #size-cells = <0>;
> > > > > > +
> > > > > > +                port@0 {
> > > > > > +                    reg = <0>;
> > > > > > +                    dcp_dsi0_in: endpoint {
> > > > > > +                        remote-endpoint = <&dcp_intf1_out>;
> > > > > > +                    };
> > > > > > +                };
> > > > > > +
> > > > > > +            };
> > > > > > +        };
> > > > > > +    };
> > > > > > diff --git
> > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > new file mode 100644
> > > > > > index 000000000000..018694310dfb
> > > > > > --- /dev/null
> > > > > > +++
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > @@ -0,0 +1,113 @@
> > > > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > > > +%YAML 1.2
> > > > > > +---
> > > > > > +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
> > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > +
> > > > > > +title: Qualcomm DCP VirtIO host
> > > > > > +
> > > > > > +maintainers:
> > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > +
> > > > > > +description: |
> > > > > > +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
> > > > > > transport and
> > > > > > +  the host-side IPCC channel used to wake the DCP firmware.
> > > > > > +
> > > > > > +properties:
> > > > > > +  compatible:
> > > > > > +    contains:
> > > > > > +      const: qcom,dcp-virtio
> > > > > > +
> > > > > > +  reg:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  iommus:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  iommu-ranges:
> > > > > > +    $ref: /schemas/types.yaml#/definitions/uint32-array
> > > > > > +
> > > > > > +  interrupts-extended:
> > > > > > +    minItems: 2
> > > > > > +
> > > > > > +  interrupt-names:
> > > > > > +    items:
> > > > > > +      - const: virtio
> > > > > > +      - const: dcp_power_notify_irq
> > > > > > +
> > > > > > +  dma-coherent: true
> > > > > > +
> > > > > > +  mboxes:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  mbox-names:
> > > > > > +    const: dcp-power-tx
> > > > > > +
> > > > > > +  dcp-subsystem:
> > > > > > +    $ref: qcom,dcp.yaml#
> > > > > > +
> > > > > > +required:
> > > > > > +  - compatible
> > > > > > +  - reg
> > > > > > +  - interrupts-extended
> > > > > > +  - interrupt-names
> > > > > > +  - iommus
> > > > > > +  - dcp-subsystem
> > > > > > +
> > > > > > +additionalProperties: false
> > > > > > +
> > > > > > +examples:
> > > > > > +  - |
> > > > > > +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> > > > > > +    #include <dt-bindings/mailbox/qcom-ipcc.h>
> > > > > > +
> > > > > > +    virtio@9be8000 {
> > > > > > +        compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > > Is it really compatible with virtio,mmio? Can it be handled completely
> > > > > by virtio,mmio?
> > > > 
> > > > There are two possible approaches:
> > > > 
> > > > Option 1 — Use the standard VirtIO-MMIO parent (preferred)
> > > > 
> > > > Keep the parent as:
> > > > 
> > > > compatible = "virtio,mmio";
> > > > reg = <...>;
> > > > interrupts = <...>;
> > > > iommus = <...>;
> > > > iommu-ranges = <...>;
> > > > dma-coherent;
> > > > 
> > > > The generic virtio/mmio.yaml binding would be extended only to document
> > > > the generic iommu-ranges property.
> > > > 
> > > > The DCP-specific resources would be placed on the virtio,deviceXX child:
> > > > 
> > > > dcp-subsystem {
> > > >      compatible = "virtio,deviceXX";
> > > >      iommus = <...>;
> > > >      interrupts-extended = <&ipcc ...>;
> > > >      mboxes = <&ipcc ...>;
> > > >      mbox-names = "dcp-power-tx";
> > > > };
> > > > 
> > > > The parent uses the standard VirtIO-MMIO interrupts property. The child
> > > > has one DCP-specific interrupt, so interrupt-names is unnecessary and
> > > > the driver uses interrupt index 0.
> > > > 
> > > > Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
> > > > 
> > > > Keep a Qualcomm-specific compatible such as:
> > > > 
> > > > compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > 
> > > > and extend the parent binding to describe iommu-ranges, the additional
> > > > IPCC interrupt, mailbox, and related DCP resources.
> > > > 
> > > > However, this approach duplicates the generic VirtIO-MMIO binding and is
> > > > only justified if the transport requires Qualcomm-specific handling.
> > > > Since the DCP transport is handled completely by the standard
> > > > VirtIO-MMIO driver.
> > > > 
> > > > Which one do you prefer?
> > > > 
> > > > I will be addressing other comments in v2.
> > > > 
> > > > 
> > > > Thanks
> > > > 
> > > > Jayant
> > > > 
> > > > 
> > > I think Option 1 is not suitable because the IPCC power-notify sequence is
> > > required before the first VirtIO-MMIO register access. The standard
> > > VirtIO-MMIO driver would otherwise probe the DT node directly and access the
> > > registers before Qualcomm-specific initialization is complete.
> > > 
> > >    Would the following Qualcomm-specific transport approach be acceptable?
> > > 
> > >    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It initializes
> > > IPCC and sends the required power notification before creating a synthetic
> > > virtio-mmio platform device.
> > >    - The unchanged generic VirtIO-MMIO driver probes the synthetic child,
> > > accesses the MMIO registers, creates the VirtIO queues, and registers the
> > > VirtIO device.
> > >    - The DCP VirtIO driver binds to the resulting VirtIO device through its
> > > VirtIO device/vendor ID table and initializes HFI, firmware capabilities,
> > > and DRM/KMS.
> > >    - The virtio,deviceXX DT child is discovered by the VirtIO core and
> > > describes the DCP-specific IOMMU context, DSI hosts, display graph, and
> > > panels.
> > Anyway, for the next iteration of the patches please be sure to CC
> > VirtIO maintainers and virtio-related mailing lists.
> > 
> > >    The flow is:
> > > 
> > >    qcom,dcp-virtio
> > >        → IPCC power-up
> > >        → synthetic virtio-mmio device
> > >        → generic VirtIO-MMIO driver
> > >        → virtio,deviceXX DT child
> > >        → DCP HFI/DRM driver
> > > 
> > >    Since the Qualcomm wrapper creates and owns the synthetic VirtIO-MMIO
> > > device, the parent node uses only:
> > > 
> > >    compatible = "qcom,dcp-virtio";
> > > 
> > >    It should not also advertise "virtio,mmio", because the generic driver
> > > must not probe the parent directly before IPCC initialization.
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

You haven't validated this against the schema, have you? You are
changing the virtio-mmio, so you'd need to get blessing for that anyway
from the virtio maintainers.

> 
>             iommus = <&apps_smmu 0x15a3 0x0>;
> 
>             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
> 
>             dma-coherent;
> 

-- 
With best wishes
Dmitry
