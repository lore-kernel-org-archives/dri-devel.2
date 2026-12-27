Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B766606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odTKhQoj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63D7B10EA51;
	Sun, 27 Dec 2026 17:19:54 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEBCF10E40F
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:05:09 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-92106d5371dso60816286d6.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 22:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351508; cv=none;
 d=google.com; s=arc-20260327;
 b=SuAjNmWg+AE73D7KejAqzbqHh0eKfL3OK24006shMfKq5NGdjp6tTsd+YzGHaJvnSG
 IXfTYiMPT1D+C4fQSIJx1cNBvnmJ4Sg5GZh26PXnnemTF4xxtJgP1g6RSWcpDrPgxwyc
 iIb2O0tRKR9eYG0Otp+rdB/KrHuli+h9yKwlTsrRssgM6aN+PWDz2lPzh+kaLiFbY9Ga
 xp1PJV+UEhlQyJOEbqN+c8pdSvfeo7kXjScYMgD5xWSRbcRBlv6TBlh9JmmrmVs2FX3w
 Tjh1JLN69lWeWevLNuGfu8O+muuXXzxMV9M2AEnxmRNps2kQR3/aQexh17GmNP+N8tkQ
 TqFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
 fh=X4UPYWdIMEIKM8t7GGCVFSmCbI/b7dsxJV2/7hjPnpI=;
 b=kUMNDD5W75sxcpYXVZCDJ+Ig2WtGPYUAh/8oy2RK4wJP6A9oeNBEKI2ltKGylhFNSK
 Q1yWU7nirYxN27T+7xti0SvJ6OywHMtcKpbT/iR1vFbPkX2gigKzejUJupEEH+1B1K5A
 YZQPDrl18Kb2jGAoVMdUjbwKL/QlQI6f+Gd9Qlshz/sTSv2Ky0RhnhciQVoYZpFIs0CA
 8/gJC/Lg2ipNGZpr4Q1cZPUNu1ZSzAarQHF30Ti8VLfN+ulNTb4q8zv9EGQh8w3OtkPj
 UMjzjQMpxGvKJ9aIGtZyqT6RuoMF3snLzuKjt3FXvehKNhojKt2aEG7eVP2dc/M7jXuH
 p0+w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798351508; x=1798956308; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
 b=odTKhQoj+LCj2On1mqYq7XwxXzv7yQSlEAQXfnBsFXeyDSPg420y7B/pYsNdQHGNQb
 cXtXxY1WFSUcqrWGxOtHsSoWRYWoNdCBmVRCZzEe7c+423CAoYJY7a/UYOsCvyA9cWXB
 3HYwea8I+faiQFW5nmCcJr7WXR7WQPkTu4n+V5kUZu94AitCCNEB54h+IsSY92r5VAmA
 8tTtN4KWhVSV+K99kPhFuiD4G8Cy7GpKav9M/OZoaIh903LyzzwzG/RRX0mp3R7lnC5+
 UPbUqOralRldighAH4L7+TCFlVvm+5VewWtHPiZNEipaYc8Qf08zIv/GtSHcKbaM0H7P
 UgnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798351508; x=1798956308;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
 b=ouVo/b88qznbtalhuUMvegEpKrtPvrW1rgOWqHh3Vka3e69fCRtZw+Qw5yuxNr2WIP
 6IAM4S0EcO/O9oaBz1B47zRajSVLDQBU80l3mnZn0SD55ZYof9ba/2IdnzN5Ad1ntHqC
 9Fx+aMc5tdUc/WJMGjJt/G3/IBY7n1bpXFx66o+JKGsYxCSIJUfjsuW+NPT7GlkIA3Wm
 iiJgmZIl+02GA6zzlXnAl4btZsyhhnGJKceshmheh+jB/ZPz1OiyNE4fr8JBP8RbwfdG
 DdVLEgK7baP5oXawq7YsW2N1xdacCIvqRNkZd9J93UTdpadum1yruzB0hZtTXxa6giom
 lEHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHCQGwyL4mlTE8ql+F5IP3BBvRWSyC9m/w2eiYDf2HIf0C+Pm4haPtlXQFew1uLcLoDyQNt5slGLF4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFyy7hCezvzfMXCaVNGeH6i5nefC7SEQRf0BvCwuktdDqcTB8Cy
 iCZXsUjdJbzyYUlqjzn4fOhq/DlBPdpgjkMjGvfGvdTzQ2DjOLGNNNclyHCKdt0TCOHxqmQz043
 j1rOgecSx1EK3cXJNp523xSPZ4QNF6VA=
