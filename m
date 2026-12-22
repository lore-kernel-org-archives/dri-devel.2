Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3B1606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qv/DYTI9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B96D10E25F;
	Tue, 22 Dec 2026 02:28:30 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9509510E25F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:28:24 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b7d25a7276so2842057b3.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:28:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797906503; cv=none;
 d=google.com; s=arc-20260327;
 b=C6CGqkG7/WO24aJG/UKuuyFuAiqTSe2CX6tD8uZJVBNqR9CDRjAScsT8m4XJjepfvs
 2JDwhkagqe9yLTPnnCwyVqGiWkhe6rdKWBpo9mCd5pExLjlFuEoMt3KOv41ydZ577RtY
 uX7wU0SwUVKqsVl9nI+6QzN/qLBCKUKcb+pjDiPLR3IvJ0w9jyctxOoSPoLkHUafWuM5
 q+I0l9SO5xBeRCad8i6bCmyC/DPYrberSs4LXj3OIh341Jwj3uhJOsWaovg837DigiuS
 szxMeogMG3Ku4AdKjfSRmCdA7eE1ALONqnCnTRSbhTo1TfkFXHGhraEP89BJQ7/OnCO2
 TfHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=HJ/8pGD3d/Kv5FeiW1GzxwabMwSY/d8Fzm42twsMkzU=;
 fh=3hNg+euqvfREYqvW5lxserB31PZBYtj9Hj1pACOaghA=;
 b=Rwbbcau1dWhuxF/Jpc/8Ah3VlPwsHd0sZ0ek5QgbywRctOL4hGAfhG2M5kC46U5bSk
 O/x0a/dIWj39q2jgZ4E1Yl6pa2gIB4RUdQWb02o3NELAMvId9Wpb2lNtWhg2z6n+V/FG
 GL+drusfsjHHexk/Df5KMCCwACdMBppUziKAG/5CcuiTx3T5WkWUX98a9D1Gx77iNQNK
 uEa0XZyk8EPMjYKHPPlvLW+LV/z/6+PJ5BdQdaxWOOtWmk8brLIJhvxNXFsDkux1DtXR
 Obgpd18vQeR5LX4jYEOFSrENREH3e2m9p0/oAb8s6gytwT5ECvkoPdgo09Ej+rhZ2dwl
 GneA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906503; x=1798511303; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HJ/8pGD3d/Kv5FeiW1GzxwabMwSY/d8Fzm42twsMkzU=;
 b=Qv/DYTI9bfYwRqYSsIwejNuhvIaX84zERycApaAjzmcqH9b8DA/Q05WnlCR9G/gY82
 7xXuZP2sZL4gR/uqKrz/mDG2gfYGHlkHCKwsDrYIIEzcFtt0LeumQKzhlgLrpUuoSp89
 jlo3KXy8pOp21WylxhNACNVgYUUmdJ4kPGd0w1MzhTWJsFaX6wzq8GqYCqV+6HV5cbhq
 i1G/WdPSz+yZcxqHTDv+ThIUhYPZlcYNWi0cPGw7SF12pFDsrGQO/14+fxeyTVN3jRSu
 CJokCv+uWEtO5wWyzk6tLEGaT0Z5Oh2JbGLy99FSzZWcDCcyFTaEJxlKbsBwzMNnAXcM
 T7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906503; x=1798511303;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HJ/8pGD3d/Kv5FeiW1GzxwabMwSY/d8Fzm42twsMkzU=;
 b=mc7OR4KobzfdhyoiaEOB2H3GH/zjKeu/42NVpxULKXrKzQMuTgAGDFM3VayQuHO87u
 ktIQ1Xvybn2oenQB5VNhASG5Imlp6L5T6jc7V8Qvd5lE/ZviMa7byFm5R4CD4K8JpzB+
 1/+nSWwj8yHreQW270vONgon6QOvPo3BJjAcX9CslSyjEPhiqvBHvMHTNAvkvf1ed/b8
 eugQoX/2JQRtaee9YyVrAKFY5i0uzqVaM6fh9WTq5hHs6eYjhBUR0D86uAJdtJG0SyEW
 EEJPhljj3QiKLTYBcLCBrrOGN4N5zLNQvixm0WRFUPRc84uZvihKhQEvsngN1xmw2jPt
 Xs0w==
