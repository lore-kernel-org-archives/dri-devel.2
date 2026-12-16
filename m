Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293DC606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aq2zzx3i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A69D11282D;
	Wed, 16 Dec 2026 12:29:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FE8711282D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:29 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbEHL2331011
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=g+XhQCzl2opQq8PXqfHVqQE9
 VdZsv0b1qoCCYXdbhyE=; b=WGUAPKXLQY+sqUnGauVO+Wee1GCXcA7xGsYnb/jk
 HJMlJGKyjHaIFtcVISJv/rg2nnIP80vklMY0VNLpmuBqllkGnqxq7d/Dhpyc6RcA
 CSWuppWvaJD3uF2i7TXlQyEqQLTzQJz6b5DhdA7lGu4OFKa9K7Dv4LWmWUHCPiPU
 GXB94j91hcCtDRnpel3xSetljEFvq1ZEm+yaRYN7MZTlz//gzd64sdZCmlpa5AV8
 G30wTRwxW7taRYELv4vPwY5q43OK4m/erhEAVjaFZIx5Ic1covDMJ+hq4Vtn/prN
 unHWqM5Fr/vEUwc7H1103I6gvVFteeDb/fcny5J/Zmqu8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53rr7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55f803d850aso31375941cf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 04:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797424168; x=1798028968;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
 b=aq2zzx3i3kuxgTWODUTXGr7KLc5YKE7igzSGsWbO0LHPpXvADav64ANtLRbSJyIT1k
 +thpYcOU3+3PlR14A8DVMb6g7JhQlko4qmhHJ2uWSmwKWA3Uf72wABr0Yu2zcNl56hCM
 c9706hPj/n/G90e7IIX0yPppwh1gfnth+GROgUs4so+Ux0OdjEkqqWIhLXkunOp2YrHB
 dR3a6tj23HxYYkaZ4VuR8h0Pj3FljBWJA+j96XG5GVJ5fesMk+JS/uGYAP9ywFvBKxSB
 nRmF96VGBXL08xmh27TGa7dvVrqRuXYNwT8ZxM6z6/LipCjXZ7JysDVOm6An10cOqQr5
 BTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424168; x=1798028968;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
 b=gijmG6ouaAxMSRV8vJ19u33lowFkuAxgak19S77kkQnydBZphbHezzBoKcX0LNo8ip
 5YjNLM4aFOkeV//cTonJnN7NyAjY7cEHYDrldVDdtGe7GteLG+otQq+JP3rq4NtRf+3o
 BojXMF/vBJBvMHqIx7fsewDyJK5IjdRJK3vuZ+RhLFzLl47BPRcoTX/u7sldYjjN6sO0
 rCoQtuGQjZ/Sgz4vFuAc9qi3ig/ztSI14LzgWlrrO4nl0y8dXZkLxw2ISwDlhMC/YHXt
 wpBdKqCfaSsSp70dEdVs9IfanDbvfCO0cpIC8htUly7iGUAl4BkzzhJdjGl4UdUDUEHL
 LUPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGfVGhQ66Y/+Nf/eTMIP96hHeUskog2na77wSEkWtwUkIDvZjpm9iyemNzJn/dzWfXOy3cs93VFiIc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGL51hPk7iMb3uU2UQxF8EmEZZAc8q30IL+kaCpftNdQJiEMSBp
 HSLQpKOUaZuGDTt/56dwlargV96c+IzROqaom5kAHOBs07VXBa3vPQ4TAGt7lBzeelRHHAoT+3Q
 V2+LYuyOzczYpyQ5jYFgUbw2gjUoq2fUKRRSMVmbW3YFkxxZqiQrSVqsi3aPkPkZoe9kFkCE=
