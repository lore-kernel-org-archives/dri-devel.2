Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05342606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnlr/uWi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzZ0W0k+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6421810E190;
	Wed, 16 Dec 2026 18:20:48 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84C4710E190
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:20:37 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGH50BU450613
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=; b=Pn
 lr/uWilkGcYTg92LWD32NE6ie7JLZ93euX0Sysr8r1UCs5wQ8iv4VR6lgbojtt3z
 79ccII0Pkm6WIuhurU5fa/lHMVigcKg+g+Z7Iqqt/qWUJZMc8RsZ0SkIkrkADYRA
 TYU54gnMIICyRHLbOJxRvKdRAb40fx14gX/ktdz6aWgKcfIDja1jcoOPCaV9lKR+
 etp+j1JRzP1CiCSzC2bvUy45pO6yYsLTH5Q0HOmNb14+BONP3W3Y8zFDRcLyMKx6
 yXlPvnriNO2jcpAY4uLLb2kmqCueQVEVd7yEQ1ZE0B+mbZT4zth9Qda5W47wsYc3
 Lb6C4ZdDHHXPmZBjwvNg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxgbam-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:20:37 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-864cf42b571so1735419a34.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:20:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797445236; cv=none;
 d=google.com; s=arc-20260327;
 b=e9TrHY9B7uRxb5U7xs3HaoqK7dawSB7I2H+eiB1E7iqfVRc1bT37D2fyo69QGLMHSM
 QLj7TC27DfYmKoB9nIDdqKwnggTo3DcGrddEDk9b4i2PqB2zeHm5JDRGpcKupiBcKbE+
 zzmjNPwr8Auesom8g5Toxo8B/qLgsGKU/NBFWrLfGgr6LfUxONjxn9pnJdX2SPl8iYAD
 S4tH5wCPM6mtjslPwE03f1pykdCW21yri6Iu7IZhNvE8PuhZgbEzxiN8ffw1R0j6tmqW
 xrHV78WFCF5fx3lpu7FZfUXdF+UVzLgCSBGUsWVA61LFwA5/Hjxn0+BztGFjSqe3bv4i
 //1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
 fh=2bEUnzIqF1C0qIuD+rUli7YQhdc5tVwqb4C8SKbZFEY=;
 b=YZjsmFqT9dy22aqkXpBLLNSgLs9oO+EYVqOONV7e0cge6A/MxNIhoMotFDTN4C9VwD
 WbinNIDrMxPhWSuOm0zzv8znvIzbZfkv8t0idxRThWK+SmuX9Ix7H4O8kQwWRd9gWvG9
 UirlaTz0Dn8gN/hTFZJgtk7soOJWf5zn6x3ZBjJriskj3s910DW8FMYkI2AndKj3QluN
 79ohQyX7oC59OejWquUU460jby4vO1T80jCjcw5vQmMl4LBlxxSD65c1CVyKl8wZwQwg
 sEr+rfPXDn5+ECJETTu/J4d1KrepnGorld/jwE5CAivB/MxosJ53GxA7zXslwMMUK+TM
 cfWg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445236; x=1798050036;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
 b=BzZ0W0k+dfAdECKG5H+EVSidSQmpB5f11eA3NC3vOYdylaZ7N1ub/RfE6XyLYyp9or
 cRTxD7utvklH07QurLr5jZjqQaXdy8WK7OYoQTVQ18m9WeTMs39UvzRwo8OmJ47a07BE
 3AG1oQJl2wSQ9se49gc0XCsdwMMThHEesP3DG9QsTbpo54qeOs/vJd9E7rZ+4pE4GJx5
 57WREeVR1IFoprBD60g6HK91N1KSrtu7iZzfX2wF364LNt4lZcwX7AEWB2Ij8Zuis+jP
 fK8iW3T9McKfhaS+mFRy8Piw67QVcuF8nIRtR9DgMtkSfF8P0EvwvyXT5xaZLEDTTqhW
 jW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445236; x=1798050036;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
 b=n7eQGVNxbIt3BuH8HJWBvGm/gB2mvNk4SlyYs2dYvFPUYOayM6M/tfSnP/mDPwqyVu
 I2StrTVkXHzRIpN90LQAFY1Pg6kQkIzz8UNBpXnvp3EwDqjk+lqUL98781MDRiSIavCX
 HmdaeMbERtbd8E4DZjFYyhPD0Mn76utTPjuDZlXqNlolf/vyV+YiSpc6JneM4EaMx8O1
 QSuD4Ek6qCrpcOQz7i0gFPdW8AJB30MTVN3s14Llu7LcorQriI5coeAC6Wx+0/JSijg+
 YrSwBpx58WONcpRnbCAgvYV4uY+GegZRY/1NQM48I28RLpmwsIXVCHysu2WW3mzzdQvN
 QWWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHqP+2WLbAfAobTQFq1HnsBBBxUghl//xLV16vgfH4jyFdOylIKYU7RNtjDxqoSE/VGk0WSo/USbQk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGI0jueJTMxND1MrNhKPOei0PDCjz1Diqwh4+ItQav9u7SPZe1A
 3G/vPy+bfPD+vcjoaMtRcviKdVBd3FnzIpKOTrYfrKdsu3hNkItAbF/QOvUKPorfkFzDchVq/0R
 ebCqkuaKBOOMRJc9+DjQuH6a0s5f9i3/rXgCXDbWGn3J8rME9r8vn3zx74DkmHJlRhSS0b+0eGP
 sddZcXKRwFjJcF8gmGms4buMJ6N36M2ORyuCrTisqG3Fo5qQ==
