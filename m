Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452DB606A699
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Q8qxNI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7/qQ60I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90A3D112282;
	Wed,  2 Dec 2026 18:43:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36CCD112436
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:43:38 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2I6TZv1165525
 for <dri-devel@lists.freedesktop.org>; Wed, 2 Dec 2026 18:43:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=; b=i4
 Q8qxNIMcpWnqCf6bYGNILezV8WAj9w41Vspi0fOdnYJyFL9e33Ba3Ig6Fm0ypaVB
 F2OVnQCMAqo065pCPkJEkdSl2IloNlUI9AL8CrZ/2nVGKTfzmrBXrwTJdSaka3Ge
 +9nHGrCeVP9RuQ1srCxqqPsKTQ05W8J0nk/Qa9O7ZD5Q4aM1rmO4rl/J0a8zJbu6
 srOTRL6o0BCEAB3RhZEbruO+JyNHIHuvCw9Uo8WAY/WFVAP+NnKd9hGfI+xuWqv0
 AwcHdw6R7Y34nwSMrJZzCv83d/dgc3Ff6yOnGDVMkFejx7wu2JyMqEwqAGhVUgu+
 jWeWTeqgVwBWZ8p0dyog==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y1kjd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 18:43:37 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-71ad06319caso12755085eaf.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 10:43:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237016; cv=none;
 d=google.com; s=arc-20260327;
 b=UTMhehsRrjjZLSCxvgxhc5GT1DYfPwaHQ5Bn56TXlPn+JSzVadgxpcJt22HV0A8VAe
 EfqXJm3F8Kw2KWJbHsE1DEM3rqlTjJIFM4o2llk8BMsgL/uZJ1yMt2y4eh8e0D7aZj47
 ev81TzGCeshYDIO2+iCxNgmCz0+ukU4x+TX46pVvb5NYpfDePuOe4iEf3yixvINORuGa
 pOaNc9/OjgKbFu4rhYhBpoADQ6kBd+072n2JaZaMfkkh8mKdqcCHDVu0bofS5RZfUC3/
 Z0IkIbsqT8/nGHMwVJ68OjnILzycPbvUkvE3nU75Y69wnf/aj4OO7+WKiP3m5qSO5Ypm
 Yvsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
 fh=CEKgfmPzxPplSxOYQLR3dASw2pOs92cB03d3+1LmM1w=;
 b=A4AnQ/IbtelqsVANz/bA9TGXn+HeEXkb4sQxGWhjHphq/gbWboU0Pk4TdXELbwy7lR
 ZHWqTLn3vjVmxIFcvKiYeONQq8/tzJckjj4R/OV+jYjTHyVL0rmJ4WWvA9U+wV3Dd97g
 KC6bA6sZkaEoZ+lOWUam6xYlCAkfvCE1R9dOeRHnF+wm2pPJeij9UAokyu3UChU2qjuC
 eOUeKX7l+qHNEYVe7q0LN0CYzZgOAqJIzoPaxdyICSKBxAMaSXkRxq4DRCYUQ5m0fsGv
 XnzPg09wqUUCwHJCx77IyalVkSesC8bY55hTUOYozUDwU0N3t/7fwo1ysdvGjLuItEBt
 3NYQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796237016; x=1796841816;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
 b=g7/qQ60I82jlpwkQapeZRY+NUZQ2pDS56adG4ZcGEqU60htcyQSQkWjUYdXoovcO+7
 yYYHvRb5ZO7ItzWK4hdx84XcJNBu1eipJ+PnwTrLZbDyUJqPGVGTdtIA5DauBGJ7u3m3
 2oNK+eJ7RfurOEs7PQv9Glr4lzneV1zBpX6DWe3IaTTOi4kzo6uarSPo/54UAc9sBhXa
 EEhpsinwzz95XKfhj1fQDbF1ARs3VougmArow9VeXd/bi/j40eG7B+JUQRLuJ/SA6pE/
 +Jcn8oQMHn/UKlRigNtvnA5T7/nwJO7BRGujb6bRQKBnq4kppWpq0UdxuPU8e7g8PEXf
 vqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237016; x=1796841816;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
 b=lp4AXrk2P8oh98igjTS41F2FG6593pfUNc1TuULT6+0PLpQp4R4Ng0g9DzHSz6gxr4
 lwkueDQUmgLVlcuT5p7F3GQ9HRU8JkKS1m//7n6xaTmYHsh3YjBgkkN015gpXhwZ+1V0
 Iq3KT0HmLkNlnPnFvkz88QQYQ+73vDhF5TZbYZ9+BCv3PZ8mDHu5abEZeR3mThItQpS4
 HnjOcCAhYo43AWD2fzOFAtGTKhmBa2NDwildwm1jyWHfyFlRvzesap7OUuWNbI4NMhLV
 zh3jqUvGMNfYYXzit4jAxvM5PYPo0rEnhbE89xfsxK5F8algUSOVN5wPqnlAaNAODgXv
 iNQg==