X-Gm-Gg: AZFdTZcsIUgYCiHctsXOeWCK0BhXascOI5HyUJ/ll6loWIW8I44oRy19s95jVpHBUC5
 oIOhhYJlzS1I4o35xUa3ngPTuALpO8tFSui7ma6+Fldv8Sdj060vC/tgEZskiZqoTXD5P5UJZSs
 fp/C+0Ml+0gx3n105HxGb14GANpWyTHXWD/YCZMpwrh8AHPJHkHnIM7NT1UqB5M/Bod9MTgb5Sp
 F8GRGkeoeD/AE/elGwl1p0SEXHm5RB0YUT2swPt08CFtmBymgoWwpMvV3uTs+D2E6qnUDNMkxC3
 yoYfyqVY4EgzTbfLZlj5EIFBZSLCwEV4V9QqXl7ot8p6hLF8ha/ULyDgv4/NGrMChstJ9y5GCFS
 5zl6Xet+vfMeq9vcfhxVejObDL4+twlqoZjTWrLSzgacEY6WupmzdPPoOBcLZ/mOJBbkvCcJ/OQ
 h4CgJD0GBhz5SOpMf8+UlB1lf9fpjUqvhOEB5kATVRoJc0coGc6ceEmTXvszECT4yNScVn0Waj
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id
 d75a77b69052e-5603dda8d74mr41147951cf.29.1797424167696; 
 Wed, 16 Dec 2026 04:29:27 -0800 (PST)
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id
 d75a77b69052e-5603dda8d74mr41147611cf.29.1797424167277; 
 Wed, 16 Dec 2026 04:29:27 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9df37627bsm6113941fa.40.2026.12.16.04.29.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:29:26 -0800 (PST)
Date: Wed, 16 Dec 2026 14:29:24 +0200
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
Message-ID: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
X-Proofpoint-GUID: WfO3QNUbAquppMt0yH_vG8z6onnQYzYF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXzp9HU+aMMVqA
 5wmeYefhPCBRzen79nk/9q1RrJMeA+9Gufmd4LCSBKhxvpFHpMJtSoW8nx05IyiMCWbr9l/SZOZ
 0jQIy6bhnINEeqkw5aEypJeuYS1/R9U=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228428 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=GMoaFNFQSz3BR7jWtz4A:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX8hPS6ED2t4ZL
 DcyzFX22yD+UL9JJaGrGllCbMQsfZQMF1pBqzjRONAgn9cqmHB/9Ns0bbHRyWBYm5stJQnuu3AH
 C5i4cF3QZnkxFYLiYjdv24TFA2Ghh+YLLMBHO5BB1OPJncEFYlgDTNhXbEOxnfmIoR2WHpJf1U+
 qZUcddXCaF9pgjEzQS/k9tLmdEpHcB0nRTZ6okcNq4yt4+uG0EGNagDy4HNStXX6wlS62efeVa+
 kifwFhhx9Ea+/V3uxQihJUeUeqZsOBxl7qlw3qTyPbEvb6N/7XASghY/nliNbSflwvINKmUSEL4
 w+xDi/l52GyjalDKkWwELBsABkDhte1s46AYhW2cJOFHi9ujv2zcYfobcI2eoD+i/zeW7ZSBv7+
 oPfiaN0fQYMr2vuQDN+u2yVUc8BQVHSInhGyBrBqViJA+AdSxeWBHaj5SU9Mh144ceapA9F1cE5
 6T9Mo2DuaeBGYEm9fQw==
X-Proofpoint-ORIG-GUID: WfO3QNUbAquppMt0yH_vG8z6onnQYzYF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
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

On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> The driver uses the presence of iommu-ranges on a context bank node to
> identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> the IOVA ranges the IOMMU allocator may use for that device; any range
> not listed is left unused.
> 
> Add iommu-ranges to the compute-cb subnode properties so the DT
> validator accepts it on context bank nodes.
> 
> Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> allow platforms that require 64-bit values in iommu-ranges to pass
> binding validation.
> 
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> index e945c8ba75e3..f4ca9a767255 100644
> --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> @@ -73,10 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/uint32-array
>  
>    "#address-cells":
> -    const: 1
> +    enum: [1, 2]

What do the '2' address cells mean here? The context bank nodes are not
directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
matter anything here.

>  
>    "#size-cells":
> -    const: 0
> +    enum: [0, 2]
>  
>  patternProperties:
>    "(compute-)?cb@[0-9]*$":
> @@ -98,6 +98,8 @@ patternProperties:
>          minItems: 1
>          maxItems: 10
>  
> +      iommu-ranges: true
> +
>        qcom,nsessions:
>          $ref: /schemas/types.yaml#/definitions/uint32
>          default: 1
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
