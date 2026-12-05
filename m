Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231B1606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 15:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zv+fG72S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R57Gq8nW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D4EF10ECFB;
	Sat,  5 Dec 2026 15:18:02 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59D7510ECF3
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:17:51 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5D6fLS3498829
 for <dri-devel@lists.freedesktop.org>; Sat, 5 Dec 2026 15:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=; b=Zv
 +fG72S702XRR9B+HWzKwVZKPdcse/JNbyKmF3DTKu0nGot1aBGs4w/A2hI56KtXz
 H6O/cxwE4c2Omq6qhReX/VgxemAHIygihkPki9zDZyeLYF9pCjdigDtvFv10tlCU
 z9Qpi17ifJ/ILONGHM356ztmeC/Eh09XxWQVQzf4cGPWJyAH22BYHFV/5AiPiMhT
 z6FAmg4twJuK5Qyl6FQlJnTCRZB3t+FkgRde0+aIWiNfcDwVDRvtNwoGxIH0A8ze
 Shg9ML4rT1fZ8TVSAloV/NBrnfYT6uxiSVcK9jrIy06BMxQF65wDeGob9aIZeWag
 xPTZOy4MmVxut15Xn7kg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr17w2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 15:17:49 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-49e379ab077so1907960fac.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 07:17:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796483869; cv=none;
 d=google.com; s=arc-20260327;
 b=icLlHlcMZbQiOoufRExsi5UXAaZ4h6NAGrZcrgXsG4SSElq9gsQ77kwilwiXj/K9/q
 hI7HiJxOiSp/0yohm+5qJv7QNs4vdmR0BrB8HSvuri1XRHy6NBXz7EpfsECaZTvQz0qM
 mMWXkTLPAI3GCyUlDbFIm+dch3HLocoOuKLBWKfbXmZgh325iobQXiAUabIsW3B0b+83
 piGehWaxAYHbUOOWbtLiah3OuFYENIXxgd5anZ4PUvAeAecOCrh03yrJUo12slPVRts5
 vZTG8qliizzbB75pHjLenxJLu1grLnh+/n0LiqjZ9T3VqkNDdGX7f5hjU4eE8KthSgoF
 V0zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
 fh=/40Q+jsTxq/xK0Tu7Bp1Ec0taTCHtTLT1uhI9AVoDus=;
 b=S7Sxl/jyePenCGoYmOQOlLQKJtpMOBYGJ68Pf3yP325FJAQBBgjjwhw8pKm2y1kVq0
 FO41a0odME3LRZdqoMEBvuY174L00iVQ/j8lMXz9Zuge4Umhiz0EyyjuAifUd1F58TbB
 BNZU9BcjI249eM6vqWUj4VDIaFTI57LYVSmBxqX7Srp9CE3shNs4Cd/TwQ7bArcUgf/U
 /LtLcUstMqvreuNkS0yyBvybpqjauZe8YIu5BTF++3CZZkfC+46pyONSahi2tnXu7f/0
 c3dq0181nyZrGhVcElfe0bgbQROhD2nrk+bg7felqugdLgIrGXYmbuzhYip7sHoXntAI
 WmRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796483869; x=1797088669;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
 b=R57Gq8nW6GXo3UIamGVuBnO+BSjWyFSvBZUE6fvks+hB7rfF2gTm4OvPW97FZtyiW0
 GszFA2L9YG1mh325/4KdOjCpn5IkUUqfF2UVAr+sZDbRc46e+7TRCaGOT66BxuHBYOdb
 vObY9v+fT92UTy6D35VDj0bLQCio7PPOnfye3Mhrh7vVwR8Ru6/WgGLG9hjvwfwvY0Np
 8akTskXoxu7kc5GKHwtvnLskBIwZOTCJ7dzXl6vDQQBZztUD+PNFiX+KgL7qPaMuH3HB
 iAfT4mCUfgrEYGegzn97yNS/nqXj0sGNIwjY8B8Dn5us6vWcNYY6cg0mFIjpRILJyArm
 iHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483869; x=1797088669;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dFmJF0GLV+lXPkR0RpwM1/TVHyUG8j9jAZqZkgI8N2w=;
 b=TNqK9qNIqvWUCc+5GkczERVUtk1uTnQQvmKLqZAyJsphiyS7tO1VkUerb0jGl6YCt5
 4HmAG9NtweB2M/2XSGVVicrZNlZVWL9W60Xj3wdwCMdiEhU0pXwbjDbwdMFVVUTaucSI
 Xc5M2spaLY07vNKl+Q42N2kz8aSmAvmGJRe3EzGWwgdAF+Thh3eZrLa/L1wcTZp+o5zK
 +9xUCnfdNqz9yEKPAwbNIxjXob2g/0qSMH+HMsBWGtME7DLyywuiU4cync6kUery21mG
 t0fWOw1G4N5cHIvtvCJgw5jFsoEHhkHPFgVpE4f9c6HQSMJvU2jkhsCbZqL0vi7kKY7w
 eePg==
