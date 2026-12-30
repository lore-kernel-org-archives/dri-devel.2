Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A10606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfqlh5/q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADAAB10E1BB;
	Wed, 30 Dec 2026 18:11:29 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3942810E1BB
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:11:24 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-6825419e42fso2953813d50.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:11:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654283; cv=none;
 d=google.com; s=arc-20260327;
 b=Mpzp8/wen4dKR1Vz+jD5NiLsIVJwf2Eg/HQCe8wYjoE0TTLyxoJAoWvy/XWUwcOnR+
 MMJCtFRjHiDn4P2eF26i+e/DLfd4wtRKWbZwTF7KAjtubTbH99dTFLUOCTQuFcei//t2
 q5Zfj7bwuUl6ovOjvsD1Do1GyliG//dTmPdsqNFKKAWmvuO1hUgnH0AV9/fHm8ZZUSnZ
 wJjzb+uiL+9jDC78MfuC+kiOx7HCKyXyZQ/wr47E8YGOsM1hwhB8AJrFpwchB9yHsUk4
 NUk9f5mB/fPRcX2xr1/DQq9qOy0Lfx3njVAcdHEeuhFzIqgRfkwKGnlky1x6dxNKwZa6
 J51Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
 fh=jtkFLCkuNbC0sBMlDf3i1SQiPkWHeYOCarYxhCWHDT0=;
 b=eP6dcXgcmnkOfZreFrEYv1MJ6aFgp6OvF+xdG52+uLF5qoy942zfMip4RhKXp+OrIi
 ADvPDg5t9WYmLqGlbAT1tL3C7wYC0V4TZhNjTqsem2Ajo1YrNxvQ6jmHLO2JDtJG8EJM
 Whg3JBJaeloT8CnguC2VUtDGSNlPQzoDh7esPK72wiRWjvhFfg2IXobo1gDOJAQB6aY5
 GPkAzGjTofOGnFqzfFfPySUp0KiKF8BSYKILXP84/x3qrHgs9MEW/1kpXjRVBLeV0cmM
 CRNBhSzmVF7sWO3XUCAdRAeiMuii3tmLsecqos7UF8ZzCbT7lPOv+bsGXPPPYxKF9vTX
 1O7g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798654283; x=1799259083; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
 b=dfqlh5/qk8DBi5dDLxjodq2ceIlR6CkDgzsbGLbasawuw3dm5vQvk43VVNM6aHgO+I
 2R9g//76q8S7f09tS/fFBY2zOeFLFelAJR2CMDRKb3KblC/02SIfIghpTCf5P2kYC09Q
 3cNVHSyxSnyVkVLB9MwL5TSto7/ug/JatQfJzU+94Tq3N+gehuvHjShA7Fxntx8TWdhi
 3IEOtnF9vJNErVFR5jSVfSsFmRrFiT09xvzta5U7EN7bfOHPPG5E7v6Pw9aM1pKVai4K
 TS6pTzKstN+Y9FsEHVoyMAMriNI3zCbrV/qfaH9MKFaCqd8xYWinxP0WVNkOuH/DWegi
 NaoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654283; x=1799259083;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
 b=w64aruKQz/a0D5SZLOSZ142cFiekeEe0J86wn9NJip3dQsp4BiIgMU/gHygIxNiKF4
 kT2H8UA3iulM4aV5RS1M5ZN925STEfD2ARAZhI1eRLaW+8Cgp6ZOy95ngMEusSC6R8F7
 lA0gqCjmgK+qgDCI7xr51NN7kImEfDMDfPQH6a7cHejR+52q5ERKsjPSSlF68xi/grIZ
 Lb5cah73x92sKdGapExTKdGuVOC7E3gSGb4eb4p/w4i3v/yrrGwKW+HJUW3amQK0EVzS
 MWPXwFJ44dFmsbjenk9Yl1SfhF9g7qqPogQLcsLS6BIskLhBVdy9cVj3+nsK8TB6C51t
 FfVg==