X-Gm-Message-State: APuU4Z8orHhEoW6obULoD2IppEpzfhTiLlcWTUbtBQOBq9kJp5By0CGV
 wf47jbdvb3ewcQLd3nEMCzE/rPblsYDRsCvGAU83OsFKLG2rgcZdkucYjAkGdPWrb+3hy+tjNUD
 aj3MynQ/zAyS5j9PMW+2AzvX2MJwFfjDyt6119SdY8hE/YbE75kJ77VhqswdQXTMPVbLnX6N8RS
 v8KgoU1L7BC0Lq+br4/eiBRkt5t1/CAiTJ08oKhx0QHbiLXhgZw35Fgw==
X-Gm-Gg: AZFdTZeOUKrkezOQuwEwmtrCwRObCtved3izE+4qUkrk2mQSRUa54mphSYEZZQCtdbQ
 w0d3IkRDifLXK99vtoxrsAH1GnFMdBFFR1FpIxfkRvL4splgEoCCMG+fekTkEYiaWyKOP0TBDzM
 ScwzANMzR2cM5kh/YDJECc9aK4o8mQnx9C56704IR+7YCNFu6haXu6dUDX8PcYyHsd2j6Z0pB9N
 cpwq6j18h3loc33SUPj8w==
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id
 006d021491bc7-71b85a5cd11mr15379253eaf.48.1796237016234; 
 Wed, 02 Dec 2026 10:43:36 -0800 (PST)
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id
 006d021491bc7-71b85a5cd11mr15379232eaf.48.1796237015743; Wed, 02 Dec 2026
 10:43:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
In-Reply-To: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:43:24 -0800
X-Gm-Features: Aa3M54q_nRteHy1wIzgKF5_4GibyUXTGPdXt0VZghFM98J7EsOl__ODtPiTC6QY
Message-ID: <CACSVV01bP4BtXrUbirnVONzWs0C60shydg=_vVho0yJH54Jpjg@mail.gmail.com>
Subject: Re: [RFT PATCH] drm/msm: Fix separate_gpu_kms for multi-gpu
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: I3cKQ70V7SUIgawSNGem4Jd0qNJPSb4l
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b1066d9 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=ov3GcAYYnFSA1WnYjN4A:9
 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX/GSx8SuPOqdG
 boVJDifI0hnbu5hEaBbD5Pp61vMpjVkcYIWraRM5IIOc6eSjRzE4aQMG1PRQXTs44g4jEGDvRgG
 Fv7povlyJsTYH6ZhoH9TwljNC9lHrCgKAS78vGM1s/5k5DYIUuEyi6/W6noCtp2MkaTiYJE0DIQ
 j9FPUn59nS6Gng8vi1wMd1SzZjgNCvH7dyiEDpmE3IO2wZ9IH5LFtdk1dQhQWpYzG/cszy73fY/
 Iawaf98qqCX1grohPu28DpbPY/O5oAJ4sLwdjHt2tR9OAQaFYY4hAuVuKpzaqoOUb8/jMk5om0n
 pkTFrBcTgEqPpRGQCsseJnSFdMkCfjoWSfzmofMv1rDKOAZTUsXhLvVcsAPIB5A7X5mvqyUsbkO
 Pg5EvOvfT2Rbl+zi5RWvmtOPJpDb5VA0c/h9FpEO4ySbrhyTt0HEwkBcY6adG72ieP5NevZ2TDw
 lUg/IRrC0/B3hymDaMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX7/goMS7/QS0O
 FpONmgke89CRZ/5NB9xxRuk+/MqSDV1f8U6sAG4TxXyyJ84l+LqKj1W6xEvgjm9Nd0XMj4OsPTl
 nGzvHyeJDADQCutTB80ls5iCXHdYoYI=