X-Gm-Gg: AZFdTZfKRS37zEnHX8nra3QIdIXyNZLLL9KW7NIWMznjmXHvacX+Y/rlvgKv0xl1hBM
 Hos8o/dLNzD1keYIklpFgxYDmLLQ9WD9DhJJt5Zc67DTwOlWMD9sgoYNrPiGupZbNg8BRUyrdqY
 0lbcX/Rz5qqdum8Gr7CEM5BmMhUifAZYMWY99frE/BcKxDcq/r1DBJo0kQvxml29GmtFYgaWmzE
 jJNVUv9TyK9693GF0QVmN3uE8JKky3a
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id
 006d021491bc7-71f690b4987mr2514229eaf.48.1797445235937; 
 Wed, 16 Dec 2026 10:20:35 -0800 (PST)
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id
 006d021491bc7-71f690b4987mr2514204eaf.48.1797445235515; Wed, 16 Dec 2026
 10:20:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:20:23 -0800
X-Gm-Features: Aa3M54osQtvm2Mqq-uOWys9GlvO7-1plcE4xmv95-3j0ioeqzX2f5ydmmn9OFmc
Message-ID: <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: Connor Abbott <cwabbott0@gmail.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Dvbdyq9MB0PKdn7hZz3BNBYX8YjuvgIX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfXylvjqCUo9ngN
 gWXnjiOiiI3QPX6/coXWESyGraFQpkFkcAZeKlJ68ZyYhTCHup7auQDnfk1WCY/QAzQQ4NwmSoZ
 3yCRIjask2ND4I7bAXW1HhPAin1Vg3I=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22d675 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8 a=uYXktbFbm_wOVjkEdWQA:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX98JFvC9tndxj
 kMs3MPMpjbiSzlyBEtCVPrBtWRCSWimmmkx1cV4cVa4sYgAgHSho9BfDohn0Exz+8VGbbsqZgNY
 OCl3QIb0qgFXBzbkX79/ZWDRPfB79ujf3hLXgRcR4R03k8uIoH6L8c4HYQKFSoq/M3oDUW9gs+W
 mPKxJMmBHdw4hZq7q/mmcjE5HK1YAVHqCUDxOnD4VZMSWMFO3402bGv+BtQuQup5uNSIx9zfFKn
 NHoF3dc8w9OgiY+cErQ4ZZUQtPTi8NzJ8qq5RRRMMCDMEvtoN9BUC12oxQCPxfJcvlGjzK1CCmC
 9AyX+YgdlkTX7tlTxUl0Qw2vHw5cSJ9yJm+nDJAwcyUPvrULDZotr6vGVgl26H45QplFtpGznhE
 xr3FpeQCbyTGfb9n/bkgYD1aaITMDbjuHPmUoNKpx0OuJulnbKNZ7WvIJAxifWaMrUFl3afTRrA
 TwdYxrFeK754GOjgUTw==
X-Proofpoint-ORIG-GUID: Dvbdyq9MB0PKdn7hZz3BNBYX8YjuvgIX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073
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

On Wed, Dec 16, 2026 at 9:57=E2=80=AFAM Connor Abbott <cwabbott0@gmail.com>=
 wrote:
>
> We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
> accidentally relies on us returning the wrong value on some a7xx GPUs.
> Instead we have to create a new parameter and migrate everything over to
> it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
> truth for GPUs where Mesa doesn't rely on it being broken.
>
> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> ---
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
>  include/uapi/drm/msm_drm.h              |  1 +
>  2 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index 2c0f4d4dad91..9e31cb88f2b9 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct ms=
m_context *ctx,
>                 *value =3D adreno_gpu->gmem;
>                 return 0;
>         case MSM_PARAM_GMEM_BASE:
> +               /*
> +                * This is wrong! However it is kept for backwards
> +                * compatibility with (broken) old userspace. Older Mesa =
relies
> +                * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but th=
e
> +                * actual value is non-zero for some A7xx. It still relie=
s on
> +                * it being correct up on A6XX_GEN1 through A6XX_GEN2, so=
 still
> +                * return the correct value there.
> +                */
>                 if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> -                       *value =3D SZ_64M;
> +                       *value =3D adreno_gpu->gmem_base;
>                 else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
>                         *value =3D 0;
>                 else
> -                       *value =3D 0x100000;
> +                       *value =3D adreno_gpu->gmem_base;
> +               return 0;
> +       case MSM_PARAM_GMEM_BASE_V2:
> +               *value =3D adreno_gpu->gmem_base;
>                 return 0;
>         case MSM_PARAM_CHIP_ID:
>                 *value =3D adreno_gpu->chip_id;
> diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> index 3d363f12f66a..d48db0f5085b 100644
> --- a/include/uapi/drm/msm_drm.h
> +++ b/include/uapi/drm/msm_drm.h
> @@ -118,6 +118,7 @@ struct drm_msm_timespec {
>   */
>  #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
>  #define MSM_PARAM_AQE       0x17  /* RO */
> +#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */

So, the primary important thing for uabi is the abi part.. meaning it
isn't unpossible to rename things (with or without backwards compat
#define) if that makes things clearer.  Like SAMPLER_BASE vs UCHE_BASE
or something along those lines.

BR,
-R

>
>  /* For backwards compat.  The original support for preemption was based =
on
>   * a single ring per priority level so # of priority levels equals the #
>
> --
> 2.55.0
>
