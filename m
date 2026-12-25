Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bbih0KKB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULgULITP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73F4B10E541;
	Fri, 25 Dec 2026 18:16:34 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBDB510E29E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:16:22 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BPG19v71040607
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=hzmTHR2wxQzqMaXCw+BUlTcL
 Nvhy/2V/vjQ+eLgoAHk=; b=Bbih0KKB16gsXuZqRqmSSKJ7/7ha3TEb9xzuSI3D
 cSY3kQDbdJLaV2Fj7t6XsrbK/sA4InFESmazIVhdKAsn7BRuG2SvyGqXfA2nmps0
 UhngzP5wjWUhnZRnNbd/bR/xkM1rXc6P+kD8Ls3miMnZd3OEmI1DFCHfrfDfToaS
 e+zTZ3SbeFo/xgScO/UxKUjts482udTcmpqKJ4D5VMA1LVhKKAuzuokmMCtyE2om
 u43aA8fBM9pBuDVK/+tndOVUWfiTJTZnaG3CJwAKg2OhjL8t6AmakvphK45ffeeL
 Px/tRaTLIjaZBC6NCCGiWHhkR2Pwo0isEtAqaziIPu/Kig==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278bt32-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:16:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95275a70b81so721805785a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798222581; x=1798827381;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
 b=ULgULITP21uBTfhEndwpe/XKEFcLgRlXaXRElyZT3W+O6yJyxZ5iFJ2+m+QK5tc/zX
 JiU5yAXxirzug1rYat+2IB2VPcs2h2FoeQ0fiflx/MLpSvBJXSR3XxJTXJ3xBlFVP2Ug
 BVswZRLah0+zzub8fF/8VZiMz9irant8S4zOeJOGTASctH1jHIRLyJhkyznUM8yOJMHi
 XVnaLTCCGy4wtTYFJJYsymJr6c2ERjFnUrM7TbUGjqTcr8W4xGqIQD9OyJPe3ypODTDj
 9v7A+s0vy+DOqLFPrdBSajcDOAhvg2bi04k/ybDdRGAWvoC0Y9hCdXk3KSSjfeJPrvTr
 Qelw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798222581; x=1798827381;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
 b=AU18s+YLEw+bqbNKCdqv6yw9x+BVwYI+evY1t0GjJ7/AeSQGpzqD/TQPURUoH22Yfq
 UeH5lM42qj1j8STO2D8PyJKsGdYQcJHrY9AYNY4zpXmILBLL0cCTNs0ycadcKX/VSpP8
 Bq1ZQfBqz+2XeqGyXHlO4/+mOPPoTGm/rYPXhTsMogNhDlNxVOaKZfrbtx3azjh5ChU+
 0UjcRKBvWv4VTcj7qxbrjrTpWzwFwu8zOvsJYtfRluw+lq+fKOnlRkULg4rn+1uB0wOA
 WraF9FCMrmtwRQq2x032tEbnis1gA9MqmV9eMf1uy+OeBBY1IR/LQBYnXd6T52mVwM7I
 s7pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFuFHpxkRHGJ4VT2Ruwker4D1fvrDwlgCZMnrsfDw+e/g2CI4QIjLPUAhIy06OUpEnPuqV1Ho0o5Hg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGFcIkdpFS3tKg/dZ0pNNWgE5EIU+warbfMS4lJ+hasz6F8kAlJ
 C5lYsbIXjiuaDrdJePkoED1Qw145TAubvKyf7f7cdbMI5Ym4vDNo7UBS7iMxlul6mt1gfqf+UUo
 w51OX298Nor7Z3OLhFhUYPmWu/khaZ6LTfYcBCl7eGwcPMILamQwL0HdEGx2QhJfbSu8Rz0k=
