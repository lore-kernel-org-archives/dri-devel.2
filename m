Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612E6606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8UUARw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g89v6SsK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C726F10FCDD;
	Tue,  8 Dec 2026 16:25:57 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D1BF10FCDD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:25:46 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8GEpW33241540
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 16:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=; b=J8
 UUARw+YOVuzeffPakAikeZ6dhDZjYUrqAgrIHD5xGZUtIAa12HkvyxQH2yNuen1l
 42u7jK5ZkohQHMLqNqg9Tc/WIDHzhgcWljzj5oUvdZqOHnOYdvIkYZo7imW3gOne
 WWHs0XYVnf9EAd/wSnznps0NWFKtoueMYBhbL5MCFccTmiS2Yhbn++WAVXhI1FRD
 NrZsUSGAEh0T5vAAxzQsatfJNTlut29MtZ2vitPS/uLKrfBqTLxjgDVCtR6j7hrw
 3WMnIkS3PRnj0yTg0CKhOaQ1uw5EBIc3PW/sXVi3X9gdCONjGW1tIZ1iH4EvPMGZ
 4YS943FJglGa0YDgZr+A==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcv0n6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 16:25:45 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-847e2926d94so100979a34.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747144; cv=none;
 d=google.com; s=arc-20260327;
 b=fcxH5aBaliB/ZVsG+D5AW0zEW19XlPxsyIOMv3nMpjEq0lWtM8SuE3+GQCOzRocfOR
 3p8tWQEjaX6w+sr/DqVwBJEEosclgUBhBYcb44TlYfVWVp4nR4ZAGcpPKLvzsR8ri7V1
 oFtuLFP3ue/G/j0NJMlQHfS5zSBDmnVVDVKHuBfnL7d2ogd0liyxX25RmZ/46SWk3a31
 H4+djGwl/XdOD9zFMvIjkwalHi3vw/zG2WrMZW3LBfu28mRT81LulHO4u4Cg4UoF/D0d
 s3+uscgz8j4YjivKyAyr46vvkZJRfsaQ/TmP9YWCIdkpSPJ0mE8fOrMPSvL0EjMbD/2m
 ThWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
 fh=I6FA66Kt67QLqS+qhyJlPpEaVzzHD3oLXX3VOCocTew=;
 b=blyWjiPEsjmGGimuo7jay5DGxR5AdBuN2aZPkHjJh1376rNRqQra47k+WqnyItBhzP
 MDfRvHlyJgSzc2dkMzRtVX3ruD7ZJR1LiLsTqq6LVT0mTfCw1HTo6hQqIxLZeNzjs/sl
 Q7bZ9rXqWj5ayMTOmTzQ2UEgd3eS8h9PHxWzW/07XgYcE1S3sAS6sgxmSmwNlLDMEzOy
 Wk0A+GUT3Vz5tw7RyvGEGuPW4N1LgaLPxCmw+nen6uZMyorMb0LTFyEfTtsE/Ndi6Tsm
 Ocw8Rw6IVowZwqRBgoP1bs0hkih+P9STGQcoQIlyAb2eGpkYQA367HhqOH9Q/K7Y1Zfc
 aOSA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796747144; x=1797351944;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
 b=g89v6SsKeshrVytkSfjJgIhVs7tLyB4mhixCnMcZ2WrU7wyt06Sw1NpFJ+C7yUgcCh
 lN7XDjBAdWY+IdVIy6wgfCbBXqnzU5eqRu7IrZZW85a9QDHhW5kuI+69g8SOtL49G2Bj
 6HPvJlfYfBLWc+NakXwy1XieyKGMSZpgDPJiopebo/QCnF11BiummmqML0ZmjVzh1vcs
 L5VrO/vBFDPu18WrA+uYcpGf8OdVQxnsePD1zIXF56e4a3ioyV6updqvlRU4gOktnuJh
 4+VR5wz+EFl8tWxrHGW/ZFbmEXskqFZOtilgB9c7wGTIXlqHPy18xjP5tK2Mn5k91QL+
 77Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747144; x=1797351944;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
 b=1O06cLsPzezO7iHxMSfXtlyehesb8bnkk4qEgTFhdo2p55rRhQ59J+MwBVeOyKZY5O
 gJQ3RdSszM5aR5EtgLeaCqqgDWP6zKYaWvBMHb5fqQlFML3ba9J0CVPCKy9YTZcc/QJk
 Qy6dheJ8MLTeOPIPd9rIXRY4bbep5gIcDoZO1enyxE4N4uC5/92GPo7xbs0NpNxYPqPj
 jzjJeis2EY3F9B/hd1JC3YEzIiHHdWgv7pGm4B3qBDjdMf25ebua1aphpDdWIa/w3qVC
 OglL/RLADPpGF949h1XpyMNucBKk2uqx0dhzqP/T2C+t/xqaXaxL1eTohH6Nq5xBBEqt
 ckmA==
