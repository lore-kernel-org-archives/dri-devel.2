Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBllohE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkxxPi1e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4001010E898;
	Fri,  4 Dec 2026 17:19:41 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 862A210E066
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:19:29 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4EQagR2248821
 for <dri-devel@lists.freedesktop.org>; Fri, 4 Dec 2026 17:19:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=; b=UB
 llohE9yQFWm40p3MZK+YmXUV4djltYZRXoly3l9NJbMjNL4wv+TVzRf/LkPYY54g
 JPINM0LDelDTz8dlSZZ6HpnaE0wreDjyDBfB/2HDKi5/jQTgfPpV9eY3llFo0meZ
 L6UL79bxvJac1GKD4cyhl1wPgi9qsS4VHu26TCv3l6OiPFMy1r0/gSan7EcFdls5
 3QcqQJO2ufjIgdL3PgVhKwXNyO1d09q0e6OR152/Vex2SvNF8XTCLsJNCiEVENu5
 /AVqufH2fWOVF8TPBH/WtEHSY/xaDrVgODVwlPYrFAeI1Y/NtMIu7LZcRI1u1on0
 /6DundIp8FlK6QmWCHkA==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com
 [209.85.160.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q27fa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 17:19:28 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id
 586e51a60fabf-451d80641efso1194972fac.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404768; cv=none;
 d=google.com; s=arc-20260327;
 b=D0iYLkdeUuhX0LAXcKqZjdH1QysBL0v3xHU9I/Cnm6wgj3iUEJO9q46V+GlUh3fk2K
 SgS0u6pR/TSbdke3sdSAODtFEy1GAdLIyZr1HGUp3d2fbcgw7AsSWz2aflH61073rLf+
 bVxGJQ8P1GeZldIa2mrW3zUd94gYvOzJmtOAPd9PvoJvMNe7G4fkJAi5Nu9SuT3B+Mlm
 sdGVTrOqVC0uPDureluH8nt5XXoxZ2XdNjBjyM0EUVDSAyUBET1mURJkk2u5nwqpKK7z
 klOAWMD2tMR/4iZGuDiSijSgyjvlF09XgDPjbzKIncTz9qdIjkunEbggUH0pD+1kHkdI
 UGBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
 fh=MPyHbRg6W941mraRnWagx4G68rcKGzMT99uRXR56DoQ=;
 b=KG6pFH5X3e4QIRw57EvvrV0tP3nPPcO9/KqQQUhnruzFmZjVvVP56aR6nOQJk6IWoX
 +TzgpH942HNjh5JMV+/I8C6iEsnJBQjbKEuwRjw5t1sc2Q/E1/QBctPVxA9kPlFEHtS0
 bT89RbdME6vdWzd0xLxsTgsOabq2wslIQXh1orULobbB3lBYbR/rVjmX9PQpLZioyn7j
 yMwvsgz8aD3WMImWEmzGznnH3/Y2r8I72eBErNu/87l9z5zi3gegONMHjOs1Xhyw/ul+
 cYXpuwK7ZEtMhCucvs2tZS8nrGhrMVuq9F722FPjVlZB1G7+VTrgtOrkyPURHrtpuc/2
 O0yw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796404768; x=1797009568;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
 b=jkxxPi1ezooFHZjuaLQo3uzPfDb4yGERFKGfPYe6kwBBQasEFJRaOhKV6SfWiWVhtD
 w5Gmv84jp/aRj3sQVaq2SV1PQupi4g38OhNFT2wPe+GI1t9b5PP/zmgoB0o1l12REzID
 jTlQgKXfsWlWn8wNkI9NWaN8iJFW8UPLQYc7bqNvQHa9OhrFXnW//dmUClbXSOaPaxz4
 MCxD3/DklsOoeahPIYERi+xO/RK98+bVoiEZxd/q5rFxoPP+ekml38GCIUI96G5KTXE9
 6s66L0rupkr2B7E/LBMpRg5ckEKWBwODUv6r3JuJqftno8+laFR6GVelpOksdZDwaDjS
 b3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404768; x=1797009568;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
 b=eZ6POtVWw7rf4lbLZLkt5xLO/UV88y77p7SyKio+EBqM2NBw8QSD2BVdBMjKOY2tSn
 xwuP0P2n6tF+MX8WwsDO8dq7H36nG+RnnLMhiUDRvAiZ1C+/oBTf4bYwabNEeov9HB6d
 cNVKwLYNgz5Ev9fS5SNZxSxYGrTz/xDNBLQoST7yqVBbFirjl2hIIdr7oY0552Z9klsV
 T+qLofJ46locy6oDtNRf25DW7CAB1mqn1Ln0QagYKKFxUtoCX23yKToCzfK5ZmCOD9DO
 w/EHJO0P+6spKSv443T0QVRSbZHE4Bz/f73revEU6MiTTkqZga+dehZgo47mrDzUVGpR
 trFA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBLLSZ50AvPXtuDoM7gHC/HHl67ZHb+y6Wffv7mw86QN1wMjFA3NajfWXQLCWFvmLbog3fREJ99Kk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF1li8VGZLYQXn7YlQP+7JArHdUVvw/Ub7xkjuMEJNvFI2A2ihL
 Y88MBCEsAgGBFm/b1qQYK6kOYLP/BsDUGAmxJzYBFg0aVvOadoBmYU6g9S33z3sORve+C7g10S4
 sgMO3ewaeRWWMpR/4ZV+3pnIEjUwFH5agtB34IGo8xH8l6SVkpvv5lXZJGEOE7tWawnwjO3jT52
 m0seIyMthc34Zajiba9M+2aWFsoPL2k9mrfjDJ7DH3c6DyUg==
X-Gm-Gg: AZFdTZfNovLzstnaWd6zzuyS9ZzBUlAsGy4kPwO7XJjO798uaPQBBQQnidqqTn4n7le
 FWfLW8dN3wvnHsVL6nZRmjGxCelhSOYCTw0CP7ZHwmUFNPFp4VJFQrid8g2qeY/HjuDQMxN9iCG
 QJON3D4iHrwAHb76FO7gFwTd6cYyNFR0JhwWV8D7Z0FYxB+fmlxXuqXN5431JzHF01e6bWoccWu
 56z0buklzfQboZGYOtrwA==
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id
 586e51a60fabf-4e3d70ef48emr2425218fac.37.1796404768109; 
 Fri, 04 Dec 2026 09:19:28 -0800 (PST)
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id
 586e51a60fabf-4e3d70ef48emr2425186fac.37.1796404767609; Fri, 04 Dec 2026
 09:19:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129011759.1025516-1-vlwwwwww@gmail.com>
 <20261129090012.183245-1-vlwwwwww@gmail.com>
In-Reply-To: <20261129090012.183245-1-vlwwwwww@gmail.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:19:15 -0800
X-Gm-Features: Aa3M54p29f6k-TPXxeN1eRPkgmooSc6tXgdDK0HnFVufOhbxFKbmV0FeD4DgMf0
Message-ID: <CACSVV02yAxsUe--kSfdbBU=P-X27AzVk4XdHYPGiiCpE9HfjxA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfXxV9cxSPYucRD
 0iuY2EHKD7Tphfco+rA6AJLuF0h3iYtzl8KbW0TVy+wTdKc4P7WeOdDqUwD4TioLRpUrq2UtHU+
 1N11EOULk0KXdVbC4KHGAGK2Tm3+CKpERyYhMHcUsEIvtdS4wg5sV46lIO6Eb+QBPCymovwVNOT
 ahf+XamGU0aBYtbnyjRmTqLgjPoB5lHlq4TvRQ3ECAMrpViIk4lRMf/C1tnbFBAdSRK2h7d1YaW
 7Vu9+QzEpMXUkP8Y4ms7YGvkNMG+tlMuPeNMPoR5TDS2tKAc66U0EAPfRhViAn77Gf7mVKvuBAq
 pwgNNKsWlxJ3CLnDt7UByq05MN31JG22WhmvKdVGAsyi7sNVL1WLxfXviXv9tqCMniAYx14wS6G
 fQN4WiI0W/q4hXoWZsFXPEP8zbRV2SylaSexuZffAQoGTCnxFP9hr65SukbuehyA7L9THkX9LVb
 Or0nI8ZM6w7tse1oyHg==
X-Proofpoint-ORIG-GUID: WfeaoYmjbwnh_lQmeaaSjugcmkCMVTzk
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12f620 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=tJUeW0cSnZiTI3YlG8cA:9 a=QEXdDO2ut3YA:10 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfX6wSBhR0GYVxi
 QGRB5N7B8WzvFzFiYtmTKxqyCyjW4zVJ73Ws6oyPRxk2sCrjhZAZE0fEUXhuO2I9g0feIys/TL8
 zuKaFVw0puq+Ar7hoknuKuHNwLCeOBE=
X-Proofpoint-GUID: WfeaoYmjbwnh_lQmeaaSjugcmkCMVTzk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040068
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

On Sun, Nov 29, 2026 at 1:00=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com> =
wrote:
>
> On GPUs without per-process pagetables (a2xx-a5xx), every context shares
> priv->gpu->vm.  When a buffer is shared between two processes (for exampl=
e,
> an app and a compositor via dma-buf), closing the handle in one process
> calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
> down the single shared GPU VMA while the other process is still rendering
> with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
> faults and display corruption.
>
> Skip the per-handle teardown in msm_gem_close() when ctx->vm is the share=
d
> priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() on=
ce
> vma_ref drops to zero =E2=80=94 matching how the shared priv->kms->vm is =
already
> handled.  Check has_vma() before waiting on fences or locking priv->gpu->=
vm
> so GPUs with per-process pagetables pay no extra cost.
>
> After waiting unlocked for fences, re-check both vma_ref and fence
> signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces(=
)
> so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
> with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.
>
> Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
> Changes in v3:
> - Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
>   guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
>   as well as msm-next (reported by kernel test robot and Sashiko AI).

guard(gem_lock) should be in linux-next now.. but if you want
something easier to backport, maybe make this a two-patch series with
the 2nd patch converting to guard()

> - Fix the commit subject in the Fixes: trailer.
>
> Changes in v2:
> - Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
>   under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->v=
m
>   to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
>   Sashiko AI review).
> - Re-check dma_resv_test_signaled() under the lock and loop if a new fenc=
e
>   was added during an ABA vma_get/submit/vma_put cycle.
>
>  drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 62 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.=
c
> index 6ee0e7d14..d224082cd 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c
> @@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, st=
ruct drm_file *file)
>  static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm=
 *vm,
