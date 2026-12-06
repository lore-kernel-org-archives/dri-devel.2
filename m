Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99B7606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i/NYEfAm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRPNYCxD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4172910E8AB;
	Sun,  6 Dec 2026 10:32:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA15610E842
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:31:58 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALNhg1937483
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=RD/eTJN7pW/gno8yumPbDrqD
 lCAO8eFvlrtr/9fFW50=; b=i/NYEfAmaSM2FDE9SwND5a3VpAruqMBbyTJDa4pC
 /KM9TB3FRYPo3s2/rjLCt+TewBKTetZxiZq8TsANBAP5NLN2Pg5fKifJwMH+BJC/
 tIT6z/hr2a+llFYl9SuHiXEjxodA4NdBpCNQHOQ4y5th0BzHcQx5EYBUxm83mNVF
 AdpdQO88kmdUAfCF6aXOqi/Hy9XkQlgW93W0kvvEkhylRHg/4kFszPJT8yoQxHyg
 BGVrtjyNv6+owxlcqeVLPbccKdP95/bJu5U9Y0bbexJyNR0P0/V0a12JaohwrIGy
 T8eC2ObK2UtHZF0RiED/zNLk/IE9oyu9cKbM4DvnX3oljQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr38tm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:31:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a934be4c7so89053685a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796553116; x=1797157916;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RD/eTJN7pW/gno8yumPbDrqDlCAO8eFvlrtr/9fFW50=;
 b=eRPNYCxD051vyTf+fbiLOM0l37lybZphzBSKlC2WoaEGFvSisjjwQKfCZmAyhhH76c
 FA4xQHQJUgJz1J53BaP40vK9JN4TyaOFHw/eMXyhnbYnH/eSiiKyFWxvbEjji3SzfvpQ
 0sekc+z1RlP+jLbEYi5+XdbIJ5U9kJyPC7yHUGe79GBClHlfHYpUjyBdgnHJax/pavcX
 SmijMzPYM6IKeYbdH0R91lMn5wc1nggvF7KgwC2C6QdkT9hb8wPtJhj+EWy87C7MUL+v
 KRk8iEC/9AmW4TuZXlm3AlH1fIkRqCFgKw95pbwp3w4by45iqf53B3LAOarNhfBTwOBd
 HE4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796553116; x=1797157916;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RD/eTJN7pW/gno8yumPbDrqDlCAO8eFvlrtr/9fFW50=;
 b=OZXDVetl0ZIb51MAAJhS5NTM7QJNO9eHY6NbOX9Jn8N48GXSDxYpqMy95oM/SzJ3Sy
 9L8ZXcKas5kBuHbu5T0ZLIKXSUjmmjeHed+onjKejeXy1HFBW9Mk4GDPtq992DDbhNfP
 LF+Boi8guSBEySiODy+1AMcBySR1kq7P411gY2Dedij1/QheC0UUIkBSINOzBWL/PPdp
 HUH9CFDpl6gZUbvMXdxUxobLXiXcw+gJMpy0IqAO6R5D49+t2IUPLenhyG5rMMCoYTIC
 t32kRdkKxQdHz+LmwxjPOjPJsaNBtz86oNeQmoQC1qvpMygP2QoEO6LBvfqAGVkcqNxI
 vkCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHi6wwrlURcOeqymOUAaJMEP8U/5m57ScG2HQWY1SKa4tdZGB8Jpq+cPSttiVKnrkgC8LRaTtxNFrM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9n+2dSZTN0K02fjpsyjG350iYUAxQGbN+wBL9Ok6UF0QLD80bu
 d6eBKNQIRtV+UUZmVEOUFuKJpymKQ4QaJ2wdIY+El/aZQABJZwSUeB6xwdi/U+R7g2n5TAwnhcH
 OCvhLmH4hGGVBo/mTgkmKa893DOXSMU8zSjZlkhOQPrZc7Vb+guRQaNLyzz2ZR4Ar+MWZ7lw=
