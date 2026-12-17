Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FA9606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZULSU3c2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F19410EE58;
	Thu, 17 Dec 2026 11:01:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4703F112F2E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:00:56 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHAooTl3381401
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:00:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=PvfCCKVkI25sjkHNG5LNdHrM
 P+5Ozgd515yd9ComIGE=; b=l7M5piP9rywxR64I0e6Vx3xe7toynKP3G1xvHnVa
 yQQuAL8MP0ywSH4JzUA66B1wSxFtasEbkoeBe6Azy8T4XGZKp5nQqiCdH86o1PWi
 ZpKOLa/9BdI0fiWEt6R7ULuGXEGwdmXclexQWb1ftOdsk+qEswWEP0uy8djTiDD+
 WjOkXH+2BQXZx+qZzxkNJKOjWX6SVX8TcCheOb+rWBBvJyCCcjObTTuqOS85IjRR
 Yf/NLL1G7bSBw0ncsIw//SDVhyH2C54RM8ZJdk4qphZHPsVX2kL+K0fn14vzEjox
 PeBSBrEE20T2DCC37jiYDb3MCkDbF6OHhyN4qZStH0sB7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghs4k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:00:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so865457a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797505254; x=1798110054;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
 b=ZULSU3c2+HRJyLkmSF9mVi12j0HIgugy+vV3dc8FzkfxeIX7KxcIPiLS2vLdt1zUxM
 V4C6qAXT62u9WbZ8L1uVecQFbDqcmQcfPW7woAPz82s0Fa8ME6QPr4LKnEsXhzoIthzt
 C5WR+g9oEQpP/uqoSQQJSCAavcuS701zzWAKh+SDBeJxSSOsPIB1t2qsprN+4rngz4ft
 t6LSWYBgOQ/m50tI/UTvbH1cLadhR0u2oRVK4HkGJY/Z6HYUacjqNHovjCTKQaiD+4ws
 +/noB8PQyDTgwf7JT4ZIQAHHYMep/VeHxxvFcrc8tsYEAyIqB2Hhq5pT2RB5A3rOnY+k
 zDQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505254; x=1798110054;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
 b=nGPEp0sS//Ia2W+QbkLBCXQbRjJfdD1lxG7AK8iljwtAQ42rTL6IoL9rZx/ejSgsY7
 doSJzhXu23hT6NmRPmSWntc1htTw0r9lmh4AFrgYcYOXSWXNZ+UAGihhr53tYC/9QUOd
 6dvlkLWLV/0L2IMWrsV+2+sWzezGrnon3L8cgMljUCGoJlBkZkBUvxza+/yxbLRS9LqA
 qOV5l4RmUshM2gCMWbZgShLouIAjeOiuq4vz7RJmcKOdkoeZ/qxIGKBjH8WjFTxFc9Tv
 /2WQnxkAQ8DjfaEtFEFa4FG8VcET0VkumlnqeG389Uk6DXFvAucVSUBl7IY8/yy/WfPw
 7iyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFG5fKSy/GEiQCh9indfB2PdwuPfQvCM6dOnn1mKFer3m0FpXctXd84R/YT9NUXOISqBg+pXaEx+tw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQOiWomz/Kc7Ir81ofxqCrE7yJDudrRh9po8yVifeyyCIsjDiG
 /drb3/J+eE7hJkqcTslIsClaL48QStW46gEMYL0fG2wy1nKXv6FRwJTkBmI1bGeqPba++5SexdE
 Y5OPEvoW3TWRham7Zx47y/ynuynhxCbx4LPVS6AAMbLgey5D/CkQv5WQt8Oo+yr1TmU/VwS4=