X-Forwarded-Encrypted: i=1;
 AL+hErEE8iz/ZotpecOTUykrTmYcjF1bjubneqhjTFsTDiZK/xVJDHM7T4Vhs7bSlqAoCksmjup9mEfG98I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ApSSNyaAkBaWGo5nV26Nu4F2555rbZvz2dqHfqZ1MKdnHmH18
 kOu6f3D7e8ZslsPw1We+zAdBCgtqmW7C8SMjVRRkhBMy85vhXjuj2FrwVoB8CsYEvN4+AsfSpqx
 28hNUdd/ZPiwALe/0HsJz6jhDoClLKjp6HpF0z0Ck9Tagf8SzZ6F5z9dWmeTBwMhGjkQc60bC+9
 do8QgCvWBClKZ4yqYiiI/p7aR0KeOtcT71Be98jA8ZJ2HPnw==
X-Gm-Gg: AZFdTZfpxZS0mXfkL0Vniz3ez8JeF0ezCOqvYGA/r2gs3uCzf1ap/kWJtxuVXLBTEQB
 63zOHOOIbXtid+XJbEG7fyxQiL5vOEk7W/FNNRykEVmAbT0102C1fwTHgCJnrGjW2A+HyOEuxq6
 393NSMstwpD+TMfYEax0dJFI3Alo7nsT4Qh+f5wWOKCevAojLCL2XIgkURpeLRANjSIdGe/v2A9
 FT1UApngeKAyXA3ozyCTA==
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id
 46e09a7af769-863f89a4761mr15064536a34.11.1796747144372; 
 Tue, 08 Dec 2026 08:25:44 -0800 (PST)
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id
 46e09a7af769-863f89a4761mr15064507a34.11.1796747143914; Tue, 08 Dec 2026
 08:25:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
In-Reply-To: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 08:25:31 -0800
X-Gm-Features: Aa3M54otMxGgMbtzFrmseVAm8DWSW8BKaPYTALJ0RNtqRWWnSJJyD5pJ-IzPWmg
Message-ID: <CACSVV02ys240rvG1qTHd_++sHxAj=evoOKB+PrXb6e3fSvcmBg@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: propagate deferred probe from GPU regulator
 lookups