X-Forwarded-Encrypted: i=1;
 AL+hErHRXkqeprS++ruaCZlbIAHNE07GbJE2Bjw8+558NJpKpuHi9W1IuTJw0oK/bKvEhSO8Mp8+PBGsz68=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFjAemG4lzt2WfZAkN5P0wpDlQCg1mn7lWBG65jtelhbEN1cX5t
 qCb262RPFtynkYpgT3w1ovi1AvsxvQhmvXgsvCDrADoAcXHaPm+DSuP0LbL+21Ye6cp0b6YQxb9
 KG0vKkTz6VG0w2LKawvepQhfC9CZL7iilZL6bh8G9ds52Jrg0G7uZRSPgC+v9brC27M6mDu82Gm
 X8FQL0u+Zc/wwZ1+4TazmiaoF5uknRnPhm6AglqN69uAnOZw==
X-Gm-Gg: AZFdTZee33EkD0Hid5DNxQRLaPIW60ZXpoou9XJYkm3bPyznZkjWhhdH0zPbOihyNw7
 Vq1mmATEMxoIcEg7f6lcMNOXV46Uwlo22xk3oaYyl6kGHeMAorHXLcVIkI+u9rJFmBAFvUN8b5S
 MwPUdJHzQM+3HefCoDBA4+vbjMS89MMgKtx69eQtxOdCTSBy+qQzLstHPnnvKgELyrO7TslIIDK
 tRMbzVBzCQk3p5LAsMJOQ==
X-Received: by 2002:a05:6870:31a9:b0:4bc:cac9:2aaf with SMTP id
 586e51a60fabf-4e3d5d356a0mr4431385fac.19.1796483869152; 
 Sat, 05 Dec 2026 07:17:49 -0800 (PST)
X-Received: by 2002:a05:6870:31a9:b0:4bc:cac9:2aaf with SMTP id
 586e51a60fabf-4e3d5d356a0mr4431368fac.19.1796483868600; Sat, 05 Dec 2026
 07:17:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com>
In-Reply-To: <20261106-preemption_aware_hangcheck-v3-1-852acf72102c@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 07:17:37 -0800
X-Gm-Features: Aa3M54qi9VIEZZndNsVNUQvJg6x1fmChMkbOvyqkGLCnNgd5wcJY0dx9oKEDkxU
Message-ID: <CACSVV001OA1S0JLCovxzJTDZe=akV+iqUuhwf2XrPN3OXP2_0g@mail.gmail.com>
Subject: Re: [PATCH v3] drm/msm: preemption aware hangcheck
To: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 7EfkJDLmnbN9laomDuH9lfgra4zGsylr
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b142b1e cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8 a=1SCuDXUzBmRLjJoZ0KQA:9
 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2MCBTYWx0ZWRfX12HKoiUbZwZr
 CuYjzaSSGrFSk/1yfKo0bsAAfH5FvV9HiNPk0dO+8JNR8UjD8yYeevhpe0e1SAnK9AlngNcVTnk
 RjVyg3ZVozXw3K0GvOIi+kkeUhVHCPPQ7GLTlG0qcRn/G4TY2NCwti+5hDp8XryotaW2qAgYJ9C
 0VFEB4smhJtiQ0xdtQBcT/qC2ubpbsGIVBiJDexi9eMz1c4hjEtU8vK4pefUFFOY2ppoN3Ye+Gh
 56owKCqilDZ1EiA1N7yElADFeysRX/6rZaSbu5Uterc/4O3yVI0UD/4XPNkggGUhBaRa/hVwOce
 fLyVmIMRlpgiCvWg7RY9XWt7+61MkNXa2JIlt5otJb6cQaGB/RbKs6h9lyT41HxR4KFiDuRGKkH
 HjzRqO7V7qZxm8RADEOisW/86fcUu2VjgUOolsfxbrwQyolVgq6QkDrG/GurQlxQUjKRYvk3xgU
 LXDaG54mz6ydk4rSMYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2MCBTYWx0ZWRfX1+qG4jil0Gx2
 zdjih72vGURIrnSRDYBRbQZqESJQB5u6bBLFZunPS26RfXYep64cK6Q46zI0Cxnrl+7X6rrk55A
 CJuNkGN1nDeuL6Ud06dUKTREloER/bw=