>                             bool close, const char *reason);
>
> +static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
> +{
> +       struct drm_gpuvm_bo *vm_bo;
> +       bool found =3D false;
> +
> +       msm_gem_lock(obj);
> +       drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
> +               if (vm_bo->vm =3D=3D vm) {
> +                       found =3D true;
> +                       break;
> +               }
> +       }

At the cost of an extra get/put, this could just use drm_gpuvm_bo_find()

BR,
-R

> +       msm_gem_unlock(obj);
> +
> +       return found;
> +}
> +
>  static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *f=
ile)
>  {
> +       struct msm_drm_private *priv =3D obj->dev->dev_private;
>         struct msm_context *ctx =3D file->driver_priv;
>         struct drm_exec exec;
>
> @@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, =
struct drm_file *file)
>         if (!ctx->vm)
>                 return;
>
> +       /*
> +        * Without per-process pagetables, all contexts share priv->gpu->=
vm,
> +        * so tearing down the VMA on handle close would break other user=
s of
> +        * an imported/shared buffer.  Leave it to msm_gem_vma_put() once=
 the
> +        * last user is gone.
> +        */
> +       if (priv->gpu && ctx->vm =3D=3D priv->gpu->vm)
> +               return;
> +
>         /*
>          * VM_BIND does not depend on implicit teardown of VMAs on handle
>          * close, but instead on implicit teardown of the VM when the dev=
ice
> @@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
>                 return;
>
> +       /*
> +        * Without per-process pagetables, every context maps the object =
in
> +        * the shared global GPU VM, see msm_gem_close().  Drop that mapp=
ing,
> +        * and the reference it holds on the object, once the last user i=
s
> +        * gone.  Check has_vma() first so GPUs with per-process pagetabl=
es
> +        * don't wait on fences or lock the global GPU VM.
> +        */
> +       if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
> +               struct drm_exec exec;
> +
> +               for (;;) {
> +                       dma_resv_wait_timeout(obj->resv,
> +                                             DMA_RESV_USAGE_BOOKKEEP, fa=
lse,
> +                                             MAX_SCHEDULE_TIMEOUT);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref))
> +                               return;
> +
> +                       msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm=
);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
> +                               drm_exec_fini(&exec);
> +                               return;
> +                       }
> +                       if (dma_resv_test_signaled(obj->resv,
> +                                                  DMA_RESV_USAGE_BOOKKEE=
P)) {
> +                               put_iova_spaces(obj, priv->gpu->vm, true,
> +                                               "vma_put");
> +                               drm_exec_fini(&exec);
> +                               break;
> +                       }
> +                       drm_exec_fini(&exec);
> +               }
> +       }
> +
>         if (!priv->kms)
>                 return;
>
> @@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         struct drm_exec exec;
>
>         msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
> -       put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
> +       if (!atomic_read(&to_msm_bo(obj)->vma_ref))
> +               put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
>         drm_exec_fini(&exec);     /* drop locks */
>  #endif
>  }
>
> base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
> --
> 2.43.0
>
