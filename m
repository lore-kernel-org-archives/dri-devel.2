Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF35606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR/6e1+D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6932210E179;
	Tue,  1 Dec 2026 22:43:57 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FA5C10E408
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 22:43:51 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-7f421638271so1603612a34.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 14:43:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165030; cv=none;
 d=google.com; s=arc-20260327;
 b=scW04BMfioh852vh6XD54tV6m3ZepPWzwccppHWZ0+AWqIYoQ7LBFXjffvUNnrZ2D9
 aJN1MFW4e86w5qFIJR5aYZIskzXqdR4Hfrwk6NDklbOjlFdq2csvvUx+nLuB11JR43oX
 4I6nWnAEDE076jnAhOQtliJmIdvYBLEA/sTJlELPumXbR3tOYVZr2Vgy9pQk0jRGFedd
 rpeE5TI7EEMY+YET7k10abRaqNBq3mxPAsYdiZwiMq6GvoaSmmcS+m8vQDyKOJrWxcGJ
 Zwog+5RdUgAPTJJtzD5PSy7lvabsmyZMx3wEJK4SYqCTDczXwqBWvcN5K2YOkqoA8stI
 gbmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 fh=cSfSqGDoTyrhFjXGbE0BFPdkN7IlDfAdtNwJvcHtf/I=;
 b=Qo1RP/wN0v/vx6jYXNPt43mhMZKzvhXi/DWdLLA5pivFlbNOm/mXyIDmQQuXpU+hdc
 Isnf74nu6RzDKolzC9K7SlptpsiiFWotuMTeR/1v69AFR5Llod2hA3ronp9ogxHECS+6
 PBOiLIK6XyYnyYo6il0NNLq9jfv1wEu7IBl3vPSmngaTjrv+/e5w+EO5ilcRvl7pH1V7
 NWgMrWE1OCyHUZOGOlPkckxDS22ZQL8HJFb5IlLj5jeoqfnIU8m4EjWrMTkw2iR3zOdo
 2B5kDKCDbkqRL2+FEuaSrs97XBphqYAY+3ztpR2YQeDeLMkUXQVZO+WcL/oGfCwu+VrD
 24Yw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796165030; x=1796769830; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 b=oR/6e1+DfyYpsO2PiHMj5ZH1FCzl01/ycH8rGrf1roUArkGgV/UF3EHmkupc6S1B8I
 AkpPKPXjZio7/LxaqSEd9+2/FT0I+huvgGRznQCC3PvpXHX6WkagYc9WLbCpqiE6SFB8
 UXmoE8C5VBVwJ217TzLpXnEGugjTsPCdWEAQxAWOfflQHOZmHIUlqQa/BLw7lRZRocUf
 U+HpBkVdVdqrd0NdGsytDnn9NkQsxuDU5Dei5Ui2sPcLFWBQMUWKjCDUUx3F9ZpV2Xib
 gwF8UMykZw7lnqLW/Q0OmDVoFoxJ0ANDLY0KQMcajIsFr8hJZ0xNb+RecYQ66FIQUsfA
 6Xmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796165030; x=1796769830;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
 b=qHLn0jYZ68iVtLAIpCLSIL+MV18iXaz/OHnfORm17GcJlp+/dLPzQ2ZlsVp5we580M
 feCRon/+XMqd7xp+ArCb6b71Gn8GFu+GFSnqPNznCRCZqWB4Q9aByvjOvXm2hrFwLk5X
 MK1K5ErivwHkiUGuGArV/fRdp7fUCiQjHEJ9OmwCrIm0ZqnCRQeKOw+ZSdKdO0tEUlE0
 SqMECBm9yC8iC13n/sJ4+mDLhi3hDlz8a2OCNMx0T+XPhKEv7DKevsfVAhISZz8hM0+N
 3BNTzE7en5bhpq3eCDbrSizklMwQSgmQriShrzF7Xge7o8YGRfbETYA0qznDK76o34b9
 lzDA==
X-Forwarded-Encrypted: i=1;
 AL+hErE1jwCm5ayQ9FLfYUvEEEZ8TLaWMsrl7nkPS/7kTB/eWntweiOvyrMiEq/TN68iZyrb/b3EtZoptc0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9LmN/F9nrxZV734w86OTM1V5TJrVH7FIbrVmIfeJu2eGhf+oUg
 HUTMFECTlDtPvFWjxHbCu+ZwXWQ/vB3WX3f15rwMG/w986j4ZFrmiVbTBxApqJPudKTUNP4so91
 GwhCfynHWf7evMhfqr0R/kXp3z/Rad7o=
X-Gm-Gg: AZFdTZeMW8g3BHr69Yauqm7LepAEUFdvDAnkKF/5hQcrZoU7YyoQ/DIcfIdapVuhwdb
 xP0k0khhw3XTiuZqKLo8Q2XoXXO1euEsLpULK/3ITCGEZ7sIJFvw9RejNYk9DsdIt6ufjE+P9QN
 dv86M7BEFBKp18YgEVv1pXdew6rmvmtBbN5o7GAgLYbWAdtxLDrtHtruNgjLjXrIwY9HM8F+he9
 yRRARHutjU/Ko4y4EtJlDdR+aQ001WXNBXP2mKUqFl9Ks3embSmAXUBFWh4t7SEr8xLax4RldLc
 X6CRouEOO63Y2DiudunfjKqEW69+08pjwIz3rLmBq6gTNPoKV0CXnWMB6HstDTrjT7qz/EbEgOz
 0Ar7jQA6E8P+5y8VDoLelhsOSu3JvjUo5CSuCzUyBrZ9eW3cmXszeF/3aArYFLzTTrD5yZhq/SH
 q/1tLKpivFQVDlFco+AVIgR2I1rUNF2JLL2PVhv5GlzVIMI/nM4wkM7c9mtf8=
