Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE6C606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNClisGk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHTO7IXo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58AB310E493;
	Fri, 18 Dec 2026 03:42:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE3F10E6C6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:42:12 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3bPl31483528
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:42:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=EjpPqBwK66amVw+3gspNt9/0
 S/JGdI854u3FZsMFGuo=; b=WNClisGkIH6PuJzW9ua0hZRs5H6UKDuzb4p5uWMQ
 cw9VIlaCnmgO7oTm8ihLJCYEryFBDfaVDDPCagNhJlnamkju4vY0PS+Z6Mgk4rj7
 s5Cx7yDSJMYHieBObkDaeNIW6rRfIZ6rZULqyO2TRdLjlkJNdRHD7Ht3hVOugQbH
 KH997skRUsqkSTzAqc9JMb/jKfFcosDKOZmiIYjDJSfdxuSAE7eXbuxHO2BUfV4Y
 ucK9wxZXg6zOUWFdGPtmUT5PMklhKak2GJTl5cNX7+xBRsaVut87OpTgylUuRkAp
 DHya9RBHQeJk6fIuhkrFoN2EhH/yHAiIQpGHQwLYnCWXng==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9m7j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:42:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b03c45677so312262785a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797565331; x=1798170131;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
 b=JHTO7IXo+yw1/r7sXHNxr+ZusSaYMzzfEhbkHK+qokJpPQShwLqw8SB6/ZDLRdmYsZ
 6LuzfdZTt3mBLYsrcu32/GprkTbShHK2i95HwINYfQtqoANQh6qZiWiunwBxs/amFJpC
 D+VYEnZNUqaBvn4OO9PvPnXv3VT89GVqmzKozJ59ryx94UgQsepnqVNMfzT9ByJPqMcV
 rNmhrV/uS0OrLhVj16BRvox/4dUAiiVSC4RQ+PxJjgNJ8auXe4vOBkEJOhPWfxffuOXk
 E99Xv4+GSIVNgBzWdZkCahsh2rnt2FdUVWuLgvrGv5IwFVcF/5K0Zi1IBiQBo46HOP+T
 SXvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797565331; x=1798170131;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
 b=o2XdD9DyldBT2iOuMd822T4Lqw4LYC2dqEnYYktziUTLvZqfndTCpeb1GjIKcG4k+a
 XW1YbyROzx26yX6jGCgM7eZStjl7wTGHlT0XhfQuf98gBxFbQoj4ts09uGIna47ogCwL
 3IAo50vVEWSAoLn6cDOrOudqFaT+sdr5kTrfUZ58ppxmu5jWxqugqH2eHI6qCQJE8y+e
 tSDiQ9kBDX1jdi54weRASj8gBNb0+2oy71CajHtwOQ329df9YlEv+RGjXdnOZOyBsEdD
 JkQCkO4PQyWVkjEF6fH/TV3X+1IoNWnGf6kZYQtmjZvMoX/0zBkoXZfa79Uf8mGvSJ2r
 knrg==
X-Forwarded-Encrypted: i=1;
 AL+hErF+WRxqI9Hz52wV8GpErjYgAz9F3apVeveH32X+O682Cg8jAXBU3a9AMnO65P05hWBMtsk6qmr5fSc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2+tGG4JhQP07XPhIFBwMcKKXPgLiqR0Dsc2rCiBqZJ6wpMGVL
 X4TI+8RiiTFsnOGDnySetYgC+0iEEb9+N3URNqgVKGrcIOudEs1inxCtojEdBD9GvAsbT1Bx1h1
 g+KsESU11jD7IWWxwBTE/YYT8WCcUjGpCcPWz2FitaIC4yW0iWCUnAlGwRigH+kj/7V+VlW4=
X-Gm-Gg: AZFdTZfZk/NCy+OtO2NA6GyJBOCpMSmuNrJUcnwrnYirWiohAXrnzmlRr4IDVwIZeZO
 KrEo4YyBelNPS96ee/v+5D2qIWr16KSkCIUxT+iEWzI2C7U4s+g6SmhST8OL3YWrk2TlOP9Dc6q
 EW3pIM95dZ50if4F0gJao4DH0+nw8VGpBMicuzIVN9bawv0AU2swSEvfg/J1a7p23kjt2d8QTPe
 50KW92E+WBPdbxhSr1XmVwpqw2w/e35MO2lOM362w4U7JS+7p1Tld2MojUckursdqOgcBDzydk7
 CCgi9H0o1ALIxVq/8SCdip7+1JPWNwxvPliBYvZCRFSKSualMbAdYYt9FwsHeoDIno4DglzCL/w
 RsIP+kaou8uAhCSeV3djtSB4P2ZD/7X46/kfgEzbaHn+iDdxd6YOaQrNrT2mM1VgBoG5QSTXZnu
 9cFFYRR3Zq6t1KSkoDb4W+xUxxyJIybV+hn5/ySmXsmiiDO5dW+zabGMqJeDD8/tzgXcKMX3bd
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94f1346392bmr775546985a.81.1797565330659; 
 Thu, 17 Dec 2026 19:42:10 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94f1346392bmr775542485a.81.1797565330146; 
 Thu, 17 Dec 2026 19:42:10 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5476b6acdsm1888122e87.61.2026.12.17.19.42.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 19:42:07 -0800 (PST)