X-Proofpoint-GUID: 7EfkJDLmnbN9laomDuH9lfgra4zGsylr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050060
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

On Fri, Nov 6, 2026 at 8:46=E2=80=AFAM Anna Maniscalco
<anna.maniscalco2000@gmail.com> wrote:
>
> Rework hangcheck code to work well toghether with preemption.
>
> Track the time a job has spent in a ring by storing timestamps of the
> `CP_ALWAYS_ON_CONTEXT` register at the beginning of a job and when
> switching rings as well as reading it back if the ring is currently
> active.
>
> Signed-off-by: Anna Maniscalco <anna.maniscalco2000@gmail.com>
> ---
> Ever since we added support for preemption hangcheck has been somewhat
> broken as it is not aware of multiple rings.
>
> In some cases it might not recognize that one ring is stuck if the gpu
> switches in and out of it.
>
> depends on https://lore.kernel.org/linux-arm-msm/20261102190010.720443-1-=
robin.clark@oss.qualcomm.com
> ---
> Changes in v3:
> - Addressed sashiko's feedback
> - Rebased on reworked IFPC disable series
> - Link to v2: https://patch.msgid.link/20261029-preemption_aware_hangchec=
k-v2-1-be0056e1f02d@gmail.com
>
> Changes in v2:
> - Various fixes
> - Fix interaction with IFPC by using OOB vote
> - Link to v1: https://lore.kernel.org/r/20250911-preemption_aware_hangche=
ck-v1-0-974819876819@gmail.com
>
> To: Rob Clark <robin.clark@oss.qualcomm.com>
> To: Sean Paul <sean@poorly.run>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> To: Dmitry Baryshkov <lumag@kernel.org>
> To: Abhinav Kumar <abhinav.kumar@linux.dev>
> To: Jessica Zhang <jesszhan0024@gmail.com>
> To: Marijn Suijten <marijn.suijten@somainline.org>
> To: David Airlie <airlied@gmail.com>
> To: Simona Vetter <simona@ffwll.ch>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: dri-devel@lists.freedesktop.org
> Cc: freedreno@lists.freedesktop.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +--
>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +---
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 54 +++++++++++++++++++++++--=
----
>  drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  1 +
>  drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 32 +++++++++++++-----
>  drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 ++-----
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c   |  3 +-
>  drivers/gpu/drm/msm/msm_gpu.c             | 56 ++++++++++++++++++++++++-=
------
>  drivers/gpu/drm/msm/msm_gpu.h             | 11 ++++++
>  drivers/gpu/drm/msm/msm_ringbuffer.h      | 10 ++++++
>  10 files changed, 140 insertions(+), 50 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a5xx_gpu.c
> index 16c7335c4b1f..8800352455df 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> @@ -1251,10 +1251,7 @@ static void a5xx_fault_detect_irq(struct msm_gpu *=
gpu)
>                 gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
>                 gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ));
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  #define RBBM_ERROR_MASK \
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index bba5468db42e..bcbe1b949217 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -28,11 +28,7 @@ static void a6xx_gmu_fault(struct a6xx_gmu *gmu)
>         /* FIXME: add a banner here */
>         gmu->hung =3D true;
>
> -       /* Turn off the hangcheck timer while we are resetting */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       /* Queue the GPU handler because we need to treat this as a recov=
ery */
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static irqreturn_t a6xx_gmu_irq(int irq, void *data)
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 773c1727dd31..179e42119307 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -519,6 +519,9 @@ static void a7xx_submit(struct msm_gpu *gpu, struct m=
sm_gem_submit *submit)
>         get_stats_counter(ring, rbbm_perfctr_cp0, rbmemptr_stats(ring, in=
dex, cpcycles_start));
>         get_stats_counter(ring, cp_always_on_context, rbmemptr_stats(ring=
, index, alwayson_start));
>
> +       get_stats_counter(ring, cp_always_on_context,
> +               rbmemptr(ring, last_job_start_ctx));
> +
>         OUT_PKT7(ring, CP_THREAD_CONTROL, 1);
>         OUT_RING(ring, CP_SET_THREAD_BOTH);
>
> @@ -1474,8 +1477,11 @@ static int hw_init(struct msm_gpu *gpu)
>         /* Always come up on rb 0 */
>         a6xx_gpu->cur_ring =3D gpu->rb[0];
>
> -       for (i =3D 0; i < gpu->nr_rings; i++)
> +       for (i =3D 0; i < gpu->nr_rings; i++) {
>                 gpu->rb[i]->cur_ctx_seqno =3D 0;
> +               gpu->rb[i]->memptrs->last_job_start_ctx =3D 0;
> +               gpu->rb[i]->memptrs->last_active_ctxcycles =3D 0;
> +       }
>
>         /* Enable the SQE_to start the CP engine */
>         gpu_write(gpu, REG_A6XX_CP_SQE_CNTL, 1);
> @@ -1838,13 +1844,10 @@ static void a6xx_fault_detect_irq(struct msm_gpu =
*gpu)
>                 gpu_read64(gpu, REG_A6XX_CP_IB2_BASE),
>                 gpu_read(gpu, REG_A6XX_CP_IB2_REM_SIZE));
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
>         /* Turn off interrupts to avoid triggering recovery again */
>         gpu_write(gpu, REG_A6XX_RBBM_INT_0_MASK, 0);
>
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
> @@ -1861,11 +1864,8 @@ static void a7xx_sw_fuse_violation_irq(struct msm_=
gpu *gpu)
>          * to legacy blending.
>          */
>         if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
> -                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
> -               timer_delete(&gpu->hangcheck_timer);
> -
> -               kthread_queue_work(gpu->worker, &gpu->recover_work);
> -       }
> +                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
> +               msm_trigger_recovery(gpu);
>  }
>
>  static void a6xx_gpu_keepalive_vote(struct msm_gpu *gpu, bool on)
> @@ -2293,6 +2293,39 @@ static u64 a6xx_get_timestamp(struct msm_gpu *gpu)
>         return gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_COUNTER);
>  }
>
> +static int a6xx_get_ctx_timestamp(struct msm_ringbuffer *ring, uint64_t =
*value)
> +{
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> +       struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> +       int ret =3D 0;
> +
> +       /* Inhibit IFPC while accessing registers: */
> +       guard(ifpc_disable)(gpu);
> +
> +       /*
> +        * a6xx_gmu_set_oob cannot be called while holding a spinlock.
> +        * Limit the scope.
> +        */

I think this comment is left over from an earlier version?

> +       if (gpu->nr_rings =3D=3D 1) {
> +               guard(spinlock_irqsave)(&a6xx_gpu->eval_lock);
> +
> +               /*
> +                * Make sure the GMU keeps the GPU on while we read the r=
egister
> +                *
> +                * This should normally not be waking up the gpu since th=
e
> +                * hangcheck timer shouldn't fire when the gpu is idle.
> +                */
> +               if (a6xx_in_preempt(a6xx_gpu) || ring !=3D a6xx_gpu->cur_=
ring)
> +                       return -EBUSY;

ig the `if (gpu_nr_rings)` part is inverted?  Otherwise the reset of
this doesn't make sense

> +
> +               *value =3D gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_CONTEXT)=
;
> +       } else
> +               *value =3D gpu_read64(gpu, REG_A6XX_CP_ALWAYS_ON_CONTEXT)=
;
> +
> +       return ret;
> +}
> +
>  static struct msm_ringbuffer *a6xx_active_ring(struct msm_gpu *gpu)
>  {
>         struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> @@ -2892,6 +2925,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs =3D {
>                 .progress =3D a6xx_progress,
>                 .ifpc_update =3D a6xx_gmu_ifpc_update,
>                 .perfcntr_configure =3D a6xx_perfcntr_configure,
> +               .get_ctx_timestamp =3D a6xx_get_ctx_timestamp,
>         },
>         .init =3D a6xx_gpu_init,
>         .get_timestamp =3D a6xx_gmu_get_timestamp,
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.h
> index c0d7ca0969e1..36cf6d7f3d44 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> @@ -105,6 +105,7 @@ struct a6xx_gpu {
>         struct drm_gem_object *preempt_postamble_bo;
>         void *preempt_postamble_ptr;
>         uint64_t preempt_postamble_iova;
> +       uint64_t preempt_postamble_cntreset_end;
>         uint64_t preempt_postamble_len;
>         bool postamble_enabled;
>
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/=
msm/adreno/a6xx_preempt.c
> index 1e599d4ddea1..e85a4d0e9257 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> @@ -21,14 +21,18 @@ static void a6xx_preempt_timer(struct timer_list *t)
>                 return;
>
>         dev_err(dev->dev, "%s: preemption timed out\n", gpu->name);
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
> -static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu)
> +static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu, struct =
msm_ringbuffer *ring)
>  {
>         u32 *postamble =3D a6xx_gpu->preempt_postamble_ptr;
> +       uint64_t last_active_ctxcycles =3D 0;
>         u32 count =3D 0;
>
> +       if (ring)
> +               last_active_ctxcycles =3D rbmemptr(ring, last_active_ctxc=
ycles);
> +
>         postamble[count++] =3D PKT7(CP_REG_RMW, 3);
>         postamble[count++] =3D REG_A6XX_RBBM_PERFCTR_SRAM_INIT_CMD;
>         postamble[count++] =3D 0;
> @@ -43,6 +47,17 @@ static void preempt_prepare_postamble(struct a6xx_gpu =
*a6xx_gpu)
>         postamble[count++] =3D CP_WAIT_REG_MEM_4_MASK(0x1);
>         postamble[count++] =3D CP_WAIT_REG_MEM_5_DELAY_LOOP_CYCLES(0);
>
> +       a6xx_gpu->preempt_postamble_cntreset_end =3D count;
> +
> +       if (last_active_ctxcycles) {
> +               postamble[count++] =3D PKT7(ring ? CP_REG_TO_MEM : CP_NOP=
, 3);
> +               postamble[count++] =3D CP_REG_TO_MEM_0_REG(REG_A6XX_CP_AL=
WAYS_ON_CONTEXT) |
> +                       CP_REG_TO_MEM_0_CNT(2) |
> +                       CP_REG_TO_MEM_0_IS_64B;
> +               postamble[count++] =3D lower_32_bits(last_active_ctxcycle=
s);
> +               postamble[count++] =3D upper_32_bits(last_active_ctxcycle=
s);
> +       }
> +
>         a6xx_gpu->preempt_postamble_len =3D count;
>
>         a6xx_gpu->postamble_enabled =3D true;
> @@ -54,9 +69,9 @@ static void preempt_disable_postamble(struct a6xx_gpu *=
a6xx_gpu)
>
>         /*
>          * Disable the postamble by replacing the first packet header wit=
h a NOP
> -        * that covers the whole buffer.
> +        * that skips the counters reset part.
>          */
> -       *postamble =3D PKT7(CP_NOP, (a6xx_gpu->preempt_postamble_len - 1)=
);
> +       *postamble =3D PKT7(CP_NOP, (a6xx_gpu->preempt_postamble_cntreset=
_end - 1));
>
>         a6xx_gpu->postamble_enabled =3D false;
>  }
> @@ -263,10 +278,9 @@ void a6xx_preempt_trigger(struct msm_gpu *gpu)
>         /* Enable or disable postamble as needed */
>         sysprof =3D msm_gpu_sysprof_no_perfcntr_zap(gpu);
>
> -       if (!sysprof && !a6xx_gpu->postamble_enabled)
> -               preempt_prepare_postamble(a6xx_gpu);
> -
> -       if (sysprof && a6xx_gpu->postamble_enabled)
> +       if (!sysprof)
> +               preempt_prepare_postamble(a6xx_gpu, ring);
> +       else
>                 preempt_disable_postamble(a6xx_gpu);
>
>         /* Set the preemption state to triggered */
> @@ -382,7 +396,7 @@ void a6xx_preempt_init(struct msm_gpu *gpu)
>         if (IS_ERR(a6xx_gpu->preempt_postamble_ptr))
>                 goto fail;
>
> -       preempt_prepare_postamble(a6xx_gpu);
> +       preempt_prepare_postamble(a6xx_gpu, NULL);
>
>         timer_setup(&a6xx_gpu->preempt_timer, a6xx_preempt_timer, 0);
>
> diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a8xx_gpu.c
> index b6250a2bd113..f83de4de8b35 100644
> --- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> @@ -1184,10 +1184,7 @@ static void a8xx_fault_detect_irq(struct msm_gpu *=
gpu)
>         a8xx_aperture_release(gpu, flags);
>         a8xx_aperture_clear(gpu);
>
> -       /* Turn off the hangcheck timer to keep it from bothering us */
> -       timer_delete(&gpu->hangcheck_timer);
> -
> -       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +       msm_trigger_recovery(gpu);
>  }
>
>  static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
> @@ -1204,11 +1201,8 @@ static void a8xx_sw_fuse_violation_irq(struct msm_=
gpu *gpu)
>          * to legacy blending.
>          */
>         if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
> -                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
> -               timer_delete(&gpu->hangcheck_timer);
> -
> -               kthread_queue_work(gpu->worker, &gpu->recover_work);
> -       }
> +                     A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
> +               msm_trigger_recovery(gpu);
>  }
>
>  irqreturn_t a8xx_irq(struct msm_gpu *gpu)
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index dadfe4c69438..9218fc567144 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -335,7 +335,8 @@ int adreno_fault_handler(struct msm_gpu *gpu, unsigne=
d long iova, int flags,
>                 struct msm_gpu_fault_info fault_info =3D {};
>
>                 /* Turn off the hangcheck timer to keep it from bothering=
 us */
> -               timer_delete(&gpu->hangcheck_timer);
> +               for (int i =3D 0; i < gpu->nr_rings; i++)
> +                       timer_delete(&gpu->rb[i]->hangcheck_timer);
>
>                 /* Let any concurrent GMU transactions know that the MMU =
may be
>                  * blocked for a while and they should wait on us.
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 8ed395cc69f5..5232305de58a 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -467,7 +467,9 @@ static void recover_worker(struct kthread_work *work)
>         struct drm_device *dev =3D gpu->dev;
>         struct msm_drm_private *priv =3D dev->dev_private;
>         struct msm_gem_submit *submit;
> -       struct msm_ringbuffer *cur_ring =3D gpu->funcs->active_ring(gpu);
> +       struct msm_ringbuffer *cur_ring =3D gpu->hung_ring ?
> +               gpu->hung_ring : gpu->funcs->active_ring(gpu);
> +       gpu->hung_ring =3D NULL;
>         char *comm =3D NULL, *cmd =3D NULL;
>         unsigned int noreclaim_flag;
>         struct task_struct *task;
> @@ -629,11 +631,11 @@ void msm_gpu_fault_crashstate_capture(struct msm_gp=
u *gpu, struct msm_gpu_fault_
>         mutex_unlock(&gpu->lock);
>  }
>
> -static void hangcheck_timer_reset(struct msm_gpu *gpu)
> +static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_r=
ingbuffer *ring)
>  {
>         struct msm_drm_private *priv =3D gpu->dev->dev_private;
> -       mod_timer(&gpu->hangcheck_timer,
> -                       round_jiffies_up(jiffies + msecs_to_jiffies(priv-=
>hangcheck_period)));
> +       mod_timer(&ring->hangcheck_timer,
> +                         round_jiffies_up(jiffies + msecs_to_jiffies(pri=
v->hangcheck_period)));
>  }
>
>  static bool made_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ri=
ng)
> @@ -651,11 +653,31 @@ static bool made_progress(struct msm_gpu *gpu, stru=
ct msm_ringbuffer *ring)
>         return true;
>  }
>
> -static void hangcheck_handler(struct timer_list *t)
> +static bool check_ring_timeout(struct msm_ringbuffer *ring, unsigned lon=
g timeout)
> +{
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       u64 start, end;
> +
> +       if (!gpu->funcs->get_ctx_timestamp)
> +               return !made_progress(gpu, ring);
> +
> +       start =3D ring->memptrs->last_job_start_ctx;
> +
> +       if (gpu->funcs->get_ctx_timestamp(ring, &end))
> +               end =3D ring->memptrs->last_active_ctxcycles;
> +
> +       if (end >=3D start)
> +               return (end - start) > timeout;
> +       else
> +               return false;
> +}
> +
> +static void hangcheck_worker(struct kthread_work *work)
>  {
> -       struct msm_gpu *gpu =3D timer_container_of(gpu, t, hangcheck_time=
r);
> +       struct msm_ringbuffer *ring =3D container_of(work, struct msm_rin=
gbuffer, hangcheck_work);
> +       struct msm_gpu *gpu =3D ring->gpu;
> +       struct msm_drm_private *priv =3D gpu->dev->dev_private;
>         struct drm_device *dev =3D gpu->dev;
> -       struct msm_ringbuffer *ring =3D gpu->funcs->active_ring(gpu);
>         uint32_t fence =3D ring->memptrs->fence;
>
>         if (fence !=3D ring->hangcheck_fence) {
> @@ -663,7 +685,7 @@ static void hangcheck_handler(struct timer_list *t)
>                 ring->hangcheck_fence =3D fence;
>                 ring->hangcheck_progress_retries =3D 0;
>         } else if (fence_before(fence, ring->fctx->last_fence) &&
> -                       !made_progress(gpu, ring)) {
> +                       check_ring_timeout(ring, priv->hangcheck_period *=
 19200)) {
>                 /* no progress and not done.. hung! */
>                 ring->hangcheck_fence =3D fence;
>                 ring->hangcheck_progress_retries =3D 0;
> @@ -674,17 +696,26 @@ static void hangcheck_handler(struct timer_list *t)
>                 DRM_DEV_ERROR(dev->dev, "%s:     submitted fence: %u\n",
>                                 gpu->name, ring->fctx->last_fence);
>
> +               gpu->hung_ring =3D ring;
>                 kthread_queue_work(gpu->worker, &gpu->recover_work);
>         }
>
>         /* if still more pending work, reset the hangcheck timer: */
>         if (fence_after(ring->fctx->last_fence, ring->hangcheck_fence))
> -               hangcheck_timer_reset(gpu);
> +               hangcheck_ring_timer_reset(gpu, ring);
>
>         /* workaround for missing irq: */
>         msm_gpu_retire(gpu);
>  }
>
> +static void hangcheck_handler(struct timer_list *t)
> +{
> +       struct msm_ringbuffer *ring =3D timer_container_of(ring, t, hangc=
heck_timer);
> +       struct msm_gpu *gpu =3D ring->gpu;
> +
> +       kthread_queue_work(gpu->worker, &ring->hangcheck_work);
> +}
> +
>  /*
>   * Cmdstream submission/retirement:
>   */
> @@ -826,7 +857,7 @@ void msm_gpu_submit(struct msm_gpu *gpu, struct msm_g=
em_submit *submit)
>         submit->ring->cur_ctx_seqno =3D submit->queue->ctx->seqno;
>
>         pm_runtime_put(&gpu->pdev->dev);
> -       hangcheck_timer_reset(gpu);
> +       hangcheck_ring_timer_reset(gpu, submit->ring);
>  }
>
>  /*
> @@ -923,8 +954,6 @@ int msm_gpu_init(struct drm_device *drm, struct platf=
orm_device *pdev,
>         if (funcs->progress)
>                 priv->hangcheck_period /=3D 2;
>
> -       timer_setup(&gpu->hangcheck_timer, hangcheck_handler, 0);
> -
>         /* Map registers: */
>         gpu->mmio =3D msm_ioremap(pdev, config->ioname);
>         if (IS_ERR(gpu->mmio)) {
> @@ -1006,6 +1035,9 @@ int msm_gpu_init(struct drm_device *drm, struct pla=
tform_device *pdev,
>                         goto fail;
>                 }
>
> +               timer_setup(&gpu->rb[i]->hangcheck_timer, hangcheck_handl=
er, 0);
> +               kthread_init_work(&gpu->rb[i]->hangcheck_work, hangcheck_=
worker);
> +
>                 memptrs +=3D sizeof(struct msm_rbmemptrs);
>                 memptrs_iova +=3D sizeof(struct msm_rbmemptrs);
>         }
> diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.=
h
> index e7912d2180a5..ae83e5059eea 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.h
> +++ b/drivers/gpu/drm/msm/msm_gpu.h
> @@ -101,6 +101,7 @@ struct msm_gpu_funcs {
>
>         /* Flush perfcntrs before reading (optional): */
>         void (*perfcntr_flush)(struct msm_gpu *gpu);
> +       int (*get_ctx_timestamp)(struct msm_ringbuffer *ring, uint64_t *v=
alue);
>  };
>
>  /* Additional state for iommu faults: */
> @@ -249,6 +250,8 @@ struct msm_gpu {
>         /* work for handling GPU recovery: */
>         struct kthread_work recover_work;
>
> +       struct msm_ringbuffer *hung_ring;
> +
>         /** retire_event: notified when submits are retired: */
>         wait_queue_head_t retire_event;
>
> @@ -816,6 +819,14 @@ static inline void msm_gpu_crashstate_put(struct msm=
_gpu *gpu)
>         mutex_unlock(&gpu->lock);
>  }
>
> +static inline void msm_trigger_recovery(struct msm_gpu *gpu)
> +{
> +       for (int i =3D 0; i < gpu->nr_rings; i++)
> +               timer_delete(&gpu->rb[i]->hangcheck_timer);
> +
> +       kthread_queue_work(gpu->worker, &gpu->recover_work);
> +}

