Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D392606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HO2mvhnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d63Zea/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8045F10EE23;
	Mon, 30 Nov 2026 09:56:35 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D565B10EE25
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:56:24 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9XfJ33935069
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=OhnCoNigJqzadG7P7Boycsvl
 XroXr5cZJgxA3vVfEAc=; b=HO2mvhnmwsEJ+PAMP0OdgEfwFOc0+gVsnSZfASPH
 f+cWaYooW4jgAmZuHRn6EkKI0P0nHTh5nwvg4b49Xq+W7JwXE/6ex7yok4Us+wxC
 Zufl5Ysshl+X8JmbI5weNfLDzUyi0yrL1j5hsJ9JNBzAyOBGSFvIogY24OPSfv3b
 4rMzJoh70X0S/gdfhPr/5cv52QhGu62szCsl7EkXnpEpytaFC1nloapSLZRFidAa
 +RSVVNT6R30YVMXP1qOgCcFYQyTb6wFF6/V+lhNUIXjCeRUdEVxDoy2AvTxMj8aW
 8rwHWM3D/q7XRmuMKdANhO870bLWqicZ5rkBadeTGGsutQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj74j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:56:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-375bac6bd21so10014962eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796032582; x=1796637382;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OhnCoNigJqzadG7P7BoycsvlXroXr5cZJgxA3vVfEAc=;
 b=d63Zea/60GfSz8E4eFURQZz/N2/vSIeQsHKzuEN3w0M9/W6wITohCocWEPaOneTRBh
 rzjCE07T+cj7DuK7zNoDNx4bpmMBiCC7DpRlLLqR6+VnCyGIFVEUJtCY1mQB3+PsEJGb
 w01zfMZHe9AgSs5mSXK2JqlolsqRIymyxli7cSNkmyNMe/hKKsm2ekM643oa/akOykX3
 1sy1AlPkIA8Sx6yfB92SiAhrne4EGlv4FI53825CWEYZV7fd03+7xJsJ8jngqxguF1Pj
 5841O4xxRog+QEIGCg7GwYPjw1Q2skxO8rRbaD94XLBUlmDgveRz8rNnre8OjCKXgchy
 AGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796032582; x=1796637382;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OhnCoNigJqzadG7P7BoycsvlXroXr5cZJgxA3vVfEAc=;
 b=ZauPKjAqnNaGAjljc4suz7qyz7E81NKv626hKZ5QcEsR6rGv6Y5EiDBH/A5T5djMzJ
 CjTacUgEyJx+ujTDnrq+2BT5Fubkke9Lu9SPQF9OH4Brf8Z8jcbXInxFpZAoxt+iXSa5
 x+bU+zFgXo6vf3lMd70e2xjW0ECfWM/HghYnHXpvtkeLEiCSNZUK73ZN/jSXFVJrMu5J
 DggHfBr75C1ASc3aDMVWYmBOnFhTOfl2fvNgrrMA5438wM77m48dmEEZ3r2cO8hjsiW0
 J7iF5R/BYih6T3QrYEvtWMQN4fX4gX4lRS2tQiSyR9rCqME9Fs1nu08ReahULqH+M4xZ
 v0CA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZSMZVcczbjVMRQk2n5hEejEAhdA91O1dpWOQB9v3nHHNC6cGFBc2ZYzqVVdvS4eka2zYwZMQOGyw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+yVJBz2PJWo4yus4D1gCyhHLcqY3XWTx5CcHLU9CpQXqhrlbZl
 kN2h8tmN9ujikuMYw0NLsjEIGm4vDGKS0L1KlnwYkBtf6hNC/p0yGfCjQOx5qRjyNbu2gVYBc0y
 oydZxiad8Z5xMxlNIkJEWbIvnC/mUeJ+DQuevRjRRGoY4PBjlb6GWXP7Bss8buwFFHCmN2LM=
