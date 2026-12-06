Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5531F606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUvSyh07;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTrnz3dJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0A9610E19F;
	Sun,  6 Dec 2026 10:18:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 402DE10E434
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:18:39 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66aFfV4079890
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:18:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=q2rjH0/FZNh+LnP0n7DLX4yD
 TJC2HMlOJ1Q/fptrOqM=; b=QUvSyh070mxVZj3D+clJfkNTqcNSz8NezyYGJfL8
 AfwpOOeQAglYZvNC4E2NFvDskunTvuhCZDJNb4CJoDwnAbS4w14tXLIOD48YgISd
 aZ8EfTYppWvD1SFBv6GSXqO2MkyXgXV3OKwtNaXeNDFoBH08gl4BgQznnlTjpPC5
 AsaMveJEHkE0Wq7kP8a14ancvgcx5UFshP7fJ0tUPYNSiv7sbj4Cqhcel1bKfEmm
 AabcLFxVEu1Q12dQAnVYgszH8NXcFMwoHH6hML9OGRxzu373X+Sm/HnLV9J8gdOf
 PgzhRydM8ewbhO3XxY7iGTl4k/qnb8Rf7UyF7/10v+IB+g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3am8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:18:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a37bdbae0so341866885a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796552317; x=1797157117;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q2rjH0/FZNh+LnP0n7DLX4yDTJC2HMlOJ1Q/fptrOqM=;
 b=QTrnz3dJp4/ZKnX5lJx770v7SZLhN5E+Ff0po21GqsEURH8q93CKakW3SELlzg9M4v
 nu0EO2a+kYKe+6Gm72kNR5pc04QlihkWcDrDi2OH408pgeHxiwWBEiOmOJC35bftt8LD
 /g8KjoI8tGh/60uNQYDEwodSuVOSKQ3O9yuKr0os8aRvyzAK3qU98nTvQkt0FqzjGfT2
 /w0SkNXWG7QPyjUb9H7c/LwsvFGEDfYu+2qMbOOLbvxTiOuu/Br2rKkmgRqmTsNfHqaM
 TexHe2cFzlqqAP/XtUgTX9fYC1VpdpMc45dZLUdw1GKrRvzCZKj6Nukwd57rTojT96ce
 5qFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796552317; x=1797157117;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q2rjH0/FZNh+LnP0n7DLX4yDTJC2HMlOJ1Q/fptrOqM=;
 b=nEi4tonHNhY9FDKl59Xp4LT3aOEbAjziKYfaRspy5viyoj2Uh0vcsn5cMPbAxyW2cD
 kmybmkdekRwB5tBDKa69Ke+lA3Cv6BjB3tgV0vtqSyH4eXlYkLl5nV6DfN+i6nUENa8a
 BAsURY0m4t3G1G8UxJYrQE/q56e60phAfWOAYW7HX5jJeEFAD2XlW7k5SV2Ooqc0s2Lq
 jsvbAiTDp6Ezzm/3EWcCx5TkUb/SA9CNPYKExo6FUJWBwprPduF9b57/bPkHkjEwjjoP
 /UjdyuQa2lTf70oYciiD3GkPRagYwGWMd86my3eSqowFUmoKJEVxVkoPfY3VaU69+5z8
 NKKg==
X-Forwarded-Encrypted: i=1;
 AL+hErFUqVz1OxPTMvboR4xscgg6hqQ3yAM/TVUfWvKEY1zFUeCdv3p9wMCeNydzebKd2FnqnurRhpxciZE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/rVnAsFp+22mo25MrlsCD0OOt5qCJ58vUqlHrw3EOYsn+wpiX1
 KHBHHQCgstAywTVci3c5hbb2Lu5Qw++mw7yE3aOHB+AX7DjIsiuAuSy14wfW/P42oboqxvKMYEi
 gEmT9o3MG9cRSddwJrQkvlqcC6rkqNP5yF6GfSKkbOCksycoT8nHqzpdEp3u0NnG2k9ZMFns=