X-Gm-Gg: AZFdTZcUBjau+7vQmCxYHaXjuLgLEyL5b3egblmBetqV4CCzUaIb55XQNOExpVvAjWj
 EFqvlxK2hXHtF7Mz4thEz5eyJt73xs07nJLXiFWE2a6UHLfASTPRzKOwHxeRxQKLrPOnbAJDjfI
 KC9MbFYHY8rwzcvY0HtPeXf390JXnz3vwK8Bh7VGjy6xyrBGFjD8i35lgYmrzGj+t4ZSxxmRDpC
 /ShOXAi5yupijJiKzLezua+PXypwVM/dazcDaBPpZHWowXGcyMRPfu7BXEL93nkXfcZhxRGDA/b
 qg+qcfXvndQoPgqK/QHPwk3ks+47rSPL4ui8KXCcetHi2zL3VX/VtbiPgd0yVf+Gn7MGb+frC+B
 XM9xjXVtQRwkp1uO95zg4ou5zYWamyAfwAca+AKnQ7LLWbXsqOmkrcpxEh6SlI0hdvdfL65a5pD
 KbAQWBiFMKU7Og9EJfGmRjF/xM4Y5u4GsytNi7rCAngKyZ4A+LuCkvuLyoEzZ+
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id
 af79cd13be357-94a82e1811bmr1053819085a.81.1796553116051; 
 Sun, 06 Dec 2026 02:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id
 af79cd13be357-94a82e1811bmr1053815485a.81.1796553115548; 
 Sun, 06 Dec 2026 02:31:55 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b0037ffb49sm26402411fa.40.2026.12.06.02.31.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:31:54 -0800 (PST)
Date: Sun, 6 Dec 2026 12:31:52 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/snapshot: Do not keep an error pointer as the
 atomic state
Message-ID: <3wsstsz2kct3c3s23ndfumwfimtrhev7un44amnnk4gktnjlcd@hlkbbanvi7c4>
References: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
X-Proofpoint-ORIG-GUID: V1gpQpWenngT3WWOXLZPR6f591hThdam
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b15399d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bSuD58uzutuf4MaA:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9zHriXUgrAVd39IroYcA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX+INCGWmDijW1
 QhvgPzwBZJFHZn3JjhvTwMWf8grUO8jVuXciA0GURRjIniSU1doQhoI7XY6b/o9QB7Ee3njrsgw
 pewrAuhK1ogrN9NyzBdFhDrQOx11rgwuw9ocKE2fDM+EC1lrRUQ3D+zKYs/gSYjthcI8mT/9KuV
 qF8fp5Ydi9jo39KR6WRvf9Xjexgk6Hl2tatHjzUA7f9qFL73SWFXCpaCUCUijRZjGRx3hkxzAvv
 oE7GI5M77hTs7cYBHDepyyCoEUbb+kIbDnAMm6KqBJVeZXPKBPIKU01dEdiOaBPAIwKuWh3GKTu
 VMPhZJaOcb+r4fQfjJr3ew5gGeqmNzZWw2iqWDRWAPhUde5hQ47do8CVgHhhbD+z2ROQGXc74pM
 X6P5QxFdlk/gD3PfwQOK07APmM7/pTJqxaqifluZq2mZvINFcuUZgA10KQePOI3skyQKq0ZL2vS
 XXirWwt4YDKKJ4PIl6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX6VuhS6gXHuKz
 UktV6pCv3r6uGlY+DVcRPLyI74ZbLAyLJQc7SsmbTvQAYeFJ9IpK+i8Geg3UEZ24X9G/jUfQFt5
 c/ee7iUwFbEorWsy24pv29cpeUjJhTk=
X-Proofpoint-GUID: V1gpQpWenngT3WWOXLZPR6f591hThdam
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034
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

On Fri, Nov 27, 2026 at 09:30:50AM +0000, Anton Protopopov wrote:
> The drm_atomic_helper_duplicate_state() function returns ERR_PTR(-ENOMEM)
> when it fails to allocate.  msm_disp_capture_atomic_state() stores the
> result in the disp_state->atomic_state variable without a check.
> Later msm_disp_state_print() passes it to drm_atomic_print_new_state()
> and msm_disp_state_free() to drm_atomic_commit_put(). Both dereference
> the error pointer.
> 
> Store the state only if the call succeeds. The snapshot then has no
> atomic state, which both users already handle.
> 
> Fixes: 98659487b845 ("drm/msm: add support to take dpu snapshot")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
> 
> (Just accidentally bumped into this, while working on BPF stuff...)
> 
>  drivers/gpu/drm/msm/disp/msm_disp_snapshot_util.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