X-Received: by 2002:a05:6808:3096:b0:567:de70:d493 with SMTP id
 5614622812f47-57a0c0955afmr60337847b6e.5.1796165030110; Tue, 01 Dec 2026
 14:43:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
In-Reply-To: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 17:43:38 -0500
X-Gm-Features: Aa3M54rjoxKJ7buZAjDF6SW2Jauq3WKs6AjJ_g7C4gOwWvYw9NCn2qWgtPvnS8k
Message-ID: <CADnq5_PJUHJp0WEfNAjVKvVU1pVkjFExgF9Yx9S6FCzoJO_CiA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/gfx9: make room for the SPM VMID write in the
 compute rings
To: erenozen@protonmail.com
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vitaly Prosyak <vitaly.prosyak@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Thanks!

Alex

On Sun, Nov 29, 2026 at 2:51=E2=80=AFPM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> Commit f7053847051c ("drm/amdgpu: bring back the ring parameter for
> update_spm_vmid()") added 5 dwords for the RLC_SPM_MC_CNTL write to the
> emit_frame_size of the gfx9 compute rings, raising it from 145 to 150.
> With up to 125 IBs of 7 dwords each, a worst-case submission is now
> 150 + 125 * 7 =3D 1025 dwords, or 1280 after aligning to the 256-dword
> fetch size, but gfx_v9_0_compute_ring_init() still passes a max_dw of
> 1024. amdgpu_ring_init() therefore hits WARN_ON(max_ibs_dw > max_dw)
> once per compute ring on every GC 9.0.1 to 9.4.2 part (the ones that
> use gfx_v9_0_ring_funcs_compute): eight splats at every boot on a
> Cezanne laptop, and a panic with panic_on_warn.
>
> The rings still work, because the fallback after the WARN raises max_dw
> to 1280, so amdgpu_ring_alloc() does not reject a worst-case submission.
>
> Pass 2048 instead, as gfx_v6_0 already does for its gfx ring. The driver
> forces sched_hw_submission to a power of two, so
> roundup_pow_of_two(2048 * 4 * n) equals roundup_pow_of_two(1280 * 4 * n)
> and the ring keeps the size the fallback already gives it (16 KiB with
> the default of 2, up from 8 KiB before that commit). ring_size is again
> exactly sched_hw_submission * max_dw dwords.
>
> The other rings whose emit_frame_size that commit raised still fit in
> 1024 dwords: gfx9 gfx and sw gfx (972), gfx10 gfx/compute (969/1006)
> and gfx12.0 gfx/compute (927/986). gfx11 already counted the write.
>
> The Sashiko AI review pointed out this mismatch when that commit was
> posted.
>
> Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0): the eight WARNs are
> gone, the compute rings keep their 16 KiB size and the debugfs
> amdgpu_test_ib ring tests pass.
>
> Fixes: f7053847051c ("drm/amdgpu: bring back the ring parameter for updat=
e_spm_vmid()")
> Link: https://lore.kernel.org/all/sashiko-outbox-217433@kernel.org/
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> f7053847051c is also in the amd-drm-next-7.5-2026-11-19 pull request
> as e9ebb72a64b6, so the WARNs will reach 7.5 unless this fix goes in
> with it. Fixes: uses the amd-staging-drm-next hash; please swap it if
> you prefer the other one.
>
> While checking the frame sizes I noticed that amdgpu_ib_schedule()
> emits the wave limit twice on high-priority compute rings (set and
> restore, 20 dwords each on gfx8, gfx9 and gfx9.4.3), but their
> emit_frame_size counts it only once. This predates f7053847051c and is
> not fixed here. From reading the code (not tested): at some IB counts
> amdgpu_ring_commit() would print "writing more dwords to the ring than
> expected!", and on gfx9.4.3 a high-priority submission with 123 or more
> IBs needs 1040 dwords, padded to 1280, while max_dw is 1024 and the
> ring holds 2048, so two of them in flight could overwrite each other.
> I can send separate patches for that if you agree.
>
> I used an AI coding assistant to help analyse and draft this patch.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index 2d8ab438c9f7..b6d9943a8c20 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -2191,7 +2191,7 @@ static int gfx_v9_0_compute_ring_init(struct amdgpu=
_device *adev, int ring_id,
>         hw_prio =3D amdgpu_gfx_is_high_priority_compute_queue(adev, ring)=
 ?
>                         AMDGPU_RING_PRIO_2 : AMDGPU_RING_PRIO_DEFAULT;
>         /* type-2 packets are deprecated on MEC, use type-3 instead */
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
>
> ---
> base-commit: da37959f4a22c6bb25a337fcc7946101c8a10f7b
> change-id: 20261129-gfx9-ring-max-dw-4e2e680b846e
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
