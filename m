Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CB0606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH3JrUUb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T35L2bRZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 748B010E1F2;
	Fri, 18 Dec 2026 07:35:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 937CA10E3E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:35:29 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Qg4S3768018
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:35:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=nDQQFiuFNr28Ox/vNuNNDpLa
 Hne0gAr+nCNsD4baoXQ=; b=DH3JrUUbkswqTnhgONJnXdVDEyqiv2ndvDXjbhf/
 ZilhFtW7VTXk3Ie1ATQfeaRgaF67v6dRjCGjjxslnS+4f0b6DZKzMahogQ8Cp6QJ
 /e7wQl8SK6u0wbIlicafTSHUhrY0UrJP5bkjkX84YfwZlKAJIabNF95lZxPtmdXy
 RnCaZ9Z8qd3zuO5NU4tXBBQ+RetsUvfN28rFy8Ufdy5CFszpi1PZ5UHAcTb9Iw19
 0gaj+cwvNWieXkMe9lY4t16wOoIHsCpS/pGnKFgIivUPoNyhlAo4uWZGeyq9PNHc
 0b+m6zaUhyKv4DeKAAJ/5x46BfzGyaKDZ+EJmTWX+rBbPA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90uk91-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:35:28 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso1475185a91.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797579328; x=1798184128;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
 b=T35L2bRZDl6aeGGYWIGaIpKHAWsbjxAoBTde1cPYktYjOdtmoGA61lEYsnpA8j2Jo6
 32kYwZlczVdpTeY3AfMWySzkWs+vMQvKoLCWRzqDexFC0iLi5IMPc56xCYBeY1PbXmfP
 0+n4esfKaOYvxgahoSypIF1uN5jAgr0MlFAI4EHAsRJLP28YCyJy4bErCwdybOWgrO6F
 Kw04l6wQytgV7OIXVJ4hKHIKdC7pFGe/YGQhVPMwwDYqeNwcVV/96ciL4ZDJiRzAacQh
 z9ig9r1nHQGGDcR8xY01wejyWRmjFZW1PqANRetYiEi7z6SFNYnCC+LL/9HgERLCW2If
 bBlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797579328; x=1798184128;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
 b=hk2tjaadRI+vELpTrk7pHHlscTmv8l8LcdXRP/bIhQHT0yqH1gk9NOwxIw7e88LE7c
 nYpSJD25oQuLD8T/NhlQCzxrO8klKR7DFX7MHeiNTZixbuwqGp0ZospeHJ555SPOJuNo
 d8Z565/d8bRmgJY6iiWGbJtLgFjbej6oSvpLNkszRiNqmlEhi4ak+EIWPc8LPDdD3Ti+
 Iv7NwpIVi1fBoI7uUIS0yIMpblcL5A+lYkb9FumyUvzDOZMtMTtG41o+qA0umj9tylhf
 vVmXlx6t6aPiGUMW6HR/Kc4aKME1d2iL2ZszKmC51N1zKRE+RrcPwzEzW1Vsg2DK7c5T
 2N3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHqWaB8GPhBdJbUIYxTqUKh+fWYTCKgUGMVvFCuBsxbBoL0WV/tOuZZon2JthVXoR5W5ZhKrYVt6WI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGvVxB5EJdxhnLkYrwoTi4HY1g0dZH4YEtyMkzRO/76ov7E65uF
 6SRd7U5eYjXvtHONEB9rlDU5AiUzVfMopD6pU3ldAp6bB1vAujH/QEeArTdYMTNA0YqQHD+E+4N
 apRQHTu383jhQrZhUrow8fE7zr7PcVCQ7mspK2DXMBSSW7H8qdY9gd8Ld0Q7IqHs6X4jICf8=
X-Gm-Gg: AZFdTZcDtQPUY5ZHcolDW6xbxP1zI0Of+YekcckjX7iilZ9hj9H3BWZQ+GQc+SgkaII
 UbLR6SpOTOhVSvScHT47UmRZD41f2n/oeN1IRNP12gul01BP6ITSn/DuHPjiuL01t2L5CAQN49a
 ojKKFX+fHNgQRhmZegEYdRbOoynZP01u37jKF4ouHi+973kilBnuQ2zBOmZAfc2ekJ+FpdqSmZO
 htKGqdsHSArgAqZJ3bZyhNU3NgGqcdGQA/0LfMeWi6D4e2JFzDAH89NxuiyMgqbPNIUD3lXnstj
 hfpc1vov72Cv/kD6L2tF4t59qAgyije57xiSXxqmuHT62hjvygWqUDGIyLK1NlJ2efD74dqZOkl
 0wMotTYWummMNnWkgQEKZ+GtrrDrluNaR80LE+34sSGtjurhWSaNKQ1UlEPA5S3eH41R+TptQ1J
 9kk3mYaWb09Fu5vxoCmA==
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id
 98e67ed59e1d1-3b97013afc6mr3172408a91.16.1797579327960; 
 Thu, 17 Dec 2026 23:35:27 -0800 (PST)
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id
 98e67ed59e1d1-3b97013afc6mr3172377a91.16.1797579327253; 
 Thu, 17 Dec 2026 23:35:27 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm1411794a91.2.2026.12.17.23.35.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:35:26 -0800 (PST)