X-Forwarded-Encrypted: i=1;
 AL+hErFB0B9RCNPC/KZyvvIjlBs/E1UXOBdjU4ZEnjbCuGO40p2e0a6KspTOidyVmV1m+c1+NgxN42PqcIc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9N+llpPmsbo7briSeToFxDROMUw339zhoq4E2YlHEqakifkEz
 RNRhFuFxfuYo+36tAeGrZrOKmaNIGoqW4u+Llt0kdeQTrqKdbF/3euyatMRO5QsxPZzqFCd2Cu/
 ZwfEXhFL96QL2RTFjq1TVzxqvJV7+m18=
X-Gm-Gg: AZFdTZfstnq7E37iFF2m7nT6gRiw2bdvSnUoYBHPOuGHuioNH4T1xokPdb3ERRo210a
 Q6ksp5G+rw8mGh4SPG6RhhgBK4bjANMIjSrLVlAZ5in4gLhpsAwFe8blsCo5k4RE45b6XLYkiW3
 Nayw4cIx9GE+6pSviVBhkTZ7pP6XnaL0xSjjZK3Qwnbr4XNYb4SO5sHDmlTXNBBGbpUEqrNk5Kp
 hAWChFTJl7pxNUH1I79+ZpR3u9B7OoPnsilHuGUF6PR3aXj1CtiqFAWe0WKrXfCFhjBcCX9KcWo
 4c6kQwRtQxUvKmf0irprKB4lPTaXfPPOMtHmVmytdBvtfUj9JSAq2yUkNd17PeXHRleyVT9AoWi
 iG3uOsBj3OgFZRaH7TB104HW0V3GQtsbH3kEnXxcbC1sdk/i6ZDgsh9DIVrY=
X-Received: by 2002:a05:690e:4187:b0:681:f9b0:30b5 with SMTP id
 956f58d0204a3-6820ebe6412mr135997d50.138.1797906503370; Mon, 21 Dec 2026
 18:28:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208051029.17964-1-yigejiang86@gmail.com>
 <20261208051029.17964-3-yigejiang86@gmail.com>
In-Reply-To: <20261208051029.17964-3-yigejiang86@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Tue, 22 Dec 2026 11:28:12 +0900
X-Gm-Features: Aa3M54r__PyUlsfsucPfAh3hsKan5YrZWsW8j1Z60X4mYIrI-h1KmgjaRRGav8Q
Message-ID: <CAKbEzns4P8KSTatkAd+0duBVtEyVW4Woaz3Cg9ScdCmvD09UMw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/imagination: Unpair jobs when geometry/fragment
 linking fails
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>,
 imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, Xuanzhe Yu <xuanzheyu6@gmail.com>
Content-Type: text/plain; charset="UTF-8"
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yige,

>
> @@ -686,6 +687,22 @@ pvr_jobs_link_geom_frag(struct pvr_job_data *job_data, u32 *job_count)
>         }
>
>         return 0;
> +
> +err_unlink_jobs:
> +       /*
> +        * The jobs will be released without being queued, so undo the pairing
> +        * done so far, including the geometry job reference held by each paired
> +        * fragment job, as pvr_queue_free_job() would have done.
> +        */

parts of the comment above look a bit trivial to me,
so I'm not sure all of it is needed? I'll leave that up to the
maintainers.

> +       for (u32 j = 0; j < *job_count; j++) {
> +               struct pvr_job *job = job_data[j].job;
> +
> +               if (job->type == DRM_PVR_JOB_TYPE_FRAGMENT && job->paired_job)
> +                       pvr_job_put(job->paired_job);
> +               job->paired_job = NULL;
> +       }
> +
> +       return err;
>  }

I followed the reference counting through the error path,
and the undo looks correct to me.

Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

FWIW, fixes should normally be based on drm-misc-fixes
(but I checked that the series currently applies cleanly there as well)

-- 
Thanks,
Gyeyoung