X-Gm-Gg: AZFdTZfQfL0di+LZvFEg+MBog8mHe4vpBIhgolIj+oiIGf4FsJdqIO/qWlfM/QhyFaw
 tv5WfRUWrRXiB7EpBqdDKJmoqe7+uWsDCEmITPKlnv52BJ2VuMNyrjB8AyIAVzXWkqQnGv8L4+X
 YLy5h1nUrOZO/Pr1K5D+j28mru1zf5yjzN4aMqYabPmMghMOxOvVFY55ryEyy7PGcTQmN33mdn5
 Ol1u/9Ti4dBE4mGnu1eU17vkadE1Xg+CXmtzba/fFRiTkX+yW60/9uljccwj9N5qO0hIUyt3hAF
 YIrFLMijWWYV+dKwSGfij52rI0CcEs+7MO5C336XX7XM/Nld5Yd2ugxa6Qf8ea3ddBKRd3lbesQ
 /3swzXCgBosWCURXDXNNLk9QZt+xvLu1guYIZseuaoPgJySxCz5RoNVeoTXJQFRqn96vv0pmu1Z
 O6ICtKyYXiL89zpbBW+9QL+jyEildC4lLSRo/ATeT/UKggtqxsOUePa1v8r6j9G1zCjA6JAsu5
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id
 af79cd13be357-955a1c827a3mr2438155285a.17.1798222580664; 
 Fri, 25 Dec 2026 10:16:20 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id
 af79cd13be357-955a1c827a3mr2438151285a.17.1798222580166; 
 Fri, 25 Dec 2026 10:16:20 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5dc5e5a8fsm514062e87.44.2026.12.25.10.16.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 10:16:17 -0800 (PST)
Date: Fri, 25 Dec 2026 20:16:14 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org
Subject: Re: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
Message-ID: <rstvjfpwiwgphw2clnbpjonwywaq4ngvr5jmntophrnx7vs26n@j6lqw6726lli>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
 <20261225-hallowed-coua-of-force-cda7f3@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225-hallowed-coua-of-force-cda7f3@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXwJpqYxo3y3ih
 d9nTUY7LkdkG/KwaDwuuZSbpodWJaNR6lmxfmpVv+IxG5RU79arIfd9p1FtJr4jtGjyRg+hy1b5
 tVXjRCLPXHA6GOgfc1DKEFrFi5vCR+HKNHdSDBDOdiqvBB2DesJWsIWbGnBLifcKPDijsDFpXA0
 +lMPeVfFRxxMwLInhJhUhxyF7klE+0c9OSnEs6+bYqXoh7wTwFMfsGtmqMTop5g1waOqIfhAMQy
 MX1BWgUrZTsuT7TVrKuZcNn+wZUMcN7i0ytHdY2fJ3nXRQoNZsoJEF5Zyb6vSXS1VYbygdy6RVV
 wF7Z2TfUl9Q6xAvFHQebd6/NKg1rJ0mTTBFObp00JR+RrV0RkpvGbkaYBYX3wy1tQxpm73KJVI1
 quHJQ+hkdpgJhCtsu5sktfhM03mwxwXbSLVvFGU7idKIixqTZpVdlkNZO3d5/KKt3pvGoGEiNQY
 C7hKDdLhQ3t7do2AtNQ==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2eb2f5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=vD8wKVZ4aQ6iBWjwtCkA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXxtNzdrcj58O/
 Bct/P5CzWnOEI8ej30PjGacBZc19aPSjDRwC4OiALZ9vTZfTVfHrIGtiVxrglIdVhSIt2VzlIik
 Jonc+0RlmKnj4ksUnLCGL8NTOQHUh8o=