X-Forwarded-Encrypted: i=1;
 AL+hErE1IFCZMXCmwYZZaZg2XzgEuCb2B9cp0c4HzPHeOntDx/b0uBP9wJQMIhl1jdLEU5WbgQJwyw4KzX4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkEOb0qu2q0PCACtiEAOCn8yqRJZ2Ozyz+LpEsYdM2qK3c7beS
 +yQtoIwe1OBHGX214k1H7Pmt2ORt/Sy0ohczlxz4EkRyPBinBLYf5txmFE86EacBArjIV4N8sKi
 ONcGSZn13knyNhF7ZJG+swlNCdqaGvV4=
X-Gm-Gg: AZFdTZfTDJY+KgiCPc1HK45/5P5mLrq5E5asq3tQCQr8zQFJ5f5U6jg5pQAzXTSK1We
 4M4laJLlvWEbxOFVpG92S5fIBFbznXhiDR37IGEZKAWB6eJuPhorXycen1Ld3Ygv2yPWnICVb2f
 CkVVg8U7mtHljZIAOG+FZU6OPFQ/fHADA1rcfQog7fQP/N9814vktVlwlPOwZ5cV8dpVZKV6GXp
 KR8+7vFreCisVSNFDEDr/l4m58WPFjLttRaspHUHQg/q4R5aFW5NUlIAFsG6SnT9P3J93kOrN9r
 bAwTo3d0oB/Ilj6yVOXDcaLjELFlMJ/HQTBhzFYz5iEdGCjQJnG7sCJBdRw5x90M+4nc5lwLGCw
 ICL5xtQItKwZ9K2DcLHk31CsFVBGQsVs4dKOhAv88b1AUYBJcdrAPQfu+pIbbyyxQIbUjR7tk8+
 imbuSCkYR2c9zZSo7qB3OopEoy9fZzhDAtaUdoAL12yFVRNC8=
X-Received: by 2002:a05:690e:1c07:b0:682:240a:7680 with SMTP id
 956f58d0204a3-682240a7c71mr6858871d50.35.1798654282991; Wed, 30 Dec 2026
 10:11:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
 <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
In-Reply-To: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Wed, 30 Dec 2026 10:11:10 -0800
X-Gm-Features: Aa3M54q54u8IdquEAV_XJv_I3-ngCJaZZfxuDBiLXWD9B_Pndk1th1VdwfhGKAo
Message-ID: <CAPaKu7RYGtvyYGxg6kLhYvLS8THq7b44RqJNcKnS_wJpE_ZW7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org, 
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 7:27=E2=80=AFPM Yijie Yang <yijie.yang@oss.qualcomm=
.com> wrote:
>
>
>
> On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> > When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
>
> The code doesn't check EL2; the condition is "DSP has iommus and
> firmware lacks GET_RSCTABLE".
When in EL2, kernel manages iommu. But yeah, I will drop the EL2
reference and improve the commit message.

>
> > choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> >
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
> >   1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-qcom.c
> > index 583bd58fc7b5c..3a743ce3d89ce 100644
> > --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_=
of_match[] __maybe_unused =3D {
> >       { }
> >   };
> >
> > +static const struct of_device_id qcom_smmu_pas_client_of_match[] __may=
be_unused =3D {
> > +     { .compatible =3D "qcom,x1e80100-adsp-pas" },
> > +     { .compatible =3D "qcom,x1e80100-cdsp-pas" },
> > +     { }
> > +};
> > +
> >   static const char * const qcom_smmu_500_tlbival_errata[] =3D {
> >       "qcom,eliza-smmu-500",
> >       "qcom,glymur-smmu-500",
> > @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_=
device *smmu, int idx)
> >
> >   static int qcom_smmu_def_domain_type(struct device *dev)
> >   {
> > -     const struct of_device_id *match =3D
> > -             of_match_device(qcom_smmu_client_of_match, dev);
> > +     if (of_match_device(qcom_smmu_client_of_match, dev))
> > +             return IOMMU_DOMAIN_IDENTITY;
> > +
> > +     if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> > +         !qcom_scm_is_pas_get_rsc_table_available())
>
> Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
> from patch 1? If it's probe ordering, please add a comment.
Also that this driver checks qcom_scm_is_available instead of
qcom_pas_is_available. I will add a comment on both points.


>
> > +             return IOMMU_DOMAIN_IDENTITY;
> >
> > -     return match ? IOMMU_DOMAIN_IDENTITY : 0;
> > +     return 0;
> >   }
> >
> >   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> >
>
> --
> Best Regards,
> Yijie
>
