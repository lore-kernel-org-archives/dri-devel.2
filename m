Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91478606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7XR2NHH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 040D910E970;
	Mon, 28 Dec 2026 09:01:15 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEECC10E970
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:01:08 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b903d98bf6so48781937b3.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 01:01:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448467; cv=none;
 d=google.com; s=arc-20260327;
 b=MMIUAbRUeQGao6SLWqSebjZZ6xwGKr2YOZh4ocWzAg1Xjmep7v46YzHFgXrRoZlHuW
 wuRy7UCjwF+FdP+ir/WNq9d75ypj1sgVqPu5FLtV37olvVDhOfQK67N215cuJfOm1JtH
 1iNRAOSQlFdQtWzcEEf+tPiZ3EDczAQbG9y/B/X//7LWz9FJkMYUFGZLi1Xw8iiphiV2
 nAqlZ6c98/GGAddon5kLg1x9hh1ekgxNkdXlylO1BjwG5N1WEuuyntRAzOV/FR00o35V
 /nj6o07kwYpOpZxaUDigBy6QWLHsQC0sb/XPW7BUrR1f7D24p6ckt8RaAlpcYEySOlOc
 00QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
 fh=MV9/5Pdggu/PS7SZEUb6ZcUwt2zsicPgUkaQvSeZ2ic=;
 b=MPvyDZB3rgbArG/4VgPX+fxo6b1oQuVQjUZCNbQUK4fHiF3PoOT5F77OraQ4M4N452
 YZ5SoX0vtzRSFhiemiFvSpaW/zPx3SKmxW7OZFVZ/VOpH32rsB2RxhVP5j2pkowlKuYR
 Nbl9KI60D5vcTtegV1ph/w29qZs0HVelB2hgcVeesMpuMEbws/x2VctPvp7qSBygzfTt
 pY9FZotsFveu9J6hEPCLb0wl8aWfI54UOvzDX1evXRHuJXrWQUJn9MbfOdkeqO+4a4PA
 9NXLwHwMM0/8T15Nm43CLicLbotOGxf6Vjdu1U3G08wp+KC40ndmDVTfWsyRizaQvucL
 ocuQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798448467; x=1799053267; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
 b=t7XR2NHH2bVApNJmv0HRPHO9JNPcZeukOyVpCRpFyHVO4vUdod9FcVHL8ZiT8tyaBO
 Gd8QyU5OohHKsdncA/aj9jBBDn68TKs0KTIeZKQZlk/s+ARsrLevEFV0ErgwOihVR9IX
 zYuMy+O0UyLKfPpit4DD155Sdt4XJwXT5mELCSsQZBYCyyYyaPw5vT8NDcOS+HZGNu01
 BadPGoDSJEh6ERO5+QGO7z8XDMwMwZnchbIgYfgzFdQMz3i0gaIoLXrwN4rRHoqirlYi
 j2PUTb5RzwiBz7gCVR/vxyjZfwuEOLA5obkw+GPK+VIRiArJ+ScqwuCJcKCF19iJWFC8
 UFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798448467; x=1799053267;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
 b=ZCGaGo697cldOi65LDw31GqQVunSeZSk8RhO0sLPHglxYJJhE+HSrKiowcikOuG2yE
 3Z2rSiPKLHozwLLqi0sJg9wor9ICvmhUipy7Qh3S/kJe2mOJCvb2ky2bbNcm8gitTppd
 xvgPM5W3q+RUyFDj3LSQV21cdGpEsy8kGvqqo5LFVjCxkqqzY4mX7Qm+nUPeHrc91gWg
 VmrXoqvi4r1eojHhnRoXotrsc+cTjJaX62c/vkzlFhSM2R3+W0j8w9kjCJ0zeraex6IQ
 KYKWLPRQm+WFVM8hvP/g3xgdk5gvya/EhoNv85pF/PXpMnFR2P1DW8NCdD4cM76enm/4
 5pVw==
X-Forwarded-Encrypted: i=1;
 AL+hErEjGWiF/3oZGkLj2TwuUeMBYpUFwWf+8rUKK5sBuXU1XMEms231qHk6OccErgbzfmY3VclRgvleKKo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHf3peqjpCTWRS9L813KPXYnrEktOLQ6wwMMIDGfWUxbwqIg9KV
 b3uLcOi0bBi08BSt6rLKk5+G17kWhuSJBsltcj+e2tC6KJPA6CoCENYHL6IbeTVGJmf8czjckr+
 yLQ5oNlDLzq558KdBFge5p1j26gF4HsY=
X-Gm-Gg: AZFdTZcoZS6tewAe2qYoaJ+wYaKvci1Lan3fzrsIO4ax7kRGrXrp/NpNPDxlbYSbWtO
 ubMFUVT6yNFw8tfnSY25fMwoQ0fRUaqREkx5nAENhds1rOaRknA0zjf452Fx99Ic11Tt82o6Ti/
 HWZdQF0Pz5rVzZnns0Liu4RjtDwUFw5RtTT9bCxEs8xCtwyFcGuOzYExcUe6q9omY2+qI8YvAv5
 8VEyG3Ar53iHXI+xMR8u+zdEo5HhZqJKRlKeXSkiaQ809Zzi9fTJeNKbnxTVHt/cOTOnMvRyarb
 bbXH4uIYbSNtgbMsUjH0oGer6PaQajmtTo06whWJa4AnHn1gZFSKjySeIaHUwCJKgLc1Fi+8dJi
 lwdzj+ffC9Mqg/0wVHacd0D8s6TwEuBGnlvmnnFF9xexbc7anN/rTz4+b/eBvSJNfztf4lKNeR/
 6VyTGkfCTp54WAafSZYVGrtdrWaEOPNbE5QcuVn+VsQ0bqTp7UqX534U+XnLkUZ6v1bzqH7an4B
 m5RCHeso1jMuv3dMb9pMeaPMbk72faFUlJaRXcyX9RssYKftS5pFmXMW4eDwiQu/SjDlMwuJaaO
 ye+3a1TJEqUbM4Bn9UI=
X-Received: by 2002:a05:690c:d87:b0:8b9:3e98:ef02 with SMTP id
 00721157ae682-8b93e98f05fmr24433117b3.96.1798448467186; Mon, 28 Dec 2026
 01:01:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
In-Reply-To: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:00:31 +0200
X-Gm-Features: Aa3M54rVHl7vnvcuWpwypcwshUhf0yV94Y1L17roHQX8y5mL4hYMDVjpe5mImJk
Message-ID: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Yash Dodia <yashdodia.work@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 4:29=E2=80=AFPM Yash Dodia <yashdodia.work@gmail.co=
m> wrote:
>
> Resending as plain text. The first attempt was rejected by
> linux-staging and linux-fbdev for containing HTML.
>
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
>
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.
>
> Build tested with CONFIG_FB_TFT=3Dm on x86_64 defconfig; no hardware test=
.

Why do you resend it? Where is the changelog?

--=20
With Best Regards,
Andy Shevchenko
