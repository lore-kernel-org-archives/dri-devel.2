Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F63F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAQpIav9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09DCB10F2AF;
	Tue, 29 Dec 2026 02:05:41 +0000 (UTC)
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com
 [74.125.224.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CFCE10F2AF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 02:05:35 +0000 (UTC)
Received: by mail-yx1-f46.google.com with SMTP id
 956f58d0204a3-68260cf1766so1251083d50.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 18:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798509934; cv=none;
 d=google.com; s=arc-20260327;
 b=Ag/eKkg5SRdKvLIFBTK3u2bd9/T12r76LzqlZBPJcS0Ubj5tfVV1Z4obeUFfEwjC+B
 NBrxITCQcvMYAbwClR82OvzJNo7ukmoUZZFaWD3VsYBsSv2BQKkLQQRbe/eIb2deHwC7
 YsPLP/iG1FnV3isXGJGaFwj3RYDEwNayLTc7nO7htLR8AwR2W91K+YDWdaAwXNkaNPv4
 LKz6qKpgsfVmbkr0UDpt8VKgq7gSKo4SDl7leTQehOA7GRkVJR+W/i5/C+LofK874eBX
 zX1KUtk6uT6UTRhoIJ0UqVK4FZSDpFVL2SEtsjSqml2ewqSkv5iihZOumGxMu0/QQitU
 27oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
 fh=Nsd/6X/4RYDei74Rivep44RC6bR1kWrMwkcQhjnbDyI=;
 b=MxOy3nS9gCGjUZVXaBrid/c08y3jGKzhDMa8I1FsHpY5Ct2+CU8hbst8oTukJs0NJB
 8WqvDFaL9izCMM5JhMqeIg7ns9HdjHXmLQuB9yxatjeqjO8pOw250p8mLZN1Bvn30tjX
 NVCz6UUHOePzzFcp36oyxPeTRG/poqlujmS6ibQjhW+EvjkgOHZUHRW/w42fpYVwgqTa
 fWmXj5UoBrMoujggi5oUtC08HwS2IimPNE7lgtq7Vq74bkUKZ0BW5SECtOyTzKTrrT9B
 HWa2g6hWwvUR9XR8wy4OoRNvzCwcEfsV28AVyPyyCdkMXm0Eh06yuWdoFHKEg1r+36vc
 er2Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798509934; x=1799114734; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
 b=PAQpIav9m+7NZ5HT9FevKlV/VFgzg/c7XB7xo5FQqZlxzAvZge1923foplLREaiNSu
 UHEr1q+8SmdI/TbEZG66f7ru99H6mRY2nfeycRhlI94BrFX2NnVnPS24FJHFaB9QJV71
 xuJo0pnOsrrxo+6l9Xyl9t0XKMdkzVhk4qPIWZW1U3vxnYkRtl0Fb7bv0n8KDjf5XKtW
 EVEEb2h1cZldZzHKbn+B07re14Os775ZS4ZCJohBeT7rp9KPHgOLCurnTbxyCPgbSDMv
 SnnAksUEemBOshn3AlMDeoLHBiCEmZMmLWZU5YsJhoK7yqqMke6MVyehz+jUtf9IZpvO
 Nm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798509934; x=1799114734;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
 b=INwAdn8PFnLOaC1AFDxbFJgAgvIEwjhqAauFt+jZTu50a8LuOd8xS8Ju7KNT7YbPKX
 jg+9/eB9yPb9gqp+mf16k/Ay6rmf0BqD/5m4+6VhRrzNu4+ydFsK1e2mfUYEp1wXkfdp
 VRUIQzjxzwtqh5w04a+vf2eNnweFT7EWOfVSCd8PXXvL/tOlPY9mZUNQhENG3y5dxK4V
 0q4aiYz1P+mXHveLq+dvFLvfQt/Tm+iWsyMrsKjwwE0j/2MHaBxjCCGFMKisaG5bKKIN
 FMQhi1KF6Yx9WgYa+aH8RwZ+C3qPxqj48u6ZkTJrQiuBQqqEYsfxxYQiM6QVol4We9es
 fFdw==
X-Forwarded-Encrypted: i=1;
 AL+hErFY0gUeehZ9Fu3VGp5semf6qC+mvJPQ7tU6ber731VQjyGV1lBqWfi0iP2xMEHqycqeip4zAZpMpcs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGmx6CQfMF2PWRDI/y4DB51G1WbPNJ2lqSzXzPoea+SY3U7uAva
 Hfu1+2OV+BJ4OR4Oa0gYcdXzOZMd3EqNGQJwjXJVAjXGhxpU2tTuvdMG2Y2MG68GlQSXsq1gTCF
 iTfjykd1dTfs5cgymvKyY558CALtMg7E=
X-Gm-Gg: AZFdTZcTC0YytqADaD+PI2hclUvstinplEqTF6uAcH7Vi4t6bRIisMLWQwN/80ltKCK
 Hm1eKit/q0UmUdy6Ws9XFKhJT2B/ycBFYHFpMyPS+/DMnlBMKp5P//yZf5BmPi9wC4aO2NhLAIg
 We9Z/C/MA3UriVzBSCeXHz4/XEB60onFg9GQf6o3w6ncZhQS+X7d+u56+OLuf7GHRTd58w3g7Sz
 YcSZ8vll72vuTi21TaTwrGcdUSPejtwPv8CwHgRSyx6Wl4/d0P7kIj8oclrkaOafKYsFlslLzSL
 fqVAIPnVN0SsvDGdDv+Qu8g0MpOALNjmbtZTLJWzNra/qQQNdGwlsFSpHSYsLpFzKg2Gw+i2vwY
 Wrh4pY2WkpsOhZ0tp+tV+xVSB8i+KSsANyR6dIspQFga4MT1zigBNCekavRBFm5/wNUTwHokQKS
 0JZYl0RXqhhc3EBPG508B1pPdqFUSzDc8243vOcMBb+TzSUbs=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr7193543d50.103.1798509933548; Mon, 28 Dec 2026
 18:05:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
 <sashiko-outbox-291045@kernel.org>
In-Reply-To: <sashiko-outbox-291045@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 18:05:22 -0800
X-Gm-Features: Aa3M54oGmlayD-bMW9OLn7MV2-CdWXLN6Glq55h_dhfO47G7G5zxnedzAUVM_pE
Message-ID: <CAPaKu7T-aULubYDLtqXgMoZ-WaVPe1gGtDT-22BBirLwOD7hiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] firmware: qcom: racy ops_ptr load in
>   qcom_pas_is_get_rsc_table_available()
> --
>
> commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: make PAS get_rsc_table optional
>
> This commit makes qcom_pas_ops.get_rsc_table optional, adds
> qcom_pas_is_get_rsc_table_available() to query whether the active PAS
> backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available(=
)
> for arm-smmu-qcom.
>
> > diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/q=
com_pas.c
> > index 7fb3eae7cedd6..ebf3df9821e72 100644
> > --- a/drivers/firmware/qcom/qcom_pas.c
> > +++ b/drivers/firmware/qcom/qcom_pas.c
>
> [ ... ]
>
> > @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
> >  }
> >  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> >
> > +/**
> > + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> > + *                                      retrieval is available
> > + *
> > + * Return: true if qcom_pas_get_rsc_table() is supported by the active=
 PAS
> > + * backend, otherwise false.
> > + */
> > +bool qcom_pas_is_get_rsc_table_available(void)
> > +{
> > +     return ops_ptr && ops_ptr->get_rsc_table;
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
>
> [Severity: Medium]
> Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
> cause a NULL pointer dereference?
Yes, but similar issues already exist in many of qcom_pas_* functions.
They should be fixed consistently in a separate series. This series
can be rebased against it.

>
> qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
> unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
> Without snapshotting ops_ptr into a local variable, the compiler can load
> ops_ptr for the non-NULL check and reload it as NULL when dereferencing
> ops_ptr->get_rsc_table:
>
> CPU0                                CPU1
> qcom_pas_is_get_rsc_table_available()
>   if (ops_ptr)  /* non-NULL */
>                                     qcom_pas_tee_remove()
>                                       qcom_pas_ops_unregister()
>                                         smp_store_release(&ops_ptr, NULL)
>   ops_ptr->get_rsc_table  <-- NULL pointer dereference
>
> Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
> before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
> so a plain load also misses the pairing acquire barrier if a caller invok=
es
> this helper without a prior qcom_pas_is_available().  Loading ops_ptr onc=
e
> with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
> race and the double-load dereference.
The expectation is that qcom_pas_is_available has been called. Let me
know if smp_load_acquire is preferred instead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-ads=
p-v2-0-4605bb83dce9@gmail.com?part=3D1
