Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A111606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEiy1Aeh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnedxDyv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF5CC10E4CC;
	Thu, 31 Dec 2026 15:31:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A0F710E4CC
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:31:16 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BVCfnFr688993
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=wGAxoFkYkU9b3S5CodvXTRyI
 fKM0nOmT6nUlhrTeHe8=; b=IEiy1AehCFXtuyeyp1I9wfFI5eN+2zR35KaMDYDP
 PjsRpvA6jI7t011lUfuNQij1qJ6XMO1eYdvdMcIuWLBl4F8POecLJME5SaqczzsU
 4czrqadUSxbqvcmIsHSq9wmRuTsdX6TF1Su69YCgtgKJpQawyvyr6wsj0x25frE7
 QU43vrl0mcy/UDNt9flZ8DjEx1h67BW66Qvjst+h1mvKI2gEe52QxkOW70nuHGf1
 PZabQ+cw1sg6+pMtw/hyXkPOux8ETvxsjyPOBx2Vvw06IyTKsHIE0RPtIB1ta0Eq
 Rnf3zqq5VLzo6gV0Ksi2KX3WFb4oP/FY/FGgYpSylU99sQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0j7w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:31:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9249c29e094so133022886d6.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798731075; x=1799335875;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
 b=RnedxDyvJgaV73jFHOZ0cw+Ne0oVJMi6zpjl26OxShBHYQxEsZN84je0MQn7W/laIa
 rjuB0MwP+6ix0nNuXL6Wm2kg+s+97FemDNfpTS05F4TDYnzNqHE0Dr3StyrB16e6vrUT
 9aXVvZrY0vVWiPiEmgwSPU3y8KwC7WPa7OxMAhNggpe3odYMr3oD+N6WTNHb7tVvS+RT
 Z5rpmw5o8Ph1P+uFleowJjj7AR6EN4Wj7v0zD788EomwtEkeoG/qtblRy9/MAP6iJOdf
 IPsDkAfNIsFpQQ/hPPxO56DJ1hgL7QeKSmZOnk5Mfrr10D0KuDKmPqFOE2cNXsGmlCtq
 KCaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798731075; x=1799335875;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
 b=R/qVOyj0iRZkGX4zGm2tsF0ZKVRoAizgdcBOpo0i/bxFV55AbG+LItKqdDRikp4Szv
 S6ezlkiELDgIytni+wPyucv+Owiy3dCReAe4elJwgEvSPziSZyWMBuKPtoBIYU3bIl4B
 8GUhAmJrbwR2TKGpeM/jskThiTLFxeUWpYVWUzmJsjzzD0clVPDDL3GxxX/D96ofYvIy
 S8hHc6Wr4JGkVvMmu2zcPs2Oqmd5HMLYTonPlP5l2XWMtHeZPJrWFqVDXWCNNeznlxHk
 KjikMnZ2zn+rhgx2bbKg4Z73aLfhcLl4+/T20OGqIVT1jtXG0hTblFnEmPdHsDDqNdNI
 s/8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH6JBOIpVmy7NENreuc5mmfRDLsozn1VBt/fcT++yxhT+xYeAiAiRkkAwXGcMVwH5D/3GOvtC9FxG4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCihXHTanGTTrNEXW01X+5dW9AZw4aqFzCGdtFozQsz1iARHcm
 1wD0542Z+Z0Jqc+/UEMJG8g8kK00xDqn28LHtXvONdZebGyCUQhgerlZb5y2BhycmqtOQvXfuQW
 HQGoPU28sKfYW8PQS8yvvua+tXYNfxW352wokQy/HPzJ2UXC1vxyvmymgut2ROgTH2b1l02kE00
 +Xu4OybA==
X-Gm-Gg: AZFdTZeycI9VxLksdaXcakeo9m8PvrluLXQQF65wZ/zfsRBnkFQhEE0ljk/YbRZBS2/
 BZCUaR1Z+p2k6lhFXbc1rkQKMzD1haZuDRG9JDl36Z++p8mD2tNfPviP7v79pZxpPn+qB8LIJFN
 V4xYeuoWuJhIsHAe6p1vxS6j8XQijEHk8kZUPmiQ7m7YNvzB91RZdWG2hEmdAxNOm7dHMyogOCK
 /LY2ARCUJPzM6Wkt8QA24HrbekuvdquO6Cd9ekxHPZFsu8iSQMl2kj04/Wj1x91FOtwwHGAfKT8
 G5k0HD+ehjGIkvUHZ9YhPc4a+2uWVvr2Bcw1E9gcSUg8zoASorawS32HuCZcrBIhnB5ntW4hsqP
 nCQeadqfKzbbWg2cuMIVkYSFwkp8n9VOGc6eAG7PpQLN6BN7wvPdt1ve1Xb1FfZzzYW7qS/mMPa
 Hc3oTx/SBWAww8dQtNDALHMdb28nEGdDad3IDEmsRQ6gojM7/94yL8lgslAJHung7k7cRa4i8M
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id
 6a1803df08f44-9249fc724f2mr494971066d6.16.1798731074521; 
 Thu, 31 Dec 2026 07:31:14 -0800 (PST)
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id
 6a1803df08f44-9249fc724f2mr494969466d6.16.1798731073183; 
 Thu, 31 Dec 2026 07:31:13 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e8d6bb9sm6729181e87.2.2026.12.31.07.31.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:31:11 -0800 (PST)
Date: Thu, 31 Dec 2026 17:31:10 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/8] drm/msm/dpu: do not use DSC merge_3d for writeback
Message-ID: <cqqfxk5bu7v62wjrjobgzyg4bmmukslk5gsy63xjapxbzi23a7@blxede23fk2a>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
X-Proofpoint-GUID: pyBKC82V_DNqMPkCPadwrWqxyvNRBZj3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX9OheAhe27JLL
 8Q8w5h/ue9OdjTtQ6lKvfR/Pa+bIzAKb4oJgiDPeh/14cpVu6DJSEwEwPxcsvHEWmJ26qZr8KBR
 4/Z4JovJ4BIfMhHGLlo5VHtcIQT1AXw=
X-Proofpoint-ORIG-GUID: pyBKC82V_DNqMPkCPadwrWqxyvNRBZj3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX6G8Gxz5OJGCq
 xggRk29lNJJeHJHDR4QHiE4cjhe/Rz4pwEgCXEJDCbj9rEfYntYqPaEAGGi/4s+ukWLTJEvIu4Q
 BW05dBd4kybN5IAG89hRIAYUMQ5DazgsAJ/FoWRMFGyovf4hJ0zAPdg077fP5UmKWriRLHtKDUi
 y6oeFJT6lcJho8hQ1EFxx6Lu/eChsutZfKVIpYrSlqFKJaMsNnPSh7tL7cpLfEXU1Zq5hVo7FPc
 OAtDckMsq59+ikcJxk2kkRzcvvx/EvkGHjRE8+PA8UmKBJfITIzxCTylYAI8/NpOJJPDoy04yfV
 AsHxvrktwpIjekrcs4g5yCtnO2Gdt6yK5S1uUg9OJW7bBlP86kUUbv0/Of42V6EzlCBvBFkmIyw
 Hdv60YVf54tK0BLHUTvNEUmtOsVUDOezS3rKYwiHZ+P3v/6G6uZB4NesXU4WJcZGk2UhI+OYy7w
 fOO4yZYkSR6FsWpIdiw==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b367543 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=Klgr90jeMJw8uo-bpkkA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 03:52:03PM +0800, Jun Nie wrote:
> Writeback does not output DSC-compressed data as it is meaning less.
> So reject to use DSC merge_3d for writeback encoder.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
