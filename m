Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D39606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxfeQP44;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RiLg1ki+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E5A112442;
	Wed, 16 Dec 2026 02:19:30 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A418610E03C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:19:19 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1bHGN1744495
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ya48ocQmU/OgE0/JjO2X3qJQ
 fwDdOrNGe8esPlaqy84=; b=PxfeQP44aYqHCQ0T20nZ85f0bfmQitztHb52+QeM
 VNWL/OsorwjJZ1dIdM8mNHiK1fHlROWbfVEGjItM2lAAPVEQcXqCUp2K7AN05ACL
 fGwXy1fcEJzUN5/kMQW4001H1LoFOn2j2eS45EkhNBvl0jEglQ9YknDxZKu9kT2r
 E+GkrMnnjb0u+No3UAErp1w2jmZCCaF5ybQye2D0p97IwJtw3IxM1Yve2sx9chII
 lXQpy7YvEt95kypbYQmIuTOU69vNKbgQzwU4cdNrjwyDMhQCyfF4r3e7a2C8h7AY
 UrDksFyKV1tg01gAJbVlrX1VsvLJ1nB2MZ8QTM50S4bl5g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfscdg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:19:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869865a304so23392eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797387557; x=1797992357;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
 b=RiLg1ki+UqHRAitxePj+6931t2N1Ytj9jAqVsv3bhM/IjAhqdQNKgG77HbEG7xZZ6q
 Re1JLXwz/KHmNUgGd08YQsWpkVSEQ4vikKz5ICvQQF2IeXY0ibAhWoVBOEqpmDLiO243
 gVV8sXQgDzcA12FSLk8Qj8wOtTTl/8GbvrDbv4JEwhR/IUP0E4cO9Is/YFKKSkO6+/CD
 h4uUwD2CEIIlArKXKBEMOFevL79WuIFKmKKlipzLvSte0BZQnXXF7QB43QQ2ij3p1ByQ
 VWplNpFZgORFKDzmKEVFgAMpKLMumjEI3E1QESZ0UYGLEQLOl+ICFcVQ9EGyT2saT2V/
 r6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797387557; x=1797992357;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
 b=NtUzOWKGT/h5LShmES/7R5hI+8QdQdUNWmMnTFnq+wxJGs5pKHwjCE2xvC7vc0/3YC
 mpzK6r19yQDDibXwmw8ti1VJ/kQ9Po+0Tey9NxjNcbW17Me7ctYisybQds8q81TlVNtS
 DTs5Bol1UEY1d39DyPz720e4FlAHoVyLm1dopSsCOsIH8pUSge+hbCZeuW5aSu5nS4Ov
 A02B6LVhY6/5F6tZT87Ay2fOcTCUGZq/7w61EDIXFzlZCF9Z/dvuSZ4HJWpT+xmAZsmm
 qA2mExQZ5iY7AnCrdxDplUsP6/vc/oXhBoPNLLNqTkXv+hcr9f6HYV+ksZZ8Mkglm10a
 Y8XA==
X-Forwarded-Encrypted: i=1;
 AL+hErEltLLB+h2cErHUq0ebX2DA5FuCriYwUmOYj0OYpZias+YTjTcTJfN/l4AF3KYsuQurMSE+psLCrDo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEaSD16cUiuYQiZJB0gVMGe982MAjPg7rJWucmc7fKBxQ6Xbyp
 915B7jnhB/HqPSMi9bzT5+aOmLXTTSl+1lHAUNOrIl9YyhmXLyQl+StaBDcjaVBa2I8H/mr2s6N
 jTbIhBcA5Y/u5eCm+nMmlsoPa6Bt54Yx2N1OykB7gS+XENqOjY5ESd+0+bikOqn4xYDxjDdSZYw
 jMGUQ=