Date: Fri, 18 Dec 2026 05:42:04 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: misc: qcom, fastrpc: add iommu-ranges
 support for context bank
Message-ID: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ab93 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=poA-x5fWhN7Hkbmk2BIA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfXxTU7gn7OsMZk
 jo95RoXAt90j51GUFF7tQ5PdigEqWMbOYcwaS8SIDObCLii7DkkOPPYgOtGD3JFBLHO4HbbytBt
 QgXbBwzv+hswrWVqvxgWsNOsNyVikd8=
X-Proofpoint-GUID: s_mqTe06u94iljNgFwKL2yDz-RBHRwdK
X-Proofpoint-ORIG-GUID: s_mqTe06u94iljNgFwKL2yDz-RBHRwdK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX/597k5FEZO7L
 Inl32f0FZ5N/TUg8LZdfHWjQTTcp6BqYxEKk8GyL/BezB+TfsOgw/y8kTXYsIOfc4jdJLEFsyvd
 pmfsk5Cn4iovzixOS4EI2x1UoWqEOEZDARCmynPL1s2wwQ7GJ7KqhD6fllw5c4BnugJwETJ1qfQ
 WNvtPs1DN7Xpdj0Radx+geKLe1BdDDjfkRul0SgL+ASG4mCAgRUU0lzjWKawIs44r2/vI5TNr/1
 35kTnef7/LREtM4nu7OA/kEP9kVgTsIAHwnVKi8iFRJiHA3nw/dYgolTY1dNZ1BXi/+yzTJRsz/
 b9nh7NzaBeB50G7bH+OluR2n4OalLekJQ8m0oXQtJEs4r0t52UgbEJNjodILtyJ3/vNAx3OdQk3
 /2g8nYtuZ1fQF5wTxKvcf5HjwDkjpYNTv879cBMq/AGemVTEcHnKQGDvxyhc5bGhZPCR+klsjfX
 0hkA8ZEs2U5ddABcGVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180014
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > The driver uses the presence of iommu-ranges on a context bank node to
> > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > not listed is left unused.
> > > 
> > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > validator accepts it on context bank nodes.
> > > 
> > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > binding validation.
> > > 
> > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > ---
> > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > index e945c8ba75e3..f4ca9a767255 100644
> > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > @@ -73,10 +73,10 @@ properties:
> > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > >  
> > >    "#address-cells":
> > > -    const: 1
> > > +    enum: [1, 2]
> > 
> > What do the '2' address cells mean here? The context bank nodes are not
> > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > matter anything here.
> > 
> You're right, they don't mean anything for the context banks; reg is
> only the context bank ID.
> 
> I bumped the cells only because iommu-ranges is currently defined in
> dt-schema as being encoded with the parent's #address-cells 
> and #size-cells. The extended window starts at 16 GiB, so it needs two
> address cells, and a 1/0 parent has no size cell at all.
> 
> Would it be acceptable to fix the core instead: change the iommu-ranges
> definition in dt-schema so that its encoding does not depend on the 
> parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> If so, I'll post that to devicetree-spec and link it from the
> next revision of this series.

I think that's a better approach rather than writing zeroes just because
the tool or the code wants them.

> > >  
> > >    "#size-cells":
> > > -    const: 0
> > > +    enum: [0, 2]
> > >  
> > >  patternProperties:
> > >    "(compute-)?cb@[0-9]*$":
> > > @@ -98,6 +98,8 @@ patternProperties:
> > >          minItems: 1
> > >          maxItems: 10
> > >  
> > > +      iommu-ranges: true
> > > +
> > >        qcom,nsessions:
> > >          $ref: /schemas/types.yaml#/definitions/uint32
> > >          default: 1
> > > 
> > > -- 
> > > 2.34.1
> > > 
> > 
> > -- 
> > With best wishes
> > Dmitry

-- 
With best wishes
Dmitry