X-Gm-Gg: AZFdTZdip8EeiKAebsOp+tL0pouWYuH4YEuXV+9bWsel6cLQfjplQc6kYl1uViVzFEr
 +72BBrUSZA/Y+kdbPnkIjT0pVPKkP9h6wJmPaAWOhYQk3Tp7U7JUQo8QZKWos7v7nmXLmbzrdGW
 0b6WMChF2l4NjC0zNIOfHwBYzj55VUBEbNtb4vzv86CRUnfxPZFJTgLBRGXKG7wnyH8P9h6Crr3
 PFxYij3wsEr7bejlI3rhcyoKUCnVutCwXTqlz8haGXPfvOj8LHBqU5pOgwLif3knemFsaj2VRWf
 S4wzptZYQuY0M0KxNI0QgK2KmEWHsoz1EQBZAX9Sn1d3/R+0fYpPUxl+7n0JuqPlEJCXBLne71I
 fODQ+GdpT/hAPxJsyKfBCoU86HTHtrobdVshBoAInzLJP1hu17uh6kjo=
X-Received: by 2002:a05:6214:490:b0:924:7c29:df3 with SMTP id
 6a1803df08f44-9249cf37cc1mr298112796d6.2.1798351508568; Sat, 26 Dec 2026
 22:05:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
 <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
In-Reply-To: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
From: 512KB <0x200kb@gmail.com>
Date: Sun, 27 Dec 2026 14:04:56 +0800
X-Gm-Features: Aa3M54oflMYZYJ7J59hHoB3M9Hk6d_rbGtL0nKrbqsyeedMHJKPi2b7atE8uK4A
Message-ID: <CANBr_bpzDTEMVtjX7OUuqOvV8vv=NTVmyO5KQpx4PcWWvt0YMA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 freedreno@lists.freedesktop.org, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
 Sean Paul <sean@poorly.run>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry,

Thanks for the review and the note on tuning the Fixes-tag lookup!
I already sent v2 with Fixes: c8afe684c95c ("drm/msm: basic KMS driver
for snapdragon") here:

https://patch.msgid.link/20261227-lumia-12-mdp4-irq-postinstall-v2-1-b946ca=
a52b64@gmail.com

Best regards,
Bin

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
12=E6=9C=8827=E6=97=A5=E5=91=A8=E6=97=A5 11:19=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> > mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> > interrupt register writes with mdp4_enable() and mdp4_disable(), and
> > mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> > PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> > enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> > REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> > during msm_irq_install().
> >
> > Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> > mdp4_irq_postinstall().
> >
> > Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> >
> > Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
>
> Please correct the Fixes trailer as suggested by Sashiko. You might want
> to tune your AI to look for the actual patch introducing the change.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bin Kong <0x200kb@gmail.com>
> > ---
> > Base: linux-next (next-20261221)
> >
> > Tool disclosure: an AI coding assistant assisted with auditing MDP4
> > clocked register accesses during IRQ installation and drafting this
> > patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> > running Linux 6.12 and rebased onto linux-next (next-20261221).
> > ---
> >  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm=
/msm/disp/mdp4/mdp4_irq.c
> > index ddcdd5e87..35dcc31d2 100644
> > --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
> >       error_handler->irqmask =3D MDP4_IRQ_PRIMARY_INTF_UDERRUN |
> >                       MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
> >
> > +     mdp4_enable(mdp4_kms);
> >       mdp_irq_register(mdp_kms, error_handler);
> > +     mdp4_disable(mdp4_kms);
> >
> >       return 0;
> >  }
> >
> > ---
> > base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> > change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> >
> > Best regards,
> > --
> > Bin Kong <0x200kb@gmail.com>
> >
>
> --
> With best wishes
> Dmitry