X-Proofpoint-GUID: I3cKQ70V7SUIgawSNGem4Jd0qNJPSb4l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020074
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 10:34=E2=80=AFAM Rob Clark <robin.clark@oss.qualcomm=
.com> wrote:
>
> The default of auto-pick was not handling the case of multiple GPU
> devices.  Handle this by matching GPU and DPU devices, so if a SoC
> has an equal # of display and GPU devices, they get paired up one-
> by-one.
>
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
> I don't have such a device at hand.  But this at least works when
> there is a single GPU+DPU.  I'd appreciate if someone could test
> this on such a device.
>
>  drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c |  7 ++++--
>  drivers/gpu/drm/msm/msm_drv.c            | 28 ++++++++++++++++++------
>  drivers/gpu/drm/msm/msm_drv.h            |  8 +++----
>  drivers/gpu/drm/msm/msm_mdss.c           |  7 ++++--
>  4 files changed, 35 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/m=
sm/disp/mdp4/mdp4_kms.c
> index ad08a040982f..e3d27e0020a0 100644
> --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> @@ -16,14 +16,17 @@
>  #include "mdp4_kms.h"
>
>  static const struct of_device_id mdp4_dt_match[];
> -int msm_count_mdp4(void)
> +int msm_count_mdp4(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdp4_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.=
c
> index cd59daa02bf9..49bac1ec64db 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -98,14 +98,17 @@ static inline bool msm_gpu_node_present(struct device=
_node *np)
>         return np && of_device_is_available(np) && adreno_has_gpu(np);
>  }
>
> -static int msm_count_gpus(void)
> +static int msm_count_gpus(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, msm_gpu_match) {
> -               if (msm_gpu_node_present(np))
> +               if (msm_gpu_node_present(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> @@ -113,11 +116,10 @@ static int msm_count_gpus(void)
>
>  static bool msm_separate_gpu_kms_auto(void)
>  {
> -       int gpus =3D msm_count_gpus();
> -       int display_subsystems =3D msm_count_mdss() + msm_count_mdp4();
> +       int gpus =3D msm_count_gpus(NULL);
> +       int display_subsystems =3D msm_count_mdss(NULL) + msm_count_mdp4(=
NULL);
>
> -       /* Single card if there is exactly one GPU and one display subsys=
tem */
> -       if (gpus =3D=3D 1 && display_subsystems =3D=3D 1)
> +       if (gpus !=3D display_subsystems)

possibly if # of gpus !=3D # of dpus, we should match up the first
min(gpus, display_subsystems) and create singletons for whatever is
left over

BR,
-R

>                 return false;
>
>         return true;
> @@ -125,7 +127,7 @@ static bool msm_separate_gpu_kms_auto(void)
>
>  bool msm_separate_gpu_kms_components(void)
>  {
> -       if (msm_count_gpus() =3D=3D 0)
> +       if (msm_count_gpus(NULL) =3D=3D 0)
>                 return true;
>
>         switch (separate_gpu_kms) {
> @@ -1105,6 +1107,18 @@ static int add_gpu_components(struct device *dev,
>         if (!np || !msm_gpu_node_present(np))
>                 return 0;
>
> +       unsigned disp_idx =3D msm_count_mdss(dev->of_node) + msm_count_md=
p4(dev->of_node);
> +       unsigned gpu_idx =3D msm_count_gpus(gpu_np);
> +
> +       pr_err("disp_idx=3D%u, gpu_idx=3D%u\n", disp_idx, gpu_idx);
> +
> +       /*
> +        * If we have multiple GPUs, we should match the N'th GPU with th=
e
> +        * N'th DPU.
> +        */
> +       if (disp_idx && (disp_idx !=3D gpu_idx))
> +               return 0;
> +
>         drm_of_component_match_add(dev, matchptr, component_compare_of, n=
p);
>
>         struct device_node *gmu_np __free(device_node) =3D of_parse_phand=
le(np, "qcom,gmu", 0);
> diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.=
h
> index b65702ac0140..63d9ded69bb7 100644
> --- a/drivers/gpu/drm/msm/msm_drv.h
> +++ b/drivers/gpu/drm/msm/msm_drv.h
> @@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const =
struct msm_dp *dp_display)
>  #ifdef CONFIG_DRM_MSM_MDP4
>  void msm_mdp4_register(void);
>  void msm_mdp4_unregister(void);
> -int msm_count_mdp4(void);
> +int msm_count_mdp4(struct device_node *target_np);
>  #else
>  static inline void msm_mdp4_register(void) {}
>  static inline void msm_mdp4_unregister(void) {}
> -static inline int msm_count_mdp4(void) { return 0; }
> +static inline int msm_count_mdp4(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DRM_MSM_MDP5
> @@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
>  #ifdef CONFIG_DRM_MSM_MDSS
>  void msm_mdss_register(void);
>  void msm_mdss_unregister(void);
> -int msm_count_mdss(void);
> +int msm_count_mdss(struct device_node *target_np);
>  #else
>  static inline void msm_mdss_register(void) {}
>  static inline void msm_mdss_unregister(void) {}
> -static inline int msm_count_mdss(void) { return 0; }
> +static inline int msm_count_mdss(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DEBUG_FS
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index fb0261ae9c78..a320345a5736 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -77,14 +77,17 @@ static int msm_mdss_parse_data_bus_icc_path(struct de=
vice *dev,
>
>  static const struct of_device_id mdss_dt_match[];
>
> -int msm_count_mdss(void)
> +int msm_count_mdss(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdss_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> --
> 2.56.1
>
