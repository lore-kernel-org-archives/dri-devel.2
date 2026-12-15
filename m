Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7C8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVeEYXhR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C325A11207E;
	Tue, 15 Dec 2026 16:01:30 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 070EB10ED47
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:52:15 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f45de3b78eso2071245ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:52:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349934; cv=none;
 d=google.com; s=arc-20260327;
 b=h+Q2y5WV5MDenmafKi4jAq45wETwDiGu+zzA1+gT2S6BoGw63rbg2l7cGADWwRioiM
 18ZiaKSGeRAZU2VMl1EI43El9FN7CxVIb8NYqxQuyvCVL64pX6xaULcuMGbV1jIAxKtL
 hu1ca0A6W6AHfQpuUMJlV5uQyKXQnElt/SHUvG9gj/zm3QOQa+d3VAHA34HOw5GGd7R3
 maAVUPdePjqGJ0kwI7F9PlN9V2a0yNjdlixXfVABzjtc00WXFJlZODQ0nneNnUi4jrEg
 /oerJYveBnpe4rCBU8RSNTVaQRpwoK8Tt14YPoBIzQzRYZyew2H1iOyQEeq397E2rAfQ
 k7JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
 fh=8sAMg4v9K0YRFj4XiwPvoESnDqrPKxzI7cxo8fbQdxc=;
 b=qFhnB5aEJWeSY65y2V29SGDEWmXWCRumQLbs+PYnPs/pGkClN0p5pM+ztNa8swpV8Q
 phN8b+9+o5H/2UzW4+2auJVYCwd1ZmccQNsD5/O8jUpWw5KvFjQuw6//uohuFwSfr46D
 QMIA+ulXRhaH9H8W9E7RuRlVUR9QHtKIw6qSLpv0Ev5qwoJ8ZhKbJpRdURqVwRtZIw+R
 FA4MLDrWlBedEu/0p/3iGkfJ6ibAPSuKSvWU94cKF293q5tc2mw/glkM0wx26QxaOdoi
 q+SyCgAXZNhmjB4fawezoHe+rYorXFpzOZJwUa+VYa/6jn0V8lyZbYcmfsWZcfMRcbOx
 OdZg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797349934; x=1797954734; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
 b=gVeEYXhRZDME4IO09ZHPBFwhufAHAkIUdbY6pbw3ak9okHVoQg5kQ8txfSyn81din9
 2icdvbE+KWpOJJPsfE1DDhfKxwhZm+vdDQurZHm5CAmTb9nGBbXFagjUiZTkUpxdzoAS
 Mpt10RYCiJybKByQGw65jN2AH7mpS2WKkpjh41mUTgDsdhtPnSre9wK7youHcXWbwPtM
 9L2NFhjBPP6xq7M9bq16X1xcV1Ca82cJANYUjnUoOWHVQ6Qa1XXrjL/uAjWgT309eki4
 VckP0Is+qTZdzKPBdGQRD6CwmkcZPs3BT6J1lujJDOtSI2aFT/At33aARHsg2OO0tmo+
 9S2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349934; x=1797954734;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
 b=YfUviG+XiZguqFKls9Cdo2aFDBxvw29lWwAD/zGvYQOMPiU0fwSKfay/+/t/a7JMnu
 XVkCGEk8oakXUIUUVzNrOsIKb9OMF3UPay28Xi5HneCSaAv5kcfDIs+UEq409+LgBnMR
 Cn2Iu9hTtpK++OkhCS2osuh5XublMKiwvsLsghn6N9oybIIQVwDeDI3PrRDk1a/jeoo5
 cOMe7Er13Tt74leuS2THRSt1/F90Erdsv6oYAgezzgewQdXPN/VbAStPd0cedI5jzGDO
 HbMZtBIAUqDoOMisqVe/zNm3hXztnG4S5ArTqVhAFpAPOYeJtsriXzew3Y99P573g9/s
 UcYw==
X-Forwarded-Encrypted: i=1;
 AL+hErEv75deAr5sADDzf/MKODlJkEgaRDNeTSX4r7IZsZXUFkuzzZC01Rj/pDGto/9fs548MXy5sjjfM9I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmFf9nKRMaWEbyteU7v425twYXGO4lHo3JU53z+i7Md4moZznR
 +NQ7VFrUbgI6Y3EAWMmqr8tC40+1+V7Bq0ezbloYT9eMdWRLsVLHovOYMhulotpvsqDPAl6aEH4
 FBHTKgGbv85iMvaAaWo72yrY58Ro1HKk=
X-Gm-Gg: AZFdTZeP0Ekzbpj1nC79qECUWLmh1H2hOl3qk2A6Ukfjjg89VZpneyp84HceCGE7/3d
 f/ytepbAJD8A+zh3tIE/Lz7pzRngtqLL80C/6hnuC5ITJQYaWv1QD9bALko12GUUhEyueWuT9G7
 hPuiZ5hGS/phIWcj3WTAkBzIUIIzsb8bPtpdIncETAMHd5IY67asrpH30J0UNQnxJwXzh5ea7JQ
 JzVlTNaqZQXZAo/QoH67CyhFLyp0RxfZtjimHvk45IxDPwKi8ope1z3LjXoIRgxJs3tY33kpW9f
 mBZhzKwQigKRH01fitotqKGtL+Ff2pSzw6xcUO9uqFLAq/adcIHQJ2WStQ/xj+EIwTch357Vg57
 Sq+mN8xq8+rGh3UZSnQ5bw95v+FLCpFuBW5Ni+vk5wto5IpTW7Cl4C9IcIiKdtwf+mkrmaS5AAl
 nbMVBqyC7usMlurn48wvBFLbSDIHafQs/gnvA=
X-Received: by 2002:a17:903:1aad:b0:2ef:da10:beaa with SMTP id
 d9443c01a7336-2f50441f19emr43321535ad.1.1797349934366; Tue, 15 Dec 2026
 07:52:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
In-Reply-To: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 10:52:02 -0500
X-Gm-Features: Aa3M54q2nPzNvV88m26usrmHl6bTW7hSwAjBHX3tZXATXfC3UHx4rgFIOC96o5w
Message-ID: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sharat Masetty <smasetty@codeaurora.org>,
 Antonino Maniscalco <antomani103@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/10/26 3:58 PM, Connor Abbott wrote:
> > When we initially brought up preemption, we thought we could skip this
> > because we disabled save/restore of performance counters. However it
> > turns out that the counter record is also used to save/restore
> > RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Creat=
e
> > the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> > This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targe=
ts")
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
>
> [...]
>
> >       ptr =3D msm_gem_kernel_new(gpu->dev,
> > -             PREEMPT_RECORD_SIZE(adreno_gpu),
> > +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SI=
ZE,
>
> can/should this be a separate buffer?
>
> Konrad

It could, but I don't see why. We have to create and destroy it at the
same time, and it needs the same flags, so it would be more code for
no benefit.

Connor