X-Gm-Gg: AZFdTZfL7HKoBfgOA1CC4GRPRVx6E8PYFuLrMfcqGZnL6IDjYg+u2tCcxWTwJZB4gbd
 fA/q87Ht+/186mAwszZJW9Ai13gVgagbwV97TJRuQ4xtGQSOS/qL7tj6K4FVKqrKsJEc1Lw3XQ5
 e9YSjOQSJ/Fj9lhiX6Qp1rH1f2bKrsi+MdRxkF26WXZU06KvTQxfHr8nBKtFe9QXFEKWJP2+0Fp
 FbBSqLzq2ISojKtfmPXk2Acl9OZEQE1Cg+joFCbs+Uf7vwd+0PfT+O6c+TFjLcOxp8wX+rNxawx
 v1RlFLm6phzk5hHsW2Ivfm2FjHw6D4MZjGCyzKy3hzb/GQJKDyRvwcCwokoBVsx7Yje2vHwoBrW
 E/gwl2EfWNteIn1dCg7qLCZUBDD0h3zUaNMusNBjQHOMurvaNACPHz4dWXnALRJMAM++qlqlfM7
 lr84A849QbjWORbmaoJvzCPxw3sxWKf9KCIY9wIj0T0voyfszxovZAnck8zmAl
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id
 af79cd13be357-94a827e2a6fmr1099822485a.24.1796552317588; 
 Sun, 06 Dec 2026 02:18:37 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id
 af79cd13be357-94a827e2a6fmr1099820585a.24.1796552317125; 
 Sun, 06 Dec 2026 02:18:37 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b01e08ec4dsm7944401fa.26.2026.12.06.02.18.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:18:35 -0800 (PST)
Date: Sun, 6 Dec 2026 12:18:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
Message-ID: <olmmymskjsi6cvbkxqdrhap4oyz7cae7mnq6ivsm4dkixtiiqp@4ro4bbzoacxa>
References: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX744cvaC+aIvx
 D8Td0hja5fVDyl92rsYNFpzoJUO2KNxOFmmPAuF0Wl6UfhySdp8uL+8a6O6gVkjFIYPm1jt3k3E
 8WIQQ7nRtt5SuEEaNOaOYiksUbLdddc=
X-Proofpoint-ORIG-GUID: j9VE72ArQoOIPQAFnm1zp_NLzr5KgRRa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX+nkEG7qeqjzt
 a8jA7FC11sAwhuP4tu4ANmARIzBs+Ei8hJO7/BWVBGdo+90HmYN5+mKWufkFp64iIMWkhXgLHfh
 rAlNpsyGX/VrjzL0fCWvRsCRUw6JchTrpCVtkK18plqbw55vFnoUIVVlfZa4wNkxq4j71G+i//7
 VqKoiLwMx49EBvqbmxzJ5uCrjghnjDZjFhERs7NFlO3Ibx8xv0m5oi2qmY5SzLbkgcPNN3rGCjY
 HDJW9l4BETkdhNAqOw/s5aFMVT5Z3zbFOnjycxz8Lf/CQRuVOLuHE0BSa2LULlsuQVDi2uYmwQ+
 RRVgP1CZMCspPHr2c2gUubTv4Tju5ulqXD2OcSmeoxO19NIpX7UUTatENUhV6HR61/BVRyxyeDk
 yFc1svFuGW23kPtRSXLLhovX2foeEVk0kE6QXHofz7xkrToJbFOTXaoHEp7sL/hd4S9KhYaRo1R
 Gv/Rn16p3L7D0X0znQw==
X-Proofpoint-GUID: j9VE72ArQoOIPQAFnm1zp_NLzr5KgRRa
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b15367e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=1Rqv2cqeJ1aL2pPvLRcA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:29:02PM +0530, Nabige Aala wrote:
> SSPPs are shared hardware resources. When a virtual plane moves its SSPP
> from one CRTC to another, the reassigning commit can take the async
> (legacy cursor) path. On that path, hw_done and flip_done are signalled
> before the hardware is actually programmed. The destination CRTC's next
> commit then calls wait_flush(), which only guards its own CRTC mask and
> is blind to the in-flight reassignment on the source CRTC. Both commits
> end up racing to program the same SSPP, causing an underrun.
> 
> The standard per-CRTC locking cannot catch this because the two commits
> operate on different CRTC masks, so the cross-CRTC handoff is invisible
> to wait_flush().
> 
> Fix this with two cooperating mechanisms:
> 
> 1. Veto async when SSPP ownership changes: compare sspp_to_crtc_id[]
>    between old and new global state in a new can_do_async() hook. If any
>    SSPP has moved to a different CRTC, force the commit onto the
>    synchronous path so hw_done only fires after hardware is fully
>    programmed.
> 
> 2. Cross-CRTC barrier in prepare_commit: snapshot the drm_crtc_commit
>    handle for each affected CRTC into dpu_global_state->pending_commits[]
>    at commit setup time. On the next commit, drm_crtc_commit_wait() on
>    those handles blocks hardware programming until the prior
>    SSPP-reassigning commit has truly completed, regardless of which CRTCs
>    are involved.

I think Sashiko correctly flagged issues with this patch, please take a
look.


-- 
With best wishes
Dmitry