X-Gm-Gg: AZFdTZcJmgt7BtO7nt3WjIAK/woS9TfB/4AagdMPVNKUKn4WJwS2awrgoi0V6oRbl0E
 5TwsmvgAfGqc+FNp2JmJAxyvlyPNYoLCjJeg0z34GdR1b84p1UIxRqpG9mXvplfIQlDA1UJUtdV
 dQAx7QPkyGn/UTvGl5Lr8fDjk9tGsJ0uh1WImyqmJRT+z3VK9W0n+IQ8NxdhRgJQEs+Iv5VBVur
 fw+DSlRZZusE86I5+EJFQTaraJUkaPOLBWEM+Ay4ASHPOYVYNPUikBJpFOZ8ENmNlNwt58YTYLh
 aUgtRs9kIDpIMm4oeUuhqR+dDzXW9iwVVdEVyH29lIn0MJ5ySY3MKD4hhnafJwV42c/vbghqSW7
 mw2gk+4vnQIlXKJ3i3idVo84COj+W58z/Mj6YbLSCL7GFgFqSYl/EQuvGxJaAm8hQGhp+cwEpMW
 8ZdpDne+5Sl9HBSWjtnADU/0mhZqmxtQ==
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-3856c6b010amr32533278eec.1.1796032582510; 
 Mon, 30 Nov 2026 01:56:22 -0800 (PST)
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-3856c6b010amr32533252eec.1.1796032582007; 
 Mon, 30 Nov 2026 01:56:22 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386b9bdafb5sm65503259eec.9.2026.11.30.01.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:56:21 -0800 (PST)
Date: Mon, 30 Nov 2026 17:56:13 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
 quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
 jordan@cosmicpenguin.net, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, antomani103@gmail.com,
 smasetty@codeaurora.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions
 against the GPU device
Message-ID: <aw1IPUCawKfwR-NW@YUANJIEY2.ap.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
 <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9yCAnLwszXcQ
 UDvOigsLn6fsLQv20DE+zFvikR5lkA64VmASiqB1ETQIVR7CG8V+1kQEdAf9tHaTUEKVVz/DV4Z
 1sLGwOzhtaWsooMfqRc4m4HgRj0OD+F755iFlPTtNDL6gvwYY9dBCBJaiGb7g8ET3b+u7w9Gi1v
 mdCu7JJPtPaQHLE2NPlZTuQ5IQPJNhkvJ4a+33YQ7dEXqgnVUzQ+VzM/jvDs7k1hdSPXvIlk+ZL
 3qLmSk6YfAwUY2BRGbqcPGTAVKmi/gKnknPBs7KmIsarJEEWTA5+GnD/SjHpUfYKn929RI2Q4bZ
 hMux0xhdTbA0urcmiJoa7ZOF/L2bgtRtlPGOGMj7jc43adM9WCUnEaPUzMAvqryxeC/Nnbk1JZF
 i016vTib3nBNDXu2JvsxtHj6fqth/ByRwFCoibTV6QJUZXTC33E5NafaBqAL7lfKXTNHKSsBEzT
 24LF0lBpnotNgbRfWaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8EiOJ5w/52nR
 eQxMHn9YYtuGq3zljzwC1TWun9DnFTUYY8YFIgkWhB/ybayrQV9i3ao4AFVa+d7e78usA1VYa9k
 Is5DW94Lzlp3+SqX5bhm4MA0duSlfSw=
X-Proofpoint-ORIG-GUID: niQ7dvd10kmN1xw79Nfu7HOxgZl3f3jh
X-Proofpoint-GUID: niQ7dvd10kmN1xw79Nfu7HOxgZl3f3jh
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4847 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=D8z9pWqjR5CYu2CifgoA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:29:49AM +0100, Konrad Dybcio wrote:
> On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> > Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
> > the rscc, gmu_pdc and gmu_pdc_seq regions with
> > devm_platform_ioremap_resource_byname() on the GMU device. That device
> > has no driver, so its devres are never released and the regions cannot
> > be requested again on the next bind:
> > 
> >   3d6a000.gmu: error -EBUSY: can't request region for resource
> >   [mem 0x03d50000-0x03d5ffff]
> >   msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19
> 
> msm-next currently carries a patch to bind a driver to the GMU

will drop this patch in next series.

Thanks,
Yuanjie


> Konrad