X-Gm-Gg: AZFdTZfvSbkB3MKEIQ0cK3GdVkKW3Q7PZL+HzQHIuJ7jwjEHyhT07WCz+u0wVD+ysRS
 6k+tWGjEAXPfx8+TBDtloKHJd1yvf/Hc+A8YWjbei/Ix+1R40+UkqyTAgKVX6Mswr3ABKF1XL/I
 VCS3rgDr0TOuq4SWPvJaDnIBuwnUM1lhpCW+fTdiY0vCcwIsZgp3MCs1t/iilfb4FlZdSY1tvxN
 JF3x2NPDO1NSLF2cZdYMD1Iw2+ql9A4H+oTmysBdsLymtc9FOdQNckkGpTRNl+Tfxsv/cNtl3u8
 9hny7ADpz2gyn4nu2TIU98KKT3yvZz8p1C/fRg942U/4TpLQoDHMliCdOEaT7rcY5tdMhsN5fdh
 QdQuqivatrCwsCviNi2+VArMmYVvllKyI0/zR5I81jFO6N3EAP/oZkY4/VFWCRtIy5tMCdIaGK/
 toWPtDqgNLoLtZi89Aahql/t9O+JaVB+Uvvzz02Pg=
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id
 5a478bee46e88-38a57807183mr809994eec.32.1797387557310; 
 Tue, 15 Dec 2026 18:19:17 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id
 5a478bee46e88-38a57807183mr809959eec.32.1797387556726; 
 Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm8229673eec.20.2026.12.15.18.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Date: Wed, 16 Dec 2026 10:19:06 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
Message-ID: <ayH1GrUIoTm8thzn@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
 <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21f526 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NUwog3nIsQywJ4i4n-QA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: g1QoKEDOhe8kM6tHef9jFc7FSH84zEGs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfXyTh7/6U5gWKB
 cw3TRs0moYDsJgzJPkl4KcIHRo3wO+C/fSM3xZrDS1NC9GMtRvYbO6om/xFpSH6aTgP7RkG5dAQ
 Fe9Z8K6RW7UYd4ddN4Fij8NhEO1yna+BffUwFmMEcM7LboHzAqhsFFpTQe9iALxoBNgdN4zQ0Sg
 5PVhL6iZpYqvG4J/N2W5e/P95/rKfEKUs3ZZwzVnC/sYY4JOxl1mtx9yN+A5B2Uv4rgIIeMarN3
 HXLOBxORgemGuFJgB/NCFH7Ayq50pdd5BmXOkS2/kZnlpMTdvCDgNc4oALtwFqAW3/OMPzIZ1mN
 R00RlslMP7VxUsFrSpKPgfKL7a1Holtn681xcb5ENBr7l3AvEO0ZDIZ09ikBsPeuNKpG8gRdOG8
 LTEBhbU/FPOi5MMKg4vu/gcTXUNtxB83wRi8zHx+KurSvSWS8RDVTE8/1Tq5SzmK20cFNRC8f7L
 YcIO6PRVnloIZT8yWPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfXwPK96fcQ/4Qr
 MaSwMzg78VFaCDKIyxnSa2VwdmE13zqKYyY60HWy+zFPG0HlrU7OTm2FaP9JzjPZxbx6dT9avOP
 K2MIpainSbsiWOntpjLS8qAG7g6t7oI=
X-Proofpoint-ORIG-GUID: g1QoKEDOhe8kM6tHef9jFc7FSH84zEGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160008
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:13:09PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> > preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> > keep gpu->vm alive, so its SMMU context bank is never released and the
> > next bind of the GPU fails:
> > 
> >   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> > 
> > Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> > the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> > pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> > adreno_load_gpu() and would orphan the previous BO after a failed
> > hw_init.
> 
> Can we cleanup as we fail instead of a "if (maybe someone allocated
> at some point)"?

OK, will fix.


> > Also shut down the preemption watchdog timer, which would
> > otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> > unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> > a recovery that would use the BOs freed right after.
> > 
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> > Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about a possible race
will check this race, and add new fix.


Thanks,
Yuanjie

> Konrad