It would be nice to split out introduction of helpers like this into a
separate patch to reduce the noise in the main patch

BR,
-R

> +
>  void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gp=
u_fault_info *fault_info);
>
>  /*
> diff --git a/drivers/gpu/drm/msm/msm_ringbuffer.h b/drivers/gpu/drm/msm/m=
sm_ringbuffer.h
> index 0bfb6b0f42fa..6209c2fd3e67 100644
> --- a/drivers/gpu/drm/msm/msm_ringbuffer.h
> +++ b/drivers/gpu/drm/msm/msm_ringbuffer.h
> @@ -39,6 +39,9 @@ struct msm_rbmemptrs {
>         volatile u32 context_idr;
>
>         volatile u32 perfcntr_fence;
> +
> +       volatile u64 last_job_start_ctx;
> +       volatile u64 last_active_ctxcycles;
>  };
>
>  struct msm_cp_state {
> @@ -77,6 +80,13 @@ struct msm_ringbuffer {
>         uint64_t memptrs_iova;
>         struct msm_fence_context *fctx;
>
> +       /* Hang and Inactivity Detection:
> +        */
> +       struct timer_list hangcheck_timer;
> +
> +       /* work for handling GPU hangcheck: */
> +       struct kthread_work hangcheck_work;
> +
>         /**
>          * hangcheck_progress_retries:
>          *
>
> ---
> base-commit: 446a86f7c96426b3f9f7d23d239c95cf9dd95ffe
> change-id: 20250911-preemption_aware_hangcheck-8b9b3708efcc
>
> Best regards,
> --
> Anna Maniscalco <anna.maniscalco2000@gmail.com>
>
