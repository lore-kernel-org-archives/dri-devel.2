Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B27E606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwLVNmj5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KdArM7ok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAC2110E4E0;
	Sun,  6 Dec 2026 15:19:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39B6010E4E0
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 15:19:40 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6Da9cx653918
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 15:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=; b=cw
 LVNmj5Jtp0sQzYwIkWcyUZx3XZr6WsY9o4nZvFmf50+rd1EgVWoA1+AVPIiMOc4O
 fWtNdQ3BgsBjFCRU1i/XTi9MC4GSWkhlvL4Fh0bp8tcq6s+4UpJklnYUr7EzUqMz
 cHuJPVxrIO0MAvFgXtIrSldid7JZnqucV1oa/28z//89QmFt2DWysqguwPxcpW2G
 dOyV6jjD4mLQ4HDJDq7UqlIbJuE46+OBgF5FpqhigTjBYqIieQzV/zoQaIdS21OW
 Kdz0CTABuWPpO8VB72boqBLXAAXsuAzrGXW+zhX5ZBDs6kVVqqSANB4djLbVBTQa
 BBTevdQ1xDM8CwM9w8+A==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com
 [209.85.160.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk53t61-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 15:19:39 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id
 586e51a60fabf-466d41a1d9aso2462115fac.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 07:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570379; cv=none;
 d=google.com; s=arc-20260327;
 b=DIRM+JT/lwgsi/Z0FeFuHm2V50PsTvhVtznmkNRG52HnWyOtx0vTV3DvvJVmzbtYW2
 WI6LyBA4SDmc0eDt9G8s9O5QPdqDUfX4XF5QHj01QucifoQ4QG7Ue5YPYOHVnxqBpCh/
 gRghUqYYrQ28ZuOknEjkUuyltoGL3dG/LV/WZYq5IMWe6sJSCyF5c9PraMLsakc0W+CM
 EyWElPr0Jqyp2Qv6p63OY9o2Z0LIoqGr6SxG1jmA5OJV8QrKKKuoigZFKVHC8MWNSo3H
 0HRiPaany+j58NLorQPUm2tb7RvzPpiSSrV/mzQNlb6nCXVfJtrm+ZQfgPblaI+lp/PB
 zUfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
 fh=03Z0UhkZ+M2ExAPJ6qrflQC8/2Q4bVyQ2/WvuUpIj8I=;
 b=QRMEDPUkQYUKzkSfH1aA42lJD08kN1E9b+g/7UdjLi22qiMbJ/Ajss65rUnRZafuaN
 d8FrH/O7N//HTetfYg9epbHSYug1jLB8+JDypGJF5BKEAgCoAA4cs3SG9R6/xEuw6USD
 qPldyCslCZ4a53Txod5IxaVbeDFl9V/8yQv2X8A3mKEk9CYBwh6aGwSAIj5nmNqGTE/v
 PPVF1QiR4N6OqLHxsByMQjNuswJARRG3Zy1qO3AmZilMUKWQ+QbJH4RfRpKmH07NrxyG
 C9soe6CkFbenrjegqE/KNnBinGc7N4GGyFGtdNVV1M1ynnhINsF2XZZ0YDSktmj2Wa7L
 qFMg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796570379; x=1797175179;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
 b=KdArM7oklbhy57K54y3HLqEikvZ0c7Ove/cQ1FD2diNP/Rf0DoykoaU+cjVLJ7QjkI
 IZEKpJmHtkRT1f2KD5SFpoK0U8XIFpY6h70a7b4yVyN27JpcDf2tlmR2ZVEGxVBVMqGb
 M4u4EctcsKGDh0HkrCSqpe58+t5z3+Esm1TAT2zr3ZRO+8rBA+zZlyhAJ2bplBXbFTJM
 WuB/xJOIbXMkjhPlx8KqSqAuwMFJb+vhKzQuK5Oco2ab4C9mUTnKmhC7C7Jo3VrHG/U9
 vcgfCzmT0fikkQcHM4v8pOwf81lKnuhO7i2MviS9yWvkaC2Siy1VAy+ex4PMyiZhNBYH
 XQKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796570379; x=1797175179;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
 b=2RvqyDhXq1szTnfCoIbMY/AFMP0fjGXSx8ymZwIUG1/v/Fmai0jkU5cm2M3mfUKTs3
 mZdjlLcp/CpICRKit9vOPf2OYB8UgZhw0iQraPK+di6PXEqJ0U0waLaNQ3Nnkst1q6x2
 dEDT/Al29c3NSjuPBm1+xG2Tpg6Qx3zvctjk8fcEQ7WpqOhdjGOimmTl0CaZyOMycu2p
 kQd1GYghLmkbmbpbUFNy6BcwgJRGArjXu4dSIXXU8UdozWccuDAikXoQLLch54LnEJYT
 nIpz5Y6HMxBpdroDZfGfulkEZjnDfpcE/NRcY9WaY4WZTyEzlgOkCnfeeRgiXJCiMzx6
 eR2A==
X-Forwarded-Encrypted: i=1;
 AL+hErEuYFoWJ1OUMBZXFdLinKEiBEcANIkCsLTjQ1DHLGpC7TPVf8hScumpaMiWJgO1oKbaZnFqCy01ydc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHrA011/Gd3A230687Jx0jR/ttapKNBEJyYWxBgTtT/IvLH/deV
 ojZLmmKooDv3Vz5ZWJCA0YrgfiePnyHsOYEIljIvfIV9ZkfhIdlvv2ZngQ/rMWhcKgEKbORn/oB
 7OC/I0DZy3l2pXZmng8vwBY7TdN+Z3y/eJjkLrNDgh4BIeI59hjIEUeY5t0M884ERylgS6zE9cx
 mMp0vCQnr0Dwe/9Rcj7DEUwQNiipVDfXWuDfwlo7wu2MbtYg==
X-Gm-Gg: AZFdTZdyFdCeEUUTdyMqAZjp3mvK5wOJBZHXHT8f6qCf/Y/Kexx4vj2AcmkJ+GcGO2N
 jvJOCGTzKy+tCXoeL2DmwaaMkgdub9epJhROkY/x5NW5gCOXImK76yoGq8YKwda2+7mU6fcGHHO
 AQGVk502Wz4uQ4V50PpBbWOKp9rTp1C7C0wv4RgqKl3xe/3ZDOrUg+nUsHnbEOnuQLHSALMjW93
 9TWB7lrJP0CgisfliO2ng==
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id
 586e51a60fabf-4e3d5d3585bmr6968827fac.17.1796570378735; 
 Sun, 06 Dec 2026 07:19:38 -0800 (PST)
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id
 586e51a60fabf-4e3d5d3585bmr6968812fac.17.1796570378262; Sun, 06 Dec 2026
 07:19:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
In-Reply-To: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:19:26 -0800
X-Gm-Features: Aa3M54obOXYbPUEXcjUbBADzmTI2UVlrP0fmKSOjuqoXNboLUQoPcDzB4n9D9qI
Message-ID: <CACSVV03Yze--TVcQbWHT3OgD_G2xqNHqC05Y3Ce16qAtNEZRmw@mail.gmail.com>
Subject: Re: [PATCH] drm/vblank: serialise drm_crtc_next_vblank_start() with
 vblank_off
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfXzxERyRG6hIOb
 Z2+xc32QR0GujAiGnlzoY269TX5HDE9VWLkwBETSpOosHDkbpMFUWDGMw8jOXIQqFT8pKZ6TE63
 lfH09Elu7M69Pxjv9P+oXvO3ZkzdOFg=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b157d0b cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=tv1BehGJofA6v5rdmMkA:9 a=QEXdDO2ut3YA:10 a=y8BKWJGFn5sdPF1Y92-H:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: OM2WmxbXr6rwXvyjvlxVNLCPVC0g0s04
X-Proofpoint-ORIG-GUID: OM2WmxbXr6rwXvyjvlxVNLCPVC0g0s04
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfX4LDFv+UeG1iH
 mnG+toDNxYOHJ/LCTdkUpbmEt35zAd4yZ8eCME/Ra0Fp90J0hL6tD0mHtLoypV0PH8DrSvxtnHy
 I5pMequWGJTlscNT4Ec9zGC1XyUjDka06ucapE+Pb7MGMexOqRc/DzTMMBzvNcWLYSiY0p4tsdw
 7XW9Kb1S/jic2HN6inlYUYXZoaGcT/67Lr/aaMMrUbWt+vUsTHH2jO9x3U3wTtGUZrp4z5KDuwm
 S+oE+K4aWgjPRC1Y4Af6kVRa2E8uIV2eix7kxPyZgYpIxwx6BM3xnDo5D4lKGHUox4vccwOZ2eH
 gfEanFqVDA9KeLD7NgMaawry6DI69vMTYsHinbwN42WovXq4jM63gG2MSUhJ0+H3VVykNdmO6ho
 +M4OESbxHE4PTb3x66XGvgzVfVtCMJggE9Ms5aoFtjY0JUm0jlBqtSctXCOg8t35+/KwMippuzl
 3YnBTxd+m49nffJESFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060046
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

On Wed, Sep 16, 2026 at 6:22=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> drm_crtc_vblank_off() zeroes vblank->hwmode.crtc_clock to arm the sanity
> check in drm_crtc_vblank_helper_get_vblank_timestamp_internal(), which
> asserts that an atomic driver never asks for a vblank timestamp while the
> mode timings are not set up.  The only caller that can ask for one outsid=
e
> the vblank machinery is the fence deadline code, and it decides from atom=
ic
> state rather than from the vblank state:
>
>   msm_dpu ae01000.display-controller: [drm] drm_WARN_ON_ONCE(drm_drv_uses=
_atomic_modeset(dev))
>   WARNING: drivers/gpu/drm/drm_vblank.c:756 at drm_crtc_vblank_helper_get=
_vblank_timestamp_internal+0x310/0x380
>    drm_crtc_vblank_helper_get_vblank_timestamp
>    drm_crtc_get_last_vbltimestamp
>    drm_crtc_next_vblank_start
>    drm_atomic_helper_wait_for_fences
>    drm_atomic_helper_commit
>    drm_mode_cursor_universal
>    drm_mode_cursor_common
>    drm_mode_cursor_ioctl
>
> set_fence_deadline() skips CRTCs that need a modeset or are not active, b=
ut
> both of those describe the commit it is called for.  A cursor update on a
> CRTC that a concurrent, already swapped in commit is taking through
> drm_crtc_vblank_off() has neither flag set, and that commit runs in paral=
lel
> by design: drm_atomic_helper_wait_for_fences() is called before
> drm_atomic_helper_swap_state(), i.e. before commit_tail() waits for the
> previous commit.  kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-at=
omic
> hits this window.
>
> drm_crtc_next_vblank_start() cannot spot it either.  It guards on
> framedur_ns and linedur_ns, which drm_crtc_vblank_off() leaves at their o=
ld
> values, so it walks into the timestamp query anyway.  Nor would testing
> crtc_clock there be enough on its own: both it and the query read state t=
he
> writer may be changing underneath.
>
> Take vblank_time_lock across the check and the query, and take it over th=
e
> store in drm_crtc_vblank_off(), so the two cannot interleave, and reject =
the
> call when the mode timings are gone.  Every other reader of hwmode alread=
y
> holds this lock, drm_crtc_accurate_vblank_count() already calls into the
> same timestamp path under it from process context, and it is the innermos=
t
> of the vblank locks, so nothing nests the wrong way round.
>
> This does put the driver's get_scanout_position() callback inside an
> interrupts-off section on the atomic commit path.  That is the same cost
> drm_crtc_accurate_vblank_count() already pays, and it is bounded by
> DRM_TIMESTAMP_MAXRETRIES.
>
> Fixes: d39e48ca80c0 ("drm/atomic-helper: Set fence deadline for vblank")
> Reported-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Closes: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/243#note_=
3662857
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> ---
> Rob spotted this splat in the drm/msm CI on a sc7180 trogdor board, in
> kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-atomic.  It is not
> msm specific: the fence deadline code queries the vblank timestamp based
> on atomic state, which says nothing about whether a concurrent commit has
> already taken the CRTC's vblank down.
>
> f2c7ca890182 ("drm/atomic-helper: Don't set deadline for modesets") fixed
> the case where the commit doing the query is itself the modeset.  This is
> the other half of it.
>
> Reproduced and tested on an SM8350 HDK: the WARN fires on the first run o=
f
> the subtest without the patch, and 20 consecutive runs are clean with it,
> with CONFIG_PROVE_LOCKING=3Dy.
> ---
>  drivers/gpu/drm/drm_vblank.c | 20 +++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
> index f90fb2d13e42..2984ce3b68ed 100644
> --- a/drivers/gpu/drm/drm_vblank.c
> +++ b/drivers/gpu/drm/drm_vblank.c
> @@ -1020,28 +1020,36 @@ EXPORT_SYMBOL(drm_crtc_vblank_count_and_time);
>   */
>  int drm_crtc_next_vblank_start(struct drm_crtc *crtc, ktime_t *vblanktim=
e)
>  {
> +       struct drm_device *dev =3D crtc->dev;
>         struct drm_vblank_crtc *vblank;
>         struct drm_display_mode *mode;
> +       unsigned long irqflags;
>         u64 vblank_start;
> +       int ret =3D -EINVAL;
>
> -       if (!drm_dev_has_vblank(crtc->dev))
> +       if (!drm_dev_has_vblank(dev))
>                 return -EINVAL;
>
>         vblank =3D drm_crtc_vblank_crtc(crtc);
>         mode =3D &vblank->hwmode;
>
> -       if (!vblank->framedur_ns || !vblank->linedur_ns)
> -               return -EINVAL;
> +       spin_lock_irqsave(&dev->vblank_time_lock, irqflags);
> +
> +       if (!vblank->framedur_ns || !vblank->linedur_ns || !mode->crtc_cl=
ock)
> +               goto out;
>
>         if (!drm_crtc_get_last_vbltimestamp(crtc, vblanktime, false))
> -               return -EINVAL;
> +               goto out;
>
>         vblank_start =3D DIV_ROUND_DOWN_ULL(
>                         (u64)vblank->framedur_ns * mode->crtc_vblank_star=
t,
>                         mode->crtc_vtotal);
>         *vblanktime  =3D ktime_add(*vblanktime, ns_to_ktime(vblank_start)=
);
> +       ret =3D 0;
> +out:
> +       spin_unlock_irqrestore(&dev->vblank_time_lock, irqflags);
>
> -       return 0;
> +       return ret;
>  }
>  EXPORT_SYMBOL(drm_crtc_next_vblank_start);
>
> @@ -1405,7 +1413,9 @@ void drm_crtc_vblank_off(struct drm_crtc *crtc)
>
>         /* Will be reset by the modeset helpers when re-enabling the crtc=
 by
>          * calling drm_calc_timestamping_constants(). */
> +       spin_lock_irq(&dev->vblank_time_lock);
>         vblank->hwmode.crtc_clock =3D 0;
> +       spin_unlock_irq(&dev->vblank_time_lock);
>
>         /* Wait for any vblank work that's still executing to finish */
>         drm_vblank_flush_worker(vblank);
>
> ---
> base-commit: e6e35979777d646fe3c7c94dca7dd32fb25d45f4
> change-id: 20260916-vblank-deadline-lock-727dc0e182e9
>
> Best regards,
> --
> With best wishes
> Dmitry
>