X-Gm-Gg: AZFdTZfpff5zhgMevobFiMiYRz5SWcxF1+ozdFPNqjiHGhNyfqZjMnQnyV/tv/69Eyg
 IGX3jn7M1C6Z0kXOPBrrbUekt0U0AdIwF8OQJvm6VqrDhILUyHdx9XYTktZiTIs0MDP5H2d4ne1
 NFeG4JGrBFAtZ919BDOH06a1j5BaIGviD0KWjadY1ffQrZLDjcfcAz5GN9A5rjgAiLt+Y5ukM7c
 hZxcno+yug6rf+C46SHZ58xQj7cnitjzaUBbrQL+eufq3t8qkMNBAbAD2yWxwD49CfeOZRlg4xk
 cEiuMi+g1hDF8yU2rcCd5sD9vSmS2B661EfoTT9wtPz67XaCR+0rjW0oBPpF027i6Ubw8y2P45N
 eko0FZqigFwuxrAK/Is8ZPzvLRrMsf5yABcY1j4yifn34ebzKegneEr6ExbGWvP+q0qx7FUA8e4
 3/IaNPPLTKdB+aqcAytw==
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id
 98e67ed59e1d1-3b96ff91bbamr1161402a91.35.1797505253563; 
 Thu, 17 Dec 2026 03:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id
 98e67ed59e1d1-3b96ff91bbamr1161370a91.35.1797505252941; 
 Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531d3d9sm15464055a91.17.2026.12.17.03.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:44 +0530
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
Message-ID: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
X-Proofpoint-GUID: 1bw8VGrEZ5tY69gw_R_5gVFpTAZRYPhP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwaP6r0Ygw9xP
 5Ir5JxFuAQr586Tc0nNSC7jQJsl/nmsoMl2/NNoe6kF45n+NmUVk3EBqtaLb9o+Pcmf6u1iJAYw
 Or+Ix0lRZ3mz34gCZek3ZPP4kAANPHcvN+OFQ2opHie7fhVJasl5qwg7YpDbVWRfNgu0Ek2p/0/
 uIwtnbUjC2finznUhZFoDU54uuTsoboSa95p/xcHKT5UURv07zQ8+CX+crj25aCUcdZMT0oA/nx
 xbA6mAV1pE7nKf9QXSgyju81Tqoy/ZtBDG7A+F2Zn383XZfM5wXP9DnOjwy+LrowbkbTrwh0hqT
 R/xoEUyG4Mn1mwRpA9Kph4vbmggOiMWfEgoKPrOVHGJjBUc3BKobkbXFr6dUIounOl3QWLKzPeU
 fTQVfCgjkAKAAl6vXaR+GlzP0JiC6MoQTaWVhhfQTxqfqnzlc3awdOZA0x9587poNDTZ/1GB7Wq
 R+BGK5E0S1hu4MDTVDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6XWWKiXOzyfC
 lebm17rQ8+kZO+v93tWIBHKp4RPaCQ2Brc9Pbs2pghSM/SPn7ZT1M0PgZbLAVN2nlkhvn7ZEF0f
 3F0+ya0WxHexFNCTkK3kjGPNICeDQ3g=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23c0e6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=CoI22NZCbBiBGQKEAIYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 1bw8VGrEZ5tY69gw_R_5gVFpTAZRYPhP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042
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

On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > The driver uses the presence of iommu-ranges on a context bank node to
> > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > the IOVA ranges the IOMMU allocator may use for that device; any range
> > not listed is left unused.
> > 
> > Add iommu-ranges to the compute-cb subnode properties so the DT
> > validator accepts it on context bank nodes.
> > 
> > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > allow platforms that require 64-bit values in iommu-ranges to pass
> > binding validation.
> > 
> > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > ---
> >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > index e945c8ba75e3..f4ca9a767255 100644
> > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > @@ -73,10 +73,10 @@ properties:
> >      $ref: /schemas/types.yaml#/definitions/uint32-array
> >  
> >    "#address-cells":
> > -    const: 1
> > +    enum: [1, 2]
> 
> What do the '2' address cells mean here? The context bank nodes are not
> directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> matter anything here.
> 
You're right, they don't mean anything for the context banks; reg is
only the context bank ID.

I bumped the cells only because iommu-ranges is currently defined in
dt-schema as being encoded with the parent's #address-cells 
and #size-cells. The extended window starts at 16 GiB, so it needs two
address cells, and a 1/0 parent has no size cell at all.

Would it be acceptable to fix the core instead: change the iommu-ranges
definition in dt-schema so that its encoding does not depend on the 
parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
If so, I'll post that to devicetree-spec and link it from the
next revision of this series.
> >  
> >    "#size-cells":
> > -    const: 0
> > +    enum: [0, 2]
> >  
> >  patternProperties:
> >    "(compute-)?cb@[0-9]*$":
> > @@ -98,6 +98,8 @@ patternProperties:
> >          minItems: 1
> >          maxItems: 10
> >  
> > +      iommu-ranges: true
> > +
> >        qcom,nsessions:
> >          $ref: /schemas/types.yaml#/definitions/uint32
> >          default: 1
> > 
> > -- 
> > 2.34.1
> > 
> 
> -- 
> With best wishes
> Dmitry