To: devopenm@proton.me
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b182f89 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=fiv7Q-nWmPEJtBAxR38A:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: unhif4y0hql9ixzeENCw36oC8_9pSfH1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfXxg/ztFd+scrF
 uwOs20pGuKlQhW82reKX6QEVd+13v6SwwcYu9CVwl9NpAj9iAw3T1PgL4mZwCnp/np0DfVvZVW8
 Fmt9hj0HfJiZasn/pd7LIvaE4G4QdvEKFzHsu99kWDArE13uMg6Wj3i7+Qk2gVuRHAVuo3nSbJl
 eq/hFiJDdU80TZMqu0xy4d/J4mbjRI//PMFrBow+sYqZOerL8Il8ki6275EfiPy5yRjq780K3vT
 9SvhMbdMYjBXQImWDScOEkBd/AsZAUvz0jxTmqvjbDbcDfBr4L/yW+AASP25EYp41ut6LE2plEs
 y6WqTV2b1YNFVPnUzzdn/jleinmA+Frmypesbrs/CS3m1sVQCG7eOKfw9hsOx7CwwHvCS5GCpqJ
 NhkNszHaF+k82JZ99ijJomwrsNh6mvOGCnj3hUbA6dmg8nvtKcWgg0OKEwHRtbzM0v1CdZXrU+H
 d2iCVTjO6StfezDaAww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX1pABDyVwrzZk
 IuRzcTRj3xnAzq1kYlqh+gMRR5llK8bdxATGCP+x0k5LNEkctCOC0wLpC8TV00pmyyyL+d5K09a
 wlUHxZ0lbR6FDyDt4FSZUnuDPsFINM4=
X-Proofpoint-GUID: unhif4y0hql9ixzeENCw36oC8_9pSfH1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080058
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:31=E2=80=AFAM Devon Openheim via B4 Relay
<devnull+devopenm.proton.me@kernel.org> wrote:
>
> From: Devon Openheim <devopenm@proton.me>
>
> msm_gpu_init() treats every regulator lookup failure as "supply not
> described" and clears the pointer. This also hides -EPROBE_DEFER, so a
> GPU whose regulator provider has not probed yet never retries and runs
> without its supplies.
>
> Look the regulators up with devm_regulator_get_optional(), which returns
> -ENODEV when the supply is genuinely absent, and only clear the pointer
> for that case; propagate any other error. Both supplies are optional in
> the binding. This also avoids the dummy regulator that
> devm_regulator_get() installs for a missing supply.
>
> On motorola-montana (MSM8937, Adreno 505) neither vdd nor vddcx is
> described in the GPU node: the GPU now probes without dummy regulator
> warnings, and devfreq still scales between 192 MHz and 450 MHz.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/gpu/drm/msm/msm_gpu.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 831911904..a8b80c6e7 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -956,15 +956,23 @@ int msm_gpu_init(struct drm_device *drm, struct pla=
tform_device *pdev,
>                 gpu->ebi1_clk =3D NULL;
>
>         /* Acquire regulators: */
> -       gpu->gpu_reg =3D devm_regulator_get(&pdev->dev, "vdd");
> +       gpu->gpu_reg =3D devm_regulator_get_optional(&pdev->dev, "vdd");
>         DBG("gpu_reg: %p", gpu->gpu_reg);
> -       if (IS_ERR(gpu->gpu_reg))
> +       if (IS_ERR(gpu->gpu_reg)) {
> +               ret =3D PTR_ERR(gpu->gpu_reg);
>                 gpu->gpu_reg =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }
>
> -       gpu->gpu_cx =3D devm_regulator_get(&pdev->dev, "vddcx");
> +       gpu->gpu_cx =3D devm_regulator_get_optional(&pdev->dev, "vddcx");
>         DBG("gpu_cx: %p", gpu->gpu_cx);
> -       if (IS_ERR(gpu->gpu_cx))
> +       if (IS_ERR(gpu->gpu_cx)) {
> +               ret =3D PTR_ERR(gpu->gpu_cx);
>                 gpu->gpu_cx =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }

tbh, I think we could just rip out the regulator stuff.  It pre-dates
genpd, to when power supplies were modeled as regulators.  Which I
don't think was ever upstream?

BR,
-R

>
>         platform_set_drvdata(pdev, &gpu->adreno_smmu);
>
>
> ---
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> change-id: 20261208-msm-gpu-defer-926885fd3407
>
> Best regards,
> --
> Devon Openheim <devopenm@proton.me>
>
>