Date: Fri, 18 Dec 2026 13:05:19 +0530
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Message-ID: <ayTiN7fVtTz/tgYt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
 <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
X-Proofpoint-ORIG-GUID: dUamZjIIz75b1VfSeeQHP-1KsHMYI-F3
X-Proofpoint-GUID: dUamZjIIz75b1VfSeeQHP-1KsHMYI-F3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX/3K8wM+H/GEl
 8j4S7FtV3Q6e+GqY6T/fxHQp+7MT/sUWcygs6AWARdatKJat0u06nvO2GvF7OhycPtmnJlSYOXi
 o7sOrht6u6p7xlXmNBM8howPKn7KOcWSCLrNZPuZ4eLqeeZujpCQRAvmcABIXwbfOZnQZLgu8V5
 D9sZPg7i7h3B15IbajPhR6fScuWeFxWsQJCO+2gmLxm7/mFlGFuWHRzf1yipylo9ly71PQu44oV
 g/1JmsTLJzEZ8NKebEyJUwTTM3AWz6EbHBgh5RuPs8927lfpDBpsI67jFycYsoNJkX+vLcTTnaJ
 ek/DIEbP+bkKzvK4gTNVtEkJ36f0ES9OFKFh1mGYVUnJcGgaR/9MNEtIqdlraFicIDZ+9tmqCxO
 f1cEl/NdxeeYVdMq9C8V6vs9R3we6H2rjISUkEhWM4s610x8lC++UwvZ0Buua4CQh7YM+nqfB1W
 95YJ2Qh2GCV3eTvueKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX4qaZAXT998UQ
 qgc8vCqwUDF67hALiA3dGKT0dqBiLOS2ozpJtUscPhQhwf1d85qSVm8Ehr6zVaxrCigEBBEW6E7
 KCF300A+Et/A7ac56jFuDOgc45kI9zE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24e240 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=0F2k2dSXWzj-clFhrPYA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1011
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180029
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 05:42:04AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> > On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > > The driver uses the presence of iommu-ranges on a context bank node to
> > > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > > not listed is left unused.
> > > > 
> > > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > > validator accepts it on context bank nodes.
> > > > 
> > > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > > binding validation.
> > > > 
> > > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > > ---
> > > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > > 
> > > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > index e945c8ba75e3..f4ca9a767255 100644
> > > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > @@ -73,10 +73,10 @@ properties:
> > > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > > >  
> > > >    "#address-cells":
> > > > -    const: 1
> > > > +    enum: [1, 2]
> > > 
> > > What do the '2' address cells mean here? The context bank nodes are not
> > > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > > matter anything here.
> > > 
> > You're right, they don't mean anything for the context banks; reg is
> > only the context bank ID.
> > 
> > I bumped the cells only because iommu-ranges is currently defined in
> > dt-schema as being encoded with the parent's #address-cells 
> > and #size-cells. The extended window starts at 16 GiB, so it needs two
> > address cells, and a 1/0 parent has no size cell at all.
> > 
> > Would it be acceptable to fix the core instead: change the iommu-ranges
> > definition in dt-schema so that its encoding does not depend on the 
> > parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> > If so, I'll post that to devicetree-spec and link it from the
> > next revision of this series.
> 
> I think that's a better approach rather than writing zeroes just because
> the tool or the code wants them.
> 

I've posted the dt-schema change for iommu-ranges [1]. Could you please 
review it?

[1]https://github.com/devicetree-org/dt-schema/pull/219

> > > >  
> > > >    "#size-cells":
> > > > -    const: 0
> > > > +    enum: [0, 2]
> > > >  
> > > >  patternProperties:
> > > >    "(compute-)?cb@[0-9]*$":
> > > > @@ -98,6 +98,8 @@ patternProperties:
> > > >          minItems: 1
> > > >          maxItems: 10
> > > >  
> > > > +      iommu-ranges: true
> > > > +
> > > >        qcom,nsessions:
> > > >          $ref: /schemas/types.yaml#/definitions/uint32
> > > >          default: 1
> > > > 
> > > > -- 
> > > > 2.34.1
> > > > 
> > > 
> > > -- 
> > > With best wishes
> > > Dmitry
> 
> -- 
> With best wishes
> Dmitry