X-Proofpoint-ORIG-GUID: iK-6Xyy5Wp_habdBpV6OYE75fDDswCRI
X-Proofpoint-GUID: iK-6Xyy5Wp_habdBpV6OYE75fDDswCRI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 06:47:12PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 01:11:42AM +0200, Dmitry Baryshkov wrote:
> > Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
> > have a CPR controller for the GPU, which the binding cannot describe:
> > it has a single register region and its own clocks and fuse layout.
> > 
> 
> There is some Sashiko feedback...
> 
> > - MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
> >   bus clocks. They fuse the speed bin, the fusing revision, four
> >   initial voltages, the initial aging sensor difference and closed-loop
> >   offsets for the SVS and Turbo fuse corners.
> > - MSM8998 uses a CPR4 controller with a single clock. It has no speed
> >   bin, but fuses a limitation, a force-highest-corner flag and
> >   closed-loop offsets for every fuse corner.
> > - On SDM630 and SDM660 the GPU has no rail of its own and runs from
> >   VDD_CX through a head switch. The controller is described with CX as
> >   its power domain and no vdd supply, plus the TCSR holding the GFX
> >   memory accelerator selector. It fuses six fuse corners, offsets for
> >   the top three, and per-corner LDO enable and LDO closed-loop enable
> >   bits, since the vendor kernel closes the loop only while the GPU runs
> >   from its LDO. The SDM660 controller is the SDM630 one.
> > 
> > The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
> > voltage and run the closed loop, so they require the vdd supply and
> > the interrupt, as well as the memory accelerator selector.
> > 
> > Each GFX controller provides a single power domain, so it takes no
> > power domain specifier.
> > 
> > The TCSR holding the GFX memory accelerator selector is referenced
> > as acc-syscon, as in qcom,cpr.yaml.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
> >  1 file changed, 164 insertions(+), 7 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > index cc26bddd0b01..0c5462898a12 100644
> > --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > @@ -19,12 +19,21 @@ maintainers:
> >  
> >  properties:
> >    compatible:
> > -    enum:
> > -      - qcom,msm8998-cprh
> > -      - qcom,sdm630-cprh
> > -      - qcom,sdm660-cprh
> > +    oneOf:
> > +      - enum:
> > +          - qcom,msm8996-cpr3-gfx
> > +          - qcom,msm8996pro-cpr3-gfx
> > +          - qcom,msm8998-cpr4-gfx
> > +          - qcom,sdm630-cpr4-gfx
> > +          - qcom,msm8998-cprh
> > +          - qcom,sdm630-cprh
> > +          - qcom,sdm660-cprh
> > +      - items:
> > +          - const: qcom,sdm660-cpr4-gfx
> > +          - const: qcom,sdm630-cpr4-gfx
> >  
> >    reg:
> > +    minItems: 1
> >      items:
> >        - description: Register space of the CPR controller0
> >        - description: Register space of the CPR controller1
> > @@ -33,14 +42,22 @@ properties:
> >      maxItems: 1
> >  
> >    clocks:
> > -    items:
> > -      - description: CPR reference clock
> > +    minItems: 1
> > +    maxItems: 3
> > +
> > +  clock-names:
> > +    minItems: 1
> > +    maxItems: 3
> >  
> >    vdd-supply:
> >      description: Autonomous Phase Control (APC) or other power supply
> >  
> >    '#power-domain-cells':
> > -    const: 1
> 
> Are you changing other in-flight patch? Feels like that and instead this
> should be rather combined/squashed.

There are several different generations of the CPR hardware. To simplify
reviews they are split into separate patches. I think, having separate
CPR4 patches on the ML it would make sense if I'd then also split this
70-patch beast into smaller series, handling each of the generations
separately.

> 
> > +    enum: [0, 1]
> > +
> > +  acc-syscon:
> 
> This must have qcom, vendor prefix.

Ack.

> 
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: phandle to syscon for writing ACC settings
> >  
> >    nvmem-cells:
> >      description: Cells containing the fuse corners and revision data
> > +        power-domains:
> > +          description: VDD_CX, which supplies the GPU through a head switch
> > +        nvmem-cell-names:
> > +          items:
> > +            - const: cpr_fuse_revision
> > +            - const: cpr_ldo_closed_loop_enable
> > +            - const: cpr_init_voltage1
> > +            - const: cpr_init_voltage2
> > +            - const: cpr_init_voltage3
> > +            - const: cpr_init_voltage4
> > +            - const: cpr_init_voltage5
> > +            - const: cpr_init_voltage6
> > +            - const: cpr_offset_voltage4
> > +            - const: cpr_offset_voltage5
> > +            - const: cpr_offset_voltage6
> > +            - const: cpr_ldo_enable1
> > +            - const: cpr_ldo_enable2
> > +            - const: cpr_ldo_enable3
> > +            - const: cpr_ldo_enable4
> > +            - const: cpr_ldo_enable5
> > +            - const: cpr_ldo_enable6
> 
> nvmem cells?

Yes CPR reads calibration data from the NVMEM.

-- 
With best wishes
Dmitry
